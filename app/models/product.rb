class Product < ApplicationRecord
  belongs_to :user
  belongs_to :category
  has_many :carts
  has_many :orders
  validates :name, presence: true
  validates :description, presence: true
  validates :price, presence: true
  validates :qty , presence: true
  
  after_initialize do
    self.active = true if self.active.nil?
  end
  before_save :genSlug

  private

  def genSlug
    self.slug = self.name.parameterize
  end
end
