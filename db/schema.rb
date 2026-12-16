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

ActiveRecord::Schema[8.0].define(version: 2026_12_16_122400) do
  create_table "active_storage_attachments", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.string "name", null: false
    t.string "record_type", null: false
    t.bigint "record_id", null: false
    t.bigint "blob_id", null: false
    t.datetime "created_at", null: false
    t.index ["blob_id"], name: "index_active_storage_attachments_on_blob_id"
    t.index ["record_type", "record_id", "name", "blob_id"], name: "index_active_storage_attachments_uniqueness", unique: true
  end

  create_table "active_storage_blobs", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.string "key", null: false
    t.string "filename", null: false
    t.string "content_type"
    t.text "metadata"
    t.string "service_name", null: false
    t.bigint "byte_size", null: false
    t.string "checksum"
    t.datetime "created_at", null: false
    t.index ["key"], name: "index_active_storage_blobs_on_key", unique: true
  end

  create_table "active_storage_variant_records", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.bigint "blob_id", null: false
    t.string "variation_digest", null: false
    t.index ["blob_id", "variation_digest"], name: "index_active_storage_variant_records_uniqueness", unique: true
  end

  create_table "bookings", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.string "booking_code", null: false
    t.bigint "customer_id", null: false
    t.bigint "category_id", null: false
    t.bigint "mistri_id"
    t.string "title", null: false
    t.text "description", null: false
    t.string "address", null: false
    t.string "city"
    t.string "phone"
    t.date "preferred_date", null: false
    t.string "preferred_slot", default: "Morning (9 AM - 12 PM)", null: false
    t.integer "budget"
    t.integer "agreed_price"
    t.string "status", default: "open", null: false
    t.datetime "completed_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["booking_code"], name: "index_bookings_on_booking_code", unique: true
    t.index ["category_id"], name: "index_bookings_on_category_id"
    t.index ["customer_id"], name: "index_bookings_on_customer_id"
    t.index ["mistri_id"], name: "index_bookings_on_mistri_id"
    t.index ["preferred_date"], name: "index_bookings_on_preferred_date"
    t.index ["status"], name: "index_bookings_on_status"
  end

  create_table "categories", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.string "name", null: false
    t.string "name_hi"
    t.string "slug", null: false
    t.string "tagline", null: false
    t.string "tagline_hi"
    t.text "description"
    t.text "description_hi"
    t.text "skills_list"
    t.string "accent_color", default: "#6d28d9", null: false
    t.string "illustration_key", default: "plumber", null: false
    t.integer "starting_price"
    t.integer "position", default: 0, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["position"], name: "index_categories_on_position"
    t.index ["slug"], name: "index_categories_on_slug", unique: true
  end

  create_table "contacts", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.string "name", null: false
    t.string "email", null: false
    t.string "subject", null: false
    t.text "message", null: false
    t.string "status", default: "new", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "help_articles", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.string "category_slug", null: false
    t.string "category_name", null: false
    t.string "category_name_hi"
    t.string "category_description"
    t.string "slug", null: false
    t.string "title", null: false
    t.string "title_hi"
    t.text "body", null: false
    t.text "body_hi"
    t.boolean "popular", default: false, null: false
    t.integer "position", default: 0, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["category_slug"], name: "index_help_articles_on_category_slug"
    t.index ["slug"], name: "index_help_articles_on_slug", unique: true
  end

  create_table "messages", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.bigint "booking_id", null: false
    t.bigint "sender_id", null: false
    t.text "body", null: false
    t.datetime "read_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["booking_id"], name: "index_messages_on_booking_id"
    t.index ["sender_id"], name: "index_messages_on_sender_id"
  end

  create_table "quotes", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.bigint "booking_id", null: false
    t.bigint "mistri_id", null: false
    t.integer "amount", null: false
    t.string "rate_type", default: "fixed", null: false
    t.integer "estimated_days", default: 1, null: false
    t.text "message"
    t.string "status", default: "pending", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["booking_id", "mistri_id"], name: "index_quotes_on_booking_id_and_mistri_id", unique: true
    t.index ["booking_id"], name: "index_quotes_on_booking_id"
    t.index ["mistri_id"], name: "index_quotes_on_mistri_id"
    t.index ["status"], name: "index_quotes_on_status"
  end

  create_table "reviews", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.bigint "booking_id", null: false
    t.bigint "customer_id", null: false
    t.bigint "mistri_id", null: false
    t.integer "rating", null: false
    t.text "comment"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["booking_id"], name: "index_reviews_on_booking_id", unique: true
    t.index ["customer_id"], name: "index_reviews_on_customer_id"
    t.index ["mistri_id"], name: "index_reviews_on_mistri_id"
  end

  create_table "sessions", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.string "ip_address"
    t.string "user_agent"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id"], name: "index_sessions_on_user_id"
  end

  create_table "users", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.string "name", null: false
    t.string "email_address", null: false
    t.string "password_digest", null: false
    t.string "phone"
    t.string "address"
    t.string "city"
    t.string "role", default: "customer", null: false
    t.bigint "category_id"
    t.integer "experience_years", default: 0, null: false
    t.integer "daily_rate"
    t.string "rate_unit", default: "visit", null: false
    t.boolean "verified", default: false, null: false
    t.boolean "available", default: true, null: false
    t.text "bio"
    t.text "skills"
    t.string "avatar_key"
    t.string "referral_code"
    t.integer "referral_points", default: 0, null: false
    t.string "locale", default: "en", null: false
    t.boolean "terms_accepted", default: false, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["category_id"], name: "index_users_on_category_id"
    t.index ["email_address"], name: "index_users_on_email_address", unique: true
    t.index ["referral_code"], name: "index_users_on_referral_code", unique: true
    t.index ["role"], name: "index_users_on_role"
    t.index ["verified"], name: "index_users_on_verified"
  end

  create_table "wallet_transactions", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.bigint "booking_id"
    t.integer "amount", null: false
    t.string "kind", null: false
    t.string "description"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["booking_id"], name: "index_wallet_transactions_on_booking_id"
    t.index ["user_id"], name: "index_wallet_transactions_on_user_id"
  end

  add_foreign_key "active_storage_attachments", "active_storage_blobs", column: "blob_id"
  add_foreign_key "active_storage_variant_records", "active_storage_blobs", column: "blob_id"
  add_foreign_key "bookings", "categories"
  add_foreign_key "bookings", "users", column: "customer_id"
  add_foreign_key "bookings", "users", column: "mistri_id"
  add_foreign_key "messages", "bookings"
  add_foreign_key "messages", "users", column: "sender_id"
  add_foreign_key "quotes", "bookings"
  add_foreign_key "quotes", "users", column: "mistri_id"
  add_foreign_key "reviews", "bookings"
  add_foreign_key "reviews", "users", column: "customer_id"
  add_foreign_key "reviews", "users", column: "mistri_id"
  add_foreign_key "sessions", "users"
  add_foreign_key "users", "categories"
  add_foreign_key "wallet_transactions", "bookings"
  add_foreign_key "wallet_transactions", "users"
end
