class AnalyticsController < ApplicationController
  def index
    @total_shipments = Shipment.count
    @delivered = Shipment.where(status: "Delivered").count
    @delayed = Shipment.where(status: "Delayed").count
    @in_transit = Shipment.where(status: "In Transit").count
    @pending = Shipment.where(status: "Pending").count

    @delivery_success_rate = percentage(@delivered, @total_shipments)
    @delay_rate = percentage(@delayed, @total_shipments)

    @avg_distance = Shipment.average(:distance_km).to_f.round(2)
    @avg_weight = Shipment.average(:weight_kg).to_f.round(2)

    @high_risk_shipments = Shipment.includes(:warehouse)
                                   .order(created_at: :desc)
                                   .select { |s| s.risk_level == "High" }
                                   .first(5)

    @warehouses = Warehouse.includes(:shipments)
                           .order(current_stock: :desc)
                           .limit(5)

    @routes = Route.includes(:shipment)
                   .order(delivery_score: :asc)
                   .limit(5)

    @recommendations = build_recommendations.first(5)
  end

  private

  def percentage(value, total)
    return 0 if total.to_i.zero?
    ((value.to_f / total) * 100).round(2)
  end

  def build_recommendations
    recommendations = []

    Warehouse.includes(:shipments).find_each do |warehouse|
      if warehouse.utilisation_percentage >= 90
        recommendations << "#{warehouse.name} is critically loaded at #{warehouse.utilisation_percentage}%. Redirect new shipments."
      elsif warehouse.delayed_shipments_count > 1
        recommendations << "#{warehouse.name} has #{warehouse.delayed_shipments_count} delayed shipments. Review processing workflow."
      end
    end

    Shipment.includes(:warehouse).find_each do |shipment|
      if shipment.risk_level == "High"
        recommendations << "Shipment #{shipment.tracking_number} is high risk. #{shipment.delivery_prediction}"
      end
    end

    recommendations.presence || ["Operations are currently stable. No major risk detected."]
  end
end