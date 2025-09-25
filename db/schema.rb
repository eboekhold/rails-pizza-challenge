# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.0].define(version: 2025_09_25_173915) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"
  enable_extension "pgcrypto"

  create_table "discount_codes", force: :cascade do |t|
    t.string "code"
    t.decimal "deduction_in_percent"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "ingredient_additions", force: :cascade do |t|
    t.bigint "ingredient_id"
    t.bigint "item_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["ingredient_id"], name: "index_ingredient_additions_on_ingredient_id"
    t.index ["item_id"], name: "index_ingredient_additions_on_item_id"
  end

  create_table "ingredient_removals", force: :cascade do |t|
    t.bigint "ingredient_id"
    t.bigint "item_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["ingredient_id"], name: "index_ingredient_removals_on_ingredient_id"
    t.index ["item_id"], name: "index_ingredient_removals_on_item_id"
  end

  create_table "ingredients", force: :cascade do |t|
    t.string "name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "items", force: :cascade do |t|
    t.string "name"
    t.string "size"
    t.uuid "order_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["order_id"], name: "index_items_on_order_id"
  end

  create_table "orders", id: :uuid, default: -> { "gen_random_uuid()" }, force: :cascade do |t|
    t.string "state", default: "OPEN"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "discount_code_id"
    t.index ["discount_code_id"], name: "index_orders_on_discount_code_id"
  end

  create_table "promotion_code_orders", force: :cascade do |t|
    t.bigint "promotion_code_id"
    t.bigint "order_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["order_id"], name: "index_promotion_code_orders_on_order_id"
    t.index ["promotion_code_id"], name: "index_promotion_code_orders_on_promotion_code_id"
  end

  create_table "promotion_codes", force: :cascade do |t|
    t.string "code"
    t.integer "from"
    t.integer "to"
    t.string "target"
    t.string "target_size"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  add_foreign_key "items", "orders"
  add_foreign_key "orders", "discount_codes"
end
