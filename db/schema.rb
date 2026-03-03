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

ActiveRecord::Schema[8.1].define(version: 2026_03_02_195147) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "contexts", force: :cascade do |t|
    t.bigint "conversation_id", null: false
    t.datetime "created_at", null: false
    t.text "file_content", null: false
    t.string "file_name", null: false
    t.datetime "updated_at", null: false
    t.index ["conversation_id"], name: "index_contexts_on_conversation_id"
  end

  create_table "conversations", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "system_prompt_id", null: false
    t.string "title"
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.index ["system_prompt_id"], name: "index_conversations_on_system_prompt_id"
    t.index ["user_id"], name: "index_conversations_on_user_id"
  end

  create_table "feedbacks", force: :cascade do |t|
    t.text "comment"
    t.datetime "created_at", null: false
    t.bigint "message_id", null: false
    t.integer "rating", null: false
    t.datetime "updated_at", null: false
    t.index ["message_id"], name: "index_feedbacks_on_message_id", unique: true
  end

  create_table "messages", force: :cascade do |t|
    t.jsonb "content", null: false
    t.bigint "conversation_id", null: false
    t.datetime "created_at", null: false
    t.string "role", null: false
    t.datetime "updated_at", null: false
    t.index ["conversation_id"], name: "index_messages_on_conversation_id"
  end

  create_table "sessions", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "ip_address"
    t.datetime "updated_at", null: false
    t.string "user_agent"
    t.bigint "user_id", null: false
    t.index ["user_id"], name: "index_sessions_on_user_id"
  end

  create_table "snippets", force: :cascade do |t|
    t.text "code", null: false
    t.datetime "created_at", null: false
    t.string "language", null: false
    t.bigint "message_id", null: false
    t.datetime "updated_at", null: false
    t.index ["message_id"], name: "index_snippets_on_message_id"
  end

  create_table "system_prompts", force: :cascade do |t|
    t.text "content", null: false
    t.datetime "created_at", null: false
    t.text "description"
    t.string "name", null: false
    t.string "slug", null: false
    t.datetime "updated_at", null: false
    t.index ["slug"], name: "index_system_prompts_on_slug", unique: true
  end

  create_table "users", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "email_address", null: false
    t.string "first_name"
    t.string "last_name"
    t.string "password_digest", null: false
    t.datetime "updated_at", null: false
    t.index ["email_address"], name: "index_users_on_email_address", unique: true
  end

  add_foreign_key "contexts", "conversations"
  add_foreign_key "conversations", "system_prompts"
  add_foreign_key "conversations", "users"
  add_foreign_key "feedbacks", "messages"
  add_foreign_key "messages", "conversations"
  add_foreign_key "sessions", "users"
  add_foreign_key "snippets", "messages"
end
