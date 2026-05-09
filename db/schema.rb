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

ActiveRecord::Schema[8.0].define(version: 2026_05_09_124534) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "circle_stocks", force: :cascade do |t|
    t.string "model", null: false
    t.string "model_type", null: false
    t.decimal "stock_value", precision: 10, scale: 2
  end

  create_table "customers", primary_key: "customer_id", id: :string, force: :cascade do |t|
    t.string "name", null: false
    t.string "surname", null: false
    t.string "country"
  end

  create_table "orders", force: :cascade do |t|
    t.string "customer_id"
    t.integer "product_id"
    t.integer "quantity", null: false
    t.decimal "spend", precision: 10, scale: 2
    t.string "buyer"
    t.date "order_date"
  end

  create_table "people", force: :cascade do |t|
    t.string "name", null: false
    t.string "surname", null: false
    t.date "birth_date"
    t.integer "number_of_children", default: 0
    t.decimal "time_for_each_child", precision: 10, scale: 2
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "products", force: :cascade do |t|
    t.string "name", null: false
    t.decimal "price", precision: 10, scale: 2
  end
end
