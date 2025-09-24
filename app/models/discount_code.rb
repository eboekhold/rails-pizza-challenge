class DiscountCode < ApplicationRecord
  def self.load
    ActiveRecord::Base.transaction do
      Settings.discounts.each do |code, discount|
        DiscountCode.create!(code: code, deduction_in_percent: discount.deduction_in_percent)
      end
    end
  end
end
