require 'rails_helper'

describe Item, type: :model do
  before do
    Ingredient.load
    DiscountCode.load
    PromotionCode.load
  end

  describe "#price" do
    let(:order) { build(:order, items: [pizza]) }

    subject { order.price }

    context "when the item is a medium margherita pizza" do
      let(:pizza) { build(:item, name: "Margherita", size: "Medium") }

      it { is_expected.to eq 5 }

      context "when an extra ingredient is added" do
        before { pizza.additions << Ingredient.first }

        it { is_expected.not_to eq 5 }
      end

      context "when an ingredient is removed" do
        before { pizza.removals << Ingredient.first }

        it { is_expected.to eq 5 }
      end
    end

    context "when the item is a large salami pizza" do
      let(:pizza) { build(:item, name: "Salami", size: "Large") }

      it { is_expected.to eq 7.8 }
    end
  end
end
