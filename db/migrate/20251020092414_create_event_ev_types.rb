class CreateEventEvTypes < ActiveRecord::Migration[8.0]
  def change
    create_table :event_ev_types do |t|
      t.references :event, null: false, foreign_key: true
      t.references :event_type, null: false, foreign_key: true

      t.index [:event_id, :event_type_id], unique: true

      t.timestamps
    end
  end
end
