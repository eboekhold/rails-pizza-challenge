require "rails_helper"

describe Item, type: :model do
  before { Ingredient.load }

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

  describe "#price_without_extras" do
    let(:pizza) { build(:item, name: "Margherita", size: "Medium", additions: extras) }

    subject { pizza.price_without_extras }

    context "when the pizza has no extras" do
      let(:extras) { [] }

      it { is_expected.to eq 5 }
    end

    context "when the pizza has some extras" do
      let(:extras) { [Ingredient.first, Ingredient.last] }

      it { is_expected.to eq 5 }
    end
  end

  describe "#extras_cost" do
    let(:pizza) { build(:item, name: "Margherita", size: "Medium", additions: extras) }
    let(:extras) { [] }

    subject { pizza.extras_cost }

    context "when the pizza has no extras" do
      let(:extras) { [] }

      it { is_expected.to eq 0 }
    end

    context "when the pizza has extra onions" do
      let(:extras) { [Ingredient.find_by(name: "Onions")] }

      it { is_expected.to eq 1 }

      context "when the pizza is large" do
        before { pizza.size = "Large" }

        it { is_expected.to eq 1.3 }
      end
    end

    context "when the pizza has lots of extra onions" do
      let(:onions) { Ingredient.find_by(name: "Onions") }
      let(:extras) { [onions, onions] }

      it { is_expected.to eq 2 }
    end
  end
end
