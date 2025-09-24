class Item < ApplicationRecord
  belongs_to :order

  validates :name, inclusion: { in: Settings.pizzas.keys }
  validates :size, inclusion: { in: Settings.size_multipliers.keys }

  def price
    base_cost = Settings.pizzas[name]

    extras_cost = 0 # TODO: add extra ingredients here

    size_multiplier = Settings.size_multipliers[size]

    return ((base_cost + extras_cost) * size_multiplier).round(2)
  end
end
