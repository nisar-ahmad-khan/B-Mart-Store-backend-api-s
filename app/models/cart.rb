class Cart < ApplicationRecord
  belongs_to :user
  belongs_to :product
  validates :name , presence: true
  validates :price , presence: true

  before_save :totals
  private

  def totals
    self.price = self.price * self.qty
  end
end
