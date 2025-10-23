class ChangeEventDateToDatetimeInEvents < ActiveRecord::Migration[8.0]
  def change
      change_column :events, :event_date, :datetime, using: 'event_date::timestamp'
  end
end
