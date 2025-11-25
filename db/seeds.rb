# db/seeds.rb

# --- Cities ---
cities = [
  { city_name: "Vannes", postcode: 56000, lat_coord: 47.6586, long_coord: 2.7599 },
  { city_name: "Lorient", postcode: 56100, lat_coord: 47.7483, long_coord: 3.3702 },
  { city_name: "Paris", postcode: 75000, lat_coord: 48.8575, long_coord: 2.3514 }
]

cities.each do |city|
  City.find_or_create_by!(city_name: city[:city_name]) do |c|
    c.postcode = city[:postcode]
    c.lat_coord = city[:lat_coord]
    c.long_coord = city[:long_coord]
  end
end

# --- Users ---
users = [
  { city_name: "Vannes", first_name: "Wallace", last_name: "TheGreat", nickname: "WallaceTheGreat", email: "will.ragueneau.dev@gmail.com", pfp_path: "haddock-pfp.png" },
  { city_name: "Lorient", first_name: "Gromit", last_name: "TheDog", nickname: "GromitTheDog", email: "gromit.dev@proton.me" }
]

users.each do |user|
  city = City.find_by!(city_name: user[:city_name])
  User.find_or_create_by!(email: user[:email]) do |u|
    u.city = city
    u.first_name = user[:first_name]
    u.last_name = user[:last_name]
    u.nickname = user[:nickname]
  end
end

# --- Event Types ---
event_types = [
  { type_label: "Spectacle" },
  { type_label: "Concert" },
  { type_label: "Rassemblement" },
  { type_label: "Festival" }
]

event_types.each do |et|
  EventType.find_or_create_by!(type_label: et[:type_label])
end

# --- Events ---
events = [
  {
    creator_email: "will.ragueneau.dev@gmail.com",
    city_name: "Vannes",
    title: "Anniversaire de Biggie",
    description: "Venez célébrer l'anniversaire de ce gros sac de Biggie avec nous !",
    location: "56000 Vannes, place de la libération",
    event_date: Time.at(1761301285)
  },
  {
    creator_email: "will.ragueneau.dev@gmail.com",
    city_name: "Paris",
    title: "Braquage du Louvre",
    description: "En 4 minutes c'est fait",
    location: "75100 Paris",
    event_date: Time.at(1760858485)
  },
  {
    creator_email: "gromit.dev@proton.me",
    city_name: "Lorient",
    title: "Nouvel An",
    description: "Quoi c'est pas encore la fin du monde ??",
    location: "56100 Lorient",
    event_date: Time.at(1767222000)
  }
]

events.each do |event|
  creator = User.find_by!(email: event[:creator_email])
  city = City.find_by!(city_name: event[:city_name])
  Event.find_or_create_by!(title: event[:title]) do |e|
    e.created_by = creator
    e.event_city = city
    e.description = event[:description]
    e.location = event[:location]
    e.event_date = event[:event_date]
  end
end

# --- Event Types Links ---
events_types_link = [
  { event_title: "Anniversaire de Biggie", event_type_label: "Rassemblement" },
  { event_title: "Braquage du Louvre", event_type_label: "Rassemblement" },
  { event_title: "Nouvel An", event_type_label: "Rassemblement" },
  { event_title: "Nouvel An", event_type_label: "Festival" }
]

events_types_link.each do |link|
  event = Event.find_by!(title: link[:event_title])
  etype = EventType.find_by!(type_label: link[:event_type_label])
  EventEvType.find_or_create_by!(event: event, event_type: etype)
end

event_pictures = [
  { event_id: 1, img_path: "cat.jpg" },
  { event_id: 2, img_path: "twins.jpg" },
  { event_id: 3, img_path: "2026.jpg" }
]

event_pictures.each do |attr|
  ePic = EventPicture.find_or_create_by!(event_id: attr[:event_id], img_path: attr[:img_path])
end

