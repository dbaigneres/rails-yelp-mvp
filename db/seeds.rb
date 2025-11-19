# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

restaurants = [
  { name: "La Tour d'Argent", address: "15 Quai de la Tournelle, 75005 Paris", phone_number: "01 43 54 23 31", category: "french" },
  { name: "Sakura", address: "12 Rue de Tokyo, Paris", phone_number: "01 45 67 89 10", category: "japanese" },
  { name: "Bella Italia", address: "23 Rue de Rome, Paris", phone_number: "01 23 45 67 89", category: "italian" },
  { name: "Dragon Wok", address: "8 Rue de Pékin, Paris", phone_number: "01 98 76 54 32", category: "chinese" },
  { name: "Chez Belge", address: "5 Rue de Bruxelles, Paris", phone_number: "01 11 22 33 44", category: "belgian" }
]

restaurants.each do |attrs|
  Restaurant.create!(attrs)
end
