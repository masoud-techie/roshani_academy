class CreateCohorts < ActiveRecord::Migration[8.1]
  def change
    create_table :cohorts do |t|
      t.string :name
      t.integer :duration
      t.date :start_date
      t.date :end_date
      t.references :program, null: false, foreign_key: true

      t.timestamps
    end
  end
end
