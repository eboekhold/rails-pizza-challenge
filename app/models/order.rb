class Order < ApplicationRecord
  validates :state, inclusion: { in: %w[OPEN CLOSED] }
end
