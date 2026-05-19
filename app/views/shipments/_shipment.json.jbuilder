json.extract! shipment, :id, :tracking_number, :origin, :destination, :status, :weight_kg, :distance_km, :estimated_delivery, :delivered_at, :warehouse_id, :created_at, :updated_at
json.url shipment_url(shipment, format: :json)
