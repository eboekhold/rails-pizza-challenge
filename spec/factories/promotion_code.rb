FactoryBot.define do  
  factory :promotion_code do
    sequence(:code) { |n| "promotion#{n}" }
    from { 2 }
    to { 1 }
    target { "Margherita" }
    target_size { "Medium" }
  end
end
