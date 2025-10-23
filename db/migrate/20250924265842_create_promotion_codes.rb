class CreatePromotionCodes < ActiveRecord::Migration[8.0]
  def change
    create_table :promotion_codes do |t|
      t.string :code
      t.integer :from
      t.integer :to
      t.string :target
      t.string :target_size

      t.timestamps
    end

    create_table :promotion_code_orders do |t|
      t.belongs_to :promotion_code
      t.belongs_to :order

      t.timestamps
    end
  end
end
