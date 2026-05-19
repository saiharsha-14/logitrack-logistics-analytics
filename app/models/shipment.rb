class Shipment < ApplicationRecord
  belongs_to :warehouse
  has_many :routes, dependent: :destroy

  ROI_CITIES = [
    "Dublin", "Cork", "Galway", "Limerick", "Waterford",
    "Kilkenny", "Sligo", "Athlone", "Drogheda", "Dundalk",
    "Wexford", "Letterkenny", "Tralee", "Killarney", "Mullingar"
  ]

  STATUSES = ["Pending", "In Transit", "Delayed", "Delivered"]
  WAREHOUSE_STOCK_STATUSES = ["Pending", "Delayed"]

  before_validation :generate_tracking_number, on: :create
  after_commit :sync_related_warehouse_stock, on: [:create, :update, :destroy]

  validates :tracking_number, presence: true, uniqueness: true
  validates :origin, inclusion: { in: ROI_CITIES }
  validates :destination, inclusion: { in: ROI_CITIES }
  validates :status, inclusion: { in: STATUSES }
  validates :weight_kg, numericality: { greater_than: 0 }
  validates :distance_km, numericality: { greater_than: 0 }
  validate :origin_and_destination_cannot_be_same
  validate :warehouse_has_capacity, if: :warehouse_capacity_required?
  validate :estimated_delivery_cannot_be_before_today

  def generate_tracking_number
    return if tracking_number.present?

    loop do
      self.tracking_number = "TRK#{Time.current.strftime('%y%m%d')}#{SecureRandom.random_number(10_000).to_s.rjust(4, '0')}"
      break unless Shipment.exists?(tracking_number: tracking_number)
    end
  end

  def stored_in_warehouse?
    WAREHOUSE_STOCK_STATUSES.include?(status)
  end

  def risk_score
    score = 0
    score += 30 if distance_km.to_f > 350
    score += 25 if weight_kg.to_f > 60
    score += 25 if status == "Delayed"
    score += 10 if warehouse&.utilisation_percentage.to_f > 80
    score += 10 if estimated_delivery.present? && estimated_delivery < Time.current && status != "Delivered"
    [score, 100].min
  end

  def risk_level
    case risk_score
    when 0..30 then "Low"
    when 31..65 then "Medium"
    else "High"
    end
  end

  def delivery_prediction
    case risk_level
    when "High"
      "High probability of delay. Review route, warehouse load and transport capacity."
    when "Medium"
      "Moderate risk. Monitor shipment movement and traffic conditions."
    else
      "Shipment is likely to be delivered on time."
    end
  end

  def progress_percentage
    case status
    when "Pending" then 15
    when "In Transit" then 55
    when "Delayed" then 45
    when "Delivered" then 100
    else 0
    end
  end

  def sla_status
    return "Completed" if status == "Delivered"
    return "SLA Breach Risk" if estimated_delivery.present? && estimated_delivery < Time.current

    "Within SLA"
  end

  private

  def warehouse_capacity_required?
    warehouse.present? && stored_in_warehouse?
  end

  def warehouse_has_capacity
    return unless warehouse.present?

    reserved_stock = warehouse.shipments
                              .where(status: WAREHOUSE_STOCK_STATUSES)
                              .where.not(id: id)
                              .sum(:weight_kg)
                              .to_f

    available_capacity = warehouse.capacity.to_f - reserved_stock

    if weight_kg.to_f > available_capacity
      errors.add(
        :warehouse,
        "does not have enough capacity. Available capacity is #{available_capacity.round(2)} kg"
      )
    end
  end

  def estimated_delivery_cannot_be_before_today
    return if estimated_delivery.blank?

    if estimated_delivery.to_date < Date.current
      errors.add(:estimated_delivery, "cannot be before today")
    end
  end

  def origin_and_destination_cannot_be_same
    return if origin.blank? || destination.blank?

    if origin == destination
      errors.add(:destination, "cannot be the same as origin")
    end
  end

  def sync_related_warehouse_stock
    warehouse_ids = [warehouse_id, warehouse_id_before_last_save].compact.uniq

    warehouse_ids.each do |wh_id|
      wh = Warehouse.find_by(id: wh_id)
      next unless wh

      stock = wh.shipments.where(status: WAREHOUSE_STOCK_STATUSES).sum(:weight_kg).to_i
      wh.update_column(:current_stock, stock)
    end
  end
end