Route.destroy_all
Shipment.destroy_all
User.destroy_all
Warehouse.destroy_all

warehouse_data = [
  ["Dublin Central Hub", "Dublin", 2500, 53.3498, -6.2603],
  ["Cork Distribution Centre", "Cork", 2200, 51.8985, -8.4756],
  ["Galway Regional Depot", "Galway", 1800, 53.2707, -9.0568],
  ["Limerick Freight Hub", "Limerick", 1900, 52.6638, -8.6267],
  ["Waterford Logistics Centre", "Waterford", 1600, 52.2593, -7.1101],
  ["Kilkenny Storage Hub", "Kilkenny", 1500, 52.6541, -7.2448],
  ["Sligo Distribution Point", "Sligo", 1400, 54.2766, -8.4761],
  ["Athlone Midlands Hub", "Athlone", 1700, 53.4239, -7.9407],
  ["Drogheda North East Hub", "Drogheda", 1650, 53.7179, -6.3561],
  ["Dundalk Border Hub", "Dundalk", 1600, 54.0046, -6.4046],
  ["Wexford South East Depot", "Wexford", 1450, 52.3369, -6.4633],
  ["Letterkenny North West Hub", "Letterkenny", 1300, 54.9503, -7.7340],
  ["Tralee Kerry Hub", "Tralee", 1350, 52.2713, -9.7026],
  ["Killarney Tourism Logistics Hub", "Killarney", 1250, 52.0599, -9.5044],
  ["Mullingar Central Depot", "Mullingar", 1500, 53.5259, -7.3381]
]

warehouses = warehouse_data.map do |name, city, capacity, lat, lon|
  Warehouse.create!(
    name: name,
    city: city,
    capacity: capacity,
    current_stock: 0,
    latitude: lat,
    longitude: lon
  )
end

User.create!(
  name: "Admin User",
  email: "admin@logitrack.ie",
  password: "password123",
  role: "admin"
)

User.create!(
  name: "Warehouse Manager",
  email: "manager@logitrack.ie",
  password: "password123",
  role: "warehouse_manager",
  warehouse: warehouses.first
)

User.create!(
  name: "Viewer User",
  email: "viewer@logitrack.ie",
  password: "password123",
  role: "viewer"
)

statuses = ["Pending", "In Transit", "Delayed", "Delivered"]
cities = Shipment::ROI_CITIES

50.times do
  origin = cities.sample
  destination = (cities - [origin]).sample
  warehouse = warehouses.sample
  status = statuses.sample

  shipment = Shipment.create!(
    origin: origin,
    destination: destination,
    status: status,
    weight_kg: rand(10..80),
    distance_km: rand(60..520),
    estimated_delivery: rand(1..10).days.from_now,
    delivered_at: status == "Delivered" ? Time.current - rand(1..48).hours : nil,
    warehouse: warehouse
  )

  Route.create!(
    shipment: shipment,
    route_name: "#{origin} to #{destination} Primary Route",
    distance_km: shipment.distance_km,
    traffic_level: ["Low", "Medium", "High"].sample,
    fuel_cost: (shipment.distance_km * rand(0.35..0.65)).round(2),
    delivery_score: rand(45..98)
  )
end

Warehouse.find_each do |warehouse|
  stock = warehouse.shipments.where(status: Shipment::WAREHOUSE_STOCK_STATUSES).sum(:weight_kg).to_i
  warehouse.update_column(:current_stock, stock)
end

puts "Seed completed"
puts "Warehouses: #{Warehouse.count}"
puts "Shipments: #{Shipment.count}"
puts "Routes: #{Route.count}"
puts "Users: #{User.count}"
puts "Admin login: admin@logitrack.ie / password123"
puts "Manager login: manager@logitrack.ie / password123"
puts "Viewer login: viewer@logitrack.ie / password123"