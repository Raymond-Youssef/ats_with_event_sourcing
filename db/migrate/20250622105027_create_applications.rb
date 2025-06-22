class CreateApplications < ActiveRecord::Migration[8.0]
  def change
    create_table :applications do |t|
      t.string :candidate_name, null: false
      t.belongs_to :job, null: false, foreign_key: true

      t.timestamps
    end
  end
end
