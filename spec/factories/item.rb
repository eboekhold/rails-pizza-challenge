FactoryBot.define do
  factory :item do
    order

    name { Settings.pizzas.keys.first.to_s }
    size { Settings.size_multipliers.keys.first.to_s }
  end
end