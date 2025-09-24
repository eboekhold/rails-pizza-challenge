require 'rails_helper'

describe Order, type: :model do
  before do
    Ingredient.load
    DiscountCode.load
    PromotionCode.load
  end

  describe '#price' do
    let(:order) { build(:order) }

    subject { order.price }

    context 'when the order contains two margherita pizzas' do 
      let(:order) { build(:order, items: build_list(:item, 2, name: 'Margherita', size: 'Medium')) }

      it { is_expected.to eq 10 }

      context 'when the order has 5% discount' do 
        before { order.discountCode = "SAVE5" }

        it { is_expected.to eq 9.5 }
      end
    end

    context 'when the order matches a promotion' do 
      let(:order) { build(:order, items: build_list(:item, 2, name: 'Salami', size: 'Small')) }

      it { is_expected.to eq 4.2 }
    end
  end
end