class CreateInventoryReservations < ActiveRecord::Migration[7.2]
  def change
    create_table :inventory_reservations do |t|
      t.references :order_item, null: false, foreign_key: true
      t.integer :reserved_quantity
      t.string :status

      t.timestamps
    end
  end
end
