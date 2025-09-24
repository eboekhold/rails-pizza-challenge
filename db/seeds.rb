# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end


# Get sample records from orders.json
require 'json'

file = File.open('data/orders.json').read
json_data = JSON.parse file

#TODO: wrap this in a transaction maybe, more failure resist if do
json_data.each do |data|
  # Map JSON naming conventions to Rails ones
  data["created_at"] = data.delete "createdAt"

  # Skip params that are not implemented yet
  # data.delete "items"
  data.delete "promotionCodes"

  # Extract params that are filled during build process
  items = data.delete "items"

  # Skip NIY params again
  items.each do |item|
    item.delete "add"
    item.delete "remove"
  end

  # build the objects
  order = Order.build(data)

  order.items.build(items)

  order.save!
end
