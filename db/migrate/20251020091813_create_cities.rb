class CreateCities < ActiveRecord::Migration[8.0]
  def change
    create_table :cities do |t|
      t.text :city_name
      t.integer :postcode
      t.float :lat_coord
      t.float :long_coord

      t.timestamps
    end
  end
end
