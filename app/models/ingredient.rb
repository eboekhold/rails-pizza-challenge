class Ingredient < ApplicationRecord
  validates :name, inclusion: { in: Settings.ingredients.keys.map(&:to_s) }, uniqueness: true

  def self.load
    ActiveRecord::Base.transaction do
      Settings.ingredients.each do |name, _|
        self.create!(name: name)
      end
    end
  end

  def price
    Settings.ingredients[name]
  end
end
