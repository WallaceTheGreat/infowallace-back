class CreateEvents < ActiveRecord::Migration[8.0]
  def change
    create_table :events do |t|
      t.references :event_city, null: false, foreign_key: { to_table: :cities }
      t.references :created_by, null: false, foreign_key: { to_table: :users }
      t.text :title
      t.text :description
      t.text :location
      t.float :lat_coord
      t.float :long_coord


      t.timestamps
    end
  end
end
