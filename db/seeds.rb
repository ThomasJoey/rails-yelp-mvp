# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end


# # Nettoyage
# Review.destroy_all
# Restaurant.destroy_all

# # Création d'un restaurant
# restaurant = Restaurant.create!(
#   name: "coco",
#   address: "coco",
#   category: "chinese"
# )

# # Création d'un avis pour ce restaurant
# Review.create!(
#   restaurant: restaurant,
#   content: "Service impeccable, plats délicieux.",
#   rating: 5
# )

# puts "Seed terminé : #{Restaurant.count} restaurant(s), #{Review.count} review(s) créés."


puts "Cleaning database..."
Review.destroy_all
Restaurant.destroy_all

CATEGORIES = %w[chinese italian japanese french belgian].freeze

puts "Creating restaurants..."
restaurants = Restaurant.create!([
  { name: "Le Bistrot des Amis", address: "12 rue de la Paix, Paris", phone_number: "01 23 45 67 89", category: "french" },
  { name: "Bella Napoli",        address: "8 via Roma, Lyon",        phone_number: "04 56 78 90 12", category: "italian" },
  { name: "Sushi Kawa",          address: "3 rue du Japon, Paris",   phone_number: "01 98 76 54 32", category: "japanese" },
  { name: "Wok Palace",          address: "25 av. de Chine, Paris",  phone_number: "01 11 22 33 44", category: "chinese" },
  { name: "Bruxelles House",     address: "7 Grand-Place, Lille",    phone_number: "03 22 11 00 99", category: "belgian" }
])
puts "Creating reviews..."
def add_reviews_for(restaurant)
  reviews = [
    { content: "Très bon !",             rating: 5 },
    { content: "Service correct.",       rating: 3 },
    { content: "Peut mieux faire...",    rating: 2 }
  ]
  reviews.each { |attrs| restaurant.reviews.create!(attrs) }
end
restaurants.each { |r| add_reviews_for(r) }
puts "Done! #{Restaurant.count} restaurants, #{Review.count} reviews."
