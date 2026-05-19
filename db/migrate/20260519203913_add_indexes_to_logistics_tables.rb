class AddIndexesToLogisticsTables < ActiveRecord::Migration[7.2]
  def change
    add_index :shipments, :tracking_number, unique: true, if_not_exists: true
    add_index :shipments, :status, if_not_exists: true
    add_index :shipments, :created_at, if_not_exists: true

    add_index :warehouses, :city, if_not_exists: true
    add_index :warehouses, :created_at, if_not_exists: true
  end
end