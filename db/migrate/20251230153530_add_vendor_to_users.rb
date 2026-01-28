class AddVendorToUsers < ActiveRecord::Migration[8.1]
  def change
    add_column :users, :vendor, :boolean
  end
end
