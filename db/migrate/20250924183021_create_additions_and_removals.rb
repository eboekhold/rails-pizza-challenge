class CreateAdditionsAndRemovals < ActiveRecord::Migration[8.0]
  def change
    create_table :ingredient_additions do |t|
      t.belongs_to :ingredient
      t.belongs_to :item

      t.timestamps
    end

    create_table :ingredient_removals do |t|
      t.belongs_to :ingredient
      t.belongs_to :item

      t.timestamps
    end
  end
end
