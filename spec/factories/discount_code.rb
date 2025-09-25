FactoryBot.define do
  factory :discount_code do
    sequence(:code) { |n| "discount#{n}" }
    deduction_in_percent { 1 }
  end
end
