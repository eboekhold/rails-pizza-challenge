class Order < ApplicationRecord
  validates :state, inclusion: { in: %w[OPEN CLOSED] }

  has_many :items
end
