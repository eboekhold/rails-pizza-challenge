class Item < ApplicationRecord
  belongs_to :order

  has_many :ingredient_additions
  has_many :ingredient_removals

  has_many :additions, through: :ingredient_additions, source: :ingredient
  has_many :removals, through: :ingredient_removals, source: :ingredient

  validates :name, inclusion: {in: Settings.pizzas.keys.map(&:to_s)}
  validates :size, inclusion: {in: Settings.size_multipliers.keys.map(&:to_s)}

  def price
    base_cost = Settings.pizzas[name]

    ((base_cost * size_multiplier) + extras_cost).round(2)
  end

  def price_without_extras
    price - extras_cost
  end

  def extras_cost
    additions.map(&:price).sum * size_multiplier
  end

  def size_multiplier
    Settings.size_multipliers[size]
  end
end
