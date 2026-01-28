class CreateCarts < ActiveRecord::Migration[8.1]
  def change
    create_table :carts do |t|
      t.string :name
      t.text :description
      t.decimal :price
      t.integer :qty

      t.timestamps
    end
  end
end
