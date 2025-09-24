class CreateOrders < ActiveRecord::Migration[8.0]
  enable_extension 'pgcrypto' unless extension_enabled?('pgcrypto')

  def change
    create_table :orders, id: :uuid do |t|
      t.string :state
      t.string :discountCode

      t.timestamps
    end
  end
end
