require 'rails_helper'

describe Order, type: :model do
  describe '#price' do
    before do
      Ingredient.load
      PromotionCode.load
    end

    let(:order) { build(:order) }

    subject { order.price }

    context 'when the order contains two margherita pizzas' do 
      let(:order) { build(:order, items: build_list(:item, 2, name: 'Margherita', size: 'Medium')) }

      it { is_expected.to eq 10 }

      context 'when the order has 5% discount' do 
        let(:discount_code) { build(:discount_code, deduction_in_percent: 5) }

        before { order.discount_code = discount_code }

        it { is_expected.to eq 9.5 }
      end
    end

    xcontext 'when the order matches a promotion' do 
      let(:order) { build(:order, items: build_list(:item, 2, name: 'Salami', size: 'Small')) }

      it { is_expected.to eq 4.2 }
    end
  end

  describe '#discount_multiplier' do
    let(:order) { build(:order, discount_code: discount_code) }
    
    subject { order.discount_multiplier }

    context 'when the order has no discount code' do
      let(:order) { build(:order, discount_code: nil) }

      it { is_expected.to eq 1 }
    end

    context 'when the order has a discount code' do
      let(:discount_code) { build(:discount_code, deduction_in_percent: 42) }

      it { is_expected.not_to eq 1 }
    end
  end
end
