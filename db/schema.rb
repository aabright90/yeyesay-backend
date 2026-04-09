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

ActiveRecord::Schema[8.1].define(version: 2026_04_09_160000) do
  create_table "garments", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "garment_type"
    t.string "image_url"
    t.boolean "is_global_inventory", default: false, null: false
    t.json "measurements", default: {}
    t.datetime "updated_at", null: false
    t.integer "user_id"
    t.index ["user_id"], name: "index_garments_on_user_id"
  end

  create_table "users", force: :cascade do |t|
    t.text "avatar_mesh_url"
    t.text "bio"
    t.json "body_profile", default: {}, null: false
    t.datetime "created_at", null: false
    t.string "display_name"
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.text "face_photo_url"
    t.string "jti", default: "", null: false
    t.boolean "onboarding_complete", default: false, null: false
    t.string "phone"
    t.text "pose_notes"
    t.string "pose_vibe"
    t.datetime "remember_created_at"
    t.datetime "reset_password_sent_at"
    t.string "reset_password_token"
    t.datetime "updated_at", null: false
    t.index ["avatar_mesh_url"], name: "index_users_on_avatar_mesh_url"
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["jti"], name: "index_users_on_jti"
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
  end

  add_foreign_key "garments", "users"
end
