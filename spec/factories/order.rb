FactoryBot.define do
  factory :order do
    state { "OPEN" }

    trait :discounted do
      discount_code { "SAVE5" }
    end
  end
end