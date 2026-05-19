class Route < ApplicationRecord
  belongs_to :shipment

  validates :route_name, :traffic_level, presence: true

  before_save :calculate_delivery_score

  def calculate_delivery_score
    traffic_penalty =
      case traffic_level
      when "High" then 30
      when "Medium" then 15
      else 5
      end

    self.delivery_score = 100 - traffic_penalty - (distance_km.to_f / 20).round - (fuel_cost.to_f / 10).round
    self.delivery_score = [[delivery_score, 0].max, 100].min
  end
end