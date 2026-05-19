class CreateWarehouses < ActiveRecord::Migration[7.2]
  def change
    create_table :warehouses do |t|
      t.string :name
      t.string :city
      t.integer :capacity
      t.integer :current_stock
      t.float :latitude
      t.float :longitude

      t.timestamps
    end
  end
end
