class CreateDiscountCodes < ActiveRecord::Migration[8.0]
  def change
    create_table :discount_codes do |t|
      t.string :code
      t.decimal :deduction_in_percent

      t.timestamps
    end
  end
end
