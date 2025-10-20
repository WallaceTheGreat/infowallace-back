class CreateEventPictures < ActiveRecord::Migration[8.0]
  def change
    create_table :event_pictures do |t|
      t.references :event, null: false, foreign_key: true
      t.text :img_path

      t.timestamps
    end
  end
end
