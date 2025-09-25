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

      context "and also a 5% discount" do
        let(:discount_code) { build(:discount_code, deduction_in_percent: 5) }

        before { order.discount_code = discount_code }

        it { is_expected.to eq 3.99 }
      end

      describe "it does not affect the extra ingredients" do
        let(:onion) { Ingredient.find_by(name: "Onions") }

        before do
          order.items.each do |item|
            item.additions << onion
          end
        end

        it { is_expected.to eq 5.6 } # 4.2 + twice onions modified by small
      end
    end
  end

  describe "#flat_discount_from_promo" do
    let(:three_for_two) { build(:promotion_code, target: "Margherita", target_size: "Medium", from: 3, to: 2) }
    let(:three_for_one) { build(:promotion_code, target: "Margherita", target_size: "Medium", from: 3, to: 1) }

    let(:items) { [] }
    let(:order) { build(:order, items: items, promotion_codes: promotion_codes) }

    subject { order.flat_discount_from_promo }

    context "when the order has no promotion code" do
      let(:promotion_codes) { [] }

      it { is_expected.to eq 0 }
    end

    context "when the order has one promotion code but it doesn't match the order" do
      let(:items) { build_list(:item, 2, name: "Margherita", size: "Medium") }
      let(:order) { build(:order, items: items, promotion_codes: [three_for_one]) }

      it { is_expected.to eq 0 }
    end

    context "when the order has one promotion code" do
      let(:items) { build_list(:item, 3, name: "Margherita", size: "Medium") }
      let(:order) { build(:order, items: items, promotion_codes: [promotion_code]) }

      context "three for two" do
        let(:promotion_code) { three_for_two }

        it { is_expected.to eq 5 }
      end

      context "three for one" do
        let(:promotion_code) { three_for_one }

        it { is_expected.to eq 10 }
      end

      context "when the promotion applies twice" do
        let(:promotion_code) { three_for_two }
        let(:items) { build_list(:item, 6, name: "Margherita", size: "Medium") }

        it { is_expected.to eq 10 }
      end

      context "when the same promotion code was put in multiple times" do
        let(:promotion_code) { three_for_two }

        before do
          promotion_code.save # adding the same record twice to an association doesn't work if that record is not persisted
          order.promotion_codes << promotion_code
        end
        it { expect(order.promotion_codes.length).not_to eq 1 } # this is more to verify that both codes got added

        it { is_expected.to eq 5 }
      end
    end

    context "when the order matches two promotion codes" do
      let(:items) { build_list(:item, 3, name: "Margherita", size: "Medium") }
      let(:order) { build(:order, items: items, promotion_codes: [three_for_two, three_for_one]) }

      # kinda weird to test this by applying similar promo codes on the same items to the point the order is free but
      #   that's probably something we have to clarify with the client anyway.
      it { is_expected.to eq 15 }
    end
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
