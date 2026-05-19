class DashboardController < ApplicationController
  def index
    @total_shipments = Shipment.count
    @delivered = Shipment.where(status: "Delivered").count
    @delayed = Shipment.where(status: "Delayed").count
    @in_transit = Shipment.where(status: "In Transit").count

    @warehouses = Warehouse.order(created_at: :desc).limit(5)
    @recent_shipments = Shipment.includes(:warehouse).order(created_at: :desc).limit(10)
  end
end