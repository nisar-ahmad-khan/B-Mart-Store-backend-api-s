class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable,
         :jwt_authenticatable , jwt_revocation_strategy: Devise::JWT::RevocationStrategies::Null

         has_many :products
         has_many :carts
        has_many :orders
         enum :role, {
          user: "user",
          admin: "admin",
          vendor: "vendor"
         }
end
