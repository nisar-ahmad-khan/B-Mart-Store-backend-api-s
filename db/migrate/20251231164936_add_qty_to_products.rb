class AddQtyToProducts < ActiveRecord::Migration[8.1]
  def change
    add_column :products, :qty, :integer
  end
end
