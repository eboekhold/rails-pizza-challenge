class PromotionCode < ApplicationRecord
  validates :code, uniqueness: true

  has_many :orders

  def self.load
    ActiveRecord::Base.transaction do
      Settings.promotions.each do |code, promotion|
        PromotionCode.create!(code: code, target: promotion[:target], target_size: promotion[:target_size], from: promotion[:from], to: promotion[:to])
      end
    end
  end
end
