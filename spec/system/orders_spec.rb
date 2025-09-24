require 'rails_helper'

RSpec.describe 'Order management', type: :system do
  before do 
    driven_by(:rack_test)

    Ingredient.load
    DiscountCode.load
    PromotionCode.load
  end

  context 'when an order exists' do
    let!(:order) { create(:order) }

    it 'shows orders' do
      visit orders_url

      expect(page).to have_text "€"
    end

    it 'can complete orders' do
      visit orders_url

      click_button "Complete", match: :first

      expect(page).to have_text "Order was successfully completed"
      expect(page).not_to have_text "€"
    end
  end
end
