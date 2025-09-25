class PromotionCodeOrder < ActiveRecord::Base
  belongs_to :promotion_code
  belongs_to :order
end
