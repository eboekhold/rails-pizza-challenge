class Order < ApplicationRecord
  validates :state, inclusion: { in: %w[OPEN CLOSED] }

  has_many :items

  belongs_to :discount_code, optional: true

  def price
    base_cost = items.map(&:price).sum 

    return (base_cost * discount_multiplier).round(2)
  end

  def discount_multiplier
    discount_code&.discount_multiplier || 1
  end
end
