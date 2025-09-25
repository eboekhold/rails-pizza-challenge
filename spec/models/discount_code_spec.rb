require 'rails_helper'

describe DiscountCode, type: :model do
  # TODO: maybe spec loading if we keep it in the models

  describe '#discount_multiplier' do
    let(:discount_code) { build(:discount_code, deduction_in_percent: deduction_in_percent) }

    subject { discount_code.discount_multiplier }

    context 'when the deduction_in_percent is 42' do
      let(:deduction_in_percent) { 42 }

      it { is_expected.to eq 0.58 }
    end
  end
end
