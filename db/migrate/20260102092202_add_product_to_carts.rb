class AddProductToCarts < ActiveRecord::Migration[8.1]
  def change
    add_reference :carts, :product, null: false, foreign_key: true
  end
end
