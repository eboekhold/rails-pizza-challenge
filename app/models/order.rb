class Order < ApplicationRecord
  validates :state, inclusion: { in: %w[OPEN CLOSED] }

  has_many :items

  def price
    base_cost = items.map(&:price).sum

    return (base_cost * discount).round(2)
  end

  def discount
    deduction_in_percent = DiscountCode.find_by(code: discountCode)&.deduction_in_percent || 0

    # Do percentage math shenanigans so you can use the value for multiplication.
    return (100 - deduction_in_percent) / 100
  end
end
