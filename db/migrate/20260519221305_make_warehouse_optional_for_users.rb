class MakeWarehouseOptionalForUsers < ActiveRecord::Migration[7.2]
  def change
    change_column_null :users, :warehouse_id, true
  end
end