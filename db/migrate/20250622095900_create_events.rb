class CreateEvents < ActiveRecord::Migration[8.0]
  def change
    create_table :events do |t|
      t.string :type, null: false
      t.references :eventable, polymorphic: true, null: false
      t.json :metadata, default: {}, null: false

      t.timestamps
    end

    add_index :events, :created_at, name: 'index_events_on_created_at'
  end
end
