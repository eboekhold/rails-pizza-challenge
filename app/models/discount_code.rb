class DiscountCode < ApplicationRecord
  validates :code, uniqueness: true

  has_many :orders

  def self.load
    ActiveRecord::Base.transaction do
      Settings.discounts.each do |code, discount|
        DiscountCode.create!(code: code, deduction_in_percent: discount.deduction_in_percent)
      end
    end
  end

  def discount_multiplier
    return (100 - deduction_in_percent) / 100
  end
end
