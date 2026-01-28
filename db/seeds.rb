# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

# admin = {[
#   name: => "Admin",
#   email: => "nisar@gmail.com",
#   password: => "password123",
#   role: => "admin",
# ]
# }

# admin.each do |ad|
#   User.create(name: ad.name , email: ad.email , encrypted_password: ad.password , role: ad.role)
# end