class Warehouse < ApplicationRecord
  ROI_CITIES = Shipment::ROI_CITIES

  has_many :shipments, dependent: :destroy

  validates :name, presence: true
  validates :city, inclusion: { in: ROI_CITIES }

  def utilisation_percentage
    return 0 if capacity.to_i.zero?
  
    percentage = ((safe_current_stock.to_f / capacity) * 100).round(2)
    [percentage, 100].min
  end
  
  def available_capacity
    [capacity.to_f - safe_current_stock.to_f, 0].max.round(2)
  end

  def safe_current_stock
    [current_stock.to_i, 0].max
  end

  def stock_status
    if utilisation_percentage >= 90
      "Critical"
    elsif utilisation_percentage >= 75
      "High"
    elsif utilisation_percentage >= 50
      "Normal"
    else
      "Available"
    end
  end

  def delayed_shipments_count
    shipments.where(status: "Delayed").count
  end

  def operational_recommendation
    if utilisation_percentage >= 90
      "Redirect incoming shipments to another warehouse."
    elsif delayed_shipments_count > 2
      "Investigate fulfilment bottlenecks."
    else
      "Warehouse operating normally."
    end
  end
end