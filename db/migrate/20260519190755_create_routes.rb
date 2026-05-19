class CreateRoutes < ActiveRecord::Migration[7.2]
  def change
    create_table :routes do |t|
      t.references :shipment, null: false, foreign_key: true
      t.string :route_name
      t.float :distance_km
      t.string :traffic_level
      t.float :fuel_cost
      t.integer :delivery_score

      t.timestamps
    end
  end
end
