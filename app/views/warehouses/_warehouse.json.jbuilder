json.extract! warehouse, :id, :name, :city, :capacity, :current_stock, :latitude, :longitude, :created_at, :updated_at
json.url warehouse_url(warehouse, format: :json)
