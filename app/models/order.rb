class Order < ApplicationRecord
  validates :state, inclusion: { in: %w[OPEN CLOSED] }

  has_many :items

  def price
    base_cost = items.map(&:price).sum
  end
end
