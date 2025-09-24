FactoryBot.define do
  factory :discount_code do
    sequence(:code) { 'discount#{n}' }
    deduction_in_percent { 1 }
  end
end