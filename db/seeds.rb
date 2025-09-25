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

  # ===============================================
  # this loading data stuff below rly need refactor
  #   ..but to where? 🤔
  # somewhere Orders#Post could reach frfr
  # ===============================================

  # Get sample records from orders.json
  require 'json'

  file = File.open('data/orders.json').read
  json_data = JSON.parse file

  json_data.each do |data|
    # Map JSON naming conventions to Rails ones
    data["created_at"] = data.delete "createdAt"
    
    # Map discount codes to discount IDs
    discount_code_code = data.delete "discountCode"
    data["discount_code_id"] = DiscountCode.find_by(code: discount_code_code)&.id

    # Extract params that are filled during build process
    items = data.delete "items"
    promotion_code_codes = data.delete "promotionCodes"

    # Build the Order record with the leftover data
    order = Order.build(data)

    # Put all the items (pizza's and such) into the order.items association
    items.each do |item|
      additions = item.delete "add"
      removals = item.delete "remove"

      # Build the item with the leftover data
      built_item = order.items.build(item)

      # Put all the additions into the item.additions association
      additions.each do |addition|
        built_item.additions << Ingredient.find_by(name: addition)
      end

      # Put all the removals in the item.removals association
      removals.each do |removal|
        built_item.removals << Ingredient.find_by(name: removal)
      end
    end

    # Put all the promotion codes into the order.promotion_codes association
    promotion_code_codes.each do |promotion_code_code|
      order.promotion_codes << PromotionCode.find_by(code: promotion_code_code)
    end

    # Finally, save all the built records to the database
    order.save!
  end
end