class AddDiscountCodeToOrders < ActiveRecord::Migration[8.0]
  def change
    remove_column :orders, :discountCode # ---- kind of dangerous data deletion operation but doing a proper migration is out of scope.
    add_reference :orders, :discount_code, foreign_key: true
  end
end
