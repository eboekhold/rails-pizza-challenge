class Item < ApplicationRecord
  belongs_to :order

  has_many :ingredient_additions
  has_many :ingredient_removals

  has_many :additions, through: :ingredient_additions, source: :ingredient
  has_many :removals, through: :ingredient_removals, source: :ingredient

  validates :name, inclusion: { in: Settings.pizzas.keys.map(&:to_s) }
  validates :size, inclusion: { in: Settings.size_multipliers.keys.map(&:to_s) }

  def price
    base_cost = Settings.pizzas[name]

    extras_cost = additions.map(&:price).sum

    size_multiplier = Settings.size_multipliers[size]

    return ((base_cost + extras_cost) * size_multiplier).round(2)
  end
end
