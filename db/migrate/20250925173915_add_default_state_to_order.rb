class AddDefaultStateToOrder < ActiveRecord::Migration[8.0]
  def change
    change_column_default :orders, :state, from: nil, to: "OPEN"
  end
end
