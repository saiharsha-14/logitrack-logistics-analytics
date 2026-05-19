class CreateShipments < ActiveRecord::Migration[7.2]
  def change
    create_table :shipments do |t|
      t.string :tracking_number
      t.string :origin
      t.string :destination
      t.string :status
      t.float :weight_kg
      t.float :distance_km
      t.datetime :estimated_delivery
      t.datetime :delivered_at
      t.references :warehouse, null: false, foreign_key: true

      t.timestamps
    end
  end
end
