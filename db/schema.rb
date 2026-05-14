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

ActiveRecord::Schema.define(version: 2026_05_14_000004) do

  enable_extension "plpgsql"

  create_table "matches", force: :cascade do |t|
    t.integer "stage", null: false
    t.integer "slot", null: false
    t.string "group_letter"
    t.bigint "home_team_id"
    t.bigint "away_team_id"
    t.string "home_source"
    t.string "away_source"
    t.datetime "kickoff_at"
    t.integer "home_score"
    t.integer "away_score"
    t.bigint "winner_team_id"
    t.boolean "finished", default: false, null: false
    t.datetime "created_at", precision: 6, null: false
    t.datetime "updated_at", precision: 6, null: false
    t.index ["away_team_id"], name: "index_matches_on_away_team_id"
    t.index ["home_team_id"], name: "index_matches_on_home_team_id"
    t.index ["kickoff_at"], name: "index_matches_on_kickoff_at"
    t.index ["stage", "slot"], name: "index_matches_on_stage_and_slot", unique: true
    t.index ["winner_team_id"], name: "index_matches_on_winner_team_id"
  end

  create_table "picks", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.bigint "match_id", null: false
    t.integer "predicted_result"
    t.bigint "predicted_team_id"
    t.datetime "created_at", precision: 6, null: false
    t.datetime "updated_at", precision: 6, null: false
    t.index ["match_id"], name: "index_picks_on_match_id"
    t.index ["predicted_team_id"], name: "index_picks_on_predicted_team_id"
    t.index ["user_id", "match_id"], name: "index_picks_on_user_id_and_match_id", unique: true
    t.index ["user_id"], name: "index_picks_on_user_id"
  end

  create_table "teams", force: :cascade do |t|
    t.string "code", null: false
    t.string "name", null: false
    t.string "group_letter", null: false
    t.integer "group_position", null: false
    t.string "flag_emoji"
    t.string "confederation"
    t.datetime "created_at", precision: 6, null: false
    t.datetime "updated_at", precision: 6, null: false
    t.index ["code"], name: "index_teams_on_code", unique: true
    t.index ["group_letter", "group_position"], name: "index_teams_on_group_letter_and_group_position", unique: true
    t.index ["name"], name: "index_teams_on_name", unique: true
  end

  create_table "users", force: :cascade do |t|
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at"
    t.datetime "remember_created_at"
    t.string "username", null: false
    t.datetime "created_at", precision: 6, null: false
    t.datetime "updated_at", precision: 6, null: false
    t.boolean "admin", default: false, null: false
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
    t.index ["username"], name: "index_users_on_username", unique: true
  end

  add_foreign_key "matches", "teams", column: "away_team_id"
  add_foreign_key "matches", "teams", column: "home_team_id"
  add_foreign_key "matches", "teams", column: "winner_team_id"
  add_foreign_key "picks", "matches"
  add_foreign_key "picks", "teams", column: "predicted_team_id"
  add_foreign_key "picks", "users"
end
