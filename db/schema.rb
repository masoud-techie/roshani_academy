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

ActiveRecord::Schema[8.1].define(version: 2026_01_22_211659) do
  create_table "coaches", force: :cascade do |t|
    t.integer "cohort_id", null: false
    t.datetime "created_at", null: false
    t.string "first_name"
    t.string "last_name"
    t.string "login_id"
    t.datetime "updated_at", null: false
    t.index ["cohort_id"], name: "index_coaches_on_cohort_id"
  end

  create_table "cohorts", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "duration"
    t.date "end_date"
    t.string "name"
    t.integer "program_id", null: false
    t.date "start_date"
    t.datetime "updated_at", null: false
    t.index ["program_id"], name: "index_cohorts_on_program_id"
  end

  create_table "programs", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.text "description"
    t.string "name"
    t.datetime "updated_at", null: false
  end

  create_table "students", force: :cascade do |t|
    t.integer "cohort_id", null: false
    t.datetime "created_at", null: false
    t.string "first_name"
    t.string "last_name"
    t.string "login_id"
    t.datetime "updated_at", null: false
    t.index ["cohort_id"], name: "index_students_on_cohort_id"
  end

  add_foreign_key "coaches", "cohorts"
  add_foreign_key "cohorts", "programs"
  add_foreign_key "students", "cohorts"
end
