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

ActiveRecord::Schema[8.0].define(version: 2025_11_25_201523) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "cities", force: :cascade do |t|
    t.text "city_name"
    t.integer "postcode"
    t.float "lat_coord"
    t.float "long_coord"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "event_ev_types", force: :cascade do |t|
    t.bigint "event_id", null: false
    t.bigint "event_type_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["event_id", "event_type_id"], name: "index_event_ev_types_on_event_id_and_event_type_id", unique: true
    t.index ["event_id"], name: "index_event_ev_types_on_event_id"
    t.index ["event_type_id"], name: "index_event_ev_types_on_event_type_id"
  end

  create_table "event_pictures", force: :cascade do |t|
    t.bigint "event_id", null: false
    t.text "img_path"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["event_id"], name: "index_event_pictures_on_event_id"
  end

  create_table "event_types", force: :cascade do |t|
    t.text "type_label"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "events", force: :cascade do |t|
    t.bigint "event_city_id", null: false
    t.bigint "created_by_id", null: false
    t.text "title"
    t.text "description"
    t.text "location"
    t.float "lat_coord"
    t.float "long_coord"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.datetime "event_date"
    t.index ["created_by_id"], name: "index_events_on_created_by_id"
    t.index ["event_city_id"], name: "index_events_on_event_city_id"
  end

  create_table "invoices", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.bigint "event_id", null: false
    t.decimal "amount", precision: 10, scale: 2, null: false
    t.string "currency", limit: 3, default: "EUR"
    t.string "payment_status", default: "pending", null: false
    t.datetime "paid_at", precision: nil
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["event_id"], name: "index_invoices_on_event_id"
    t.index ["user_id"], name: "index_invoices_on_user_id"
    t.check_constraint "currency::text = ANY (ARRAY['EUR'::character varying::text, 'USD'::character varying::text])", name: "currency_check"
    t.check_constraint "payment_status::text = ANY (ARRAY['pending'::character varying::text, 'paid'::character varying::text, 'failed'::character varying::text, 'refunded'::character varying::text])", name: "payment_status_check"
  end

  create_table "user_subscriptions", force: :cascade do |t|
    t.bigint "follower_id", null: false
    t.bigint "followed_id", null: false
    t.datetime "created_at", precision: nil, default: -> { "CURRENT_TIMESTAMP" }
    t.index ["followed_id"], name: "index_user_subscriptions_on_followed_id"
    t.index ["follower_id", "followed_id"], name: "index_user_subscriptions_on_follower_id_and_followed_id", unique: true
    t.index ["follower_id"], name: "index_user_subscriptions_on_follower_id"
  end

  create_table "users", force: :cascade do |t|
    t.bigint "city_id", null: false
    t.text "first_name"
    t.text "last_name"
    t.text "nickname"
    t.text "email"
    t.text "passwd_digest"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "pfp_path"
    t.index ["city_id"], name: "index_users_on_city_id"
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["nickname"], name: "index_users_on_nickname", unique: true
  end

  add_foreign_key "event_ev_types", "event_types"
  add_foreign_key "event_ev_types", "events"
  add_foreign_key "event_pictures", "events"
  add_foreign_key "events", "cities", column: "event_city_id"
  add_foreign_key "events", "users", column: "created_by_id"
  add_foreign_key "invoices", "events"
  add_foreign_key "invoices", "users"
  add_foreign_key "user_subscriptions", "users", column: "followed_id"
  add_foreign_key "user_subscriptions", "users", column: "follower_id"
  add_foreign_key "users", "cities"
end
