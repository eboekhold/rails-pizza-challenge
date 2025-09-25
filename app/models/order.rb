class Order < ApplicationRecord
  validates :state, inclusion: {in: %w[OPEN CLOSED]}

  has_many :items

  belongs_to :discount_code, optional: true

  has_many :promotion_code_orders
  has_many :promotion_codes, through: :promotion_code_orders

  def price
    base_cost = items.map(&:price).sum

    with_promos = base_cost - flat_discount_from_promo

    (with_promos * discount_multiplier).round(2)
  end

  def flat_discount_from_promo
    flat_discount = 0

    promotion_codes.uniq.each do |promotion_code|
      matching_items = items.select { |item| item.name == promotion_code.target && item.size == promotion_code.target_size }

      promo_match_count = (matching_items.count / promotion_code.from).floor

      number_items_discounted = promo_match_count * (promotion_code.from - promotion_code.to)

      flat_discount += number_items_discounted * matching_items.first.price_without_extras # Assumes matching items will have identical price
    end

    flat_discount
  end

  def discount_multiplier
    discount_code&.discount_multiplier || 1
  end
end
