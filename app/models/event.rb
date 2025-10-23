class Event < ApplicationRecord
   belongs_to :created_by, class_name: "User"
   belongs_to :event_city, class_name: "City"
end
