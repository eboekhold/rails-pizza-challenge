# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

ActiveRecord::Base.transaction do
  # Setup static stuff from config.yml
  Ingredient.load
  DiscountCode.load
  PromotionCode.load

  # Get sample records from orders.json
  require 'json'

  file = File.open('data/orders.json').read
  json_data = JSON.parse file

  #TODO: wrap this in a transaction maybe, more failure resist if do
  json_data.each do |data|
    # Map JSON naming conventions to Rails ones
    data["created_at"] = data.delete "createdAt"
    
    # Map discount codes to discount IDs
    discount_code_code = data.delete "discountCode"
    data["discount_code_id"] = DiscountCode.find_by(code: discount_code_code)&.id

    # Skip params that are not implemented yet
    data.delete "promotionCodes"

    # Extract params that are filled during build process
    items = data.delete "items"

    # build the objects
    order = Order.build(data)

    items.each do |item|
      additions = item.delete "add"
      removals = item.delete "remove"

      built_item = order.items.build(item)

      additions.each do |addition|
        built_item.additions << Ingredient.find_by(name: addition)
      end

      removals.each do |removal|
        built_item.removals << Ingredient.find_by(name: removal)
      end
    end

    order.save!
  end
end