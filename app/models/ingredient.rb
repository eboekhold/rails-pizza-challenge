class Ingredient < ApplicationRecord
  validates :name, inclusion: { in: Settings.ingredients.keys.map(&:to_s) }, uniqueness: true

  def price
    Settings.ingredients[name]
  end
end
