require "rails_helper"

describe Order, type: :model do
  describe "#price" do
    before { Ingredient.load }

    let(:order) { build(:order) }

    subject { order.price }

    context "when the order contains two margherita pizzas" do
      let(:order) { build(:order, items: build_list(:item, 2, name: "Margherita", size: "Medium")) }

      it { is_expected.to eq 10 }

      context "when the order has 5% discount" do
        let(:discount_code) { build(:discount_code, deduction_in_percent: 5) }

        before { order.discount_code = discount_code }

        it { is_expected.to eq 9.5 }
      end
    end

    context "when the order has a matching promotion" do
      let(:order) { build(:order, items: build_list(:item, 2, name: "Salami", size: "Small"), promotion_codes: [promotion_code]) }
      let(:promotion_code) { build(:promotion_code, target: "Salami", target_size: "Small", from: 2, to: 1) }

      it { is_expected.to eq 4.2 }

      context "when the promotion can be applied twice" do
        let(:order) { build(:order, items: build_list(:item, 3, name: "Salami", size: "Small"), promotion_codes: [promotion_code]) }

        it { is_expected.to eq 8.4 }
      end

      context "when the order has the same promo code twice" do
        before do
          promotion_code.save # adding the same record twice to an association doesn't work if that record is not persisted
          order.promotion_codes << promotion_code
        end

        it { is_expected.to eq 4.2 }
      end

      context "and also a 5% discount" do
        let(:discount_code) { build(:discount_code, deduction_in_percent: 5) }

        before { order.discount_code = discount_code }

        it { is_expected.to eq 3.99 }
      end
    end

    xcontext "when the order has two matching promotions" do
    end
  end

  describe "#promo_flat_discount" do
    let(:order) { build(:order, promotion_codes: promotion_codes) }

    subject { order.promo_flat_discount }

    context "when the order has no promotion code" do
      let(:promotion_codes) { [] }

      it { is_expected.to eq 0 }
    end

    context "when the order matches one promotion code" do
      let(:promotion_codes) { [build(:promotion_code, target: "Margherita", target_size: "Medium", from: 3, to: 2)] }

      before do
        order.items << build(:item, order: order, name: "Margherita", size: "Medium")
        order.items << build(:item, order: order, name: "Margherita", size: "Medium")
        order.items << build(:item, order: order, name: "Margherita", size: "Medium")
      end

      context "three for two" do
        before do
          promotion_codes.first.from = 3
          promotion_codes.first.to = 2
        end

        it { is_expected.to eq 5 }
      end

      context "three for one" do
        before do
          promotion_codes.first.from = 3
          promotion_codes.first.to = 1
        end

        it { is_expected.to eq 10 }
      end
    end

    xcontext "when the order matches two promotion codes" do
    end

    xdescribe "it does not affect extra ingredients added" do
    end
  end

  describe "#discount_multiplier" do
    let(:order) { build(:order, discount_code: discount_code) }

    subject { order.discount_multiplier }

    context "when the order has no discount code" do
      let(:discount_code) { nil }

      it { is_expected.to eq 1 }
    end

    context "when the order has a discount code" do
      let(:discount_code) { build(:discount_code, deduction_in_percent: 42) }

      it { is_expected.not_to eq 1 }
    end
  end
end
