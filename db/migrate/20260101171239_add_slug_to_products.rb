class AddSlugToProducts < ActiveRecord::Migration[8.1]
  def change
    add_column :products, :slug, :string
  end
end
