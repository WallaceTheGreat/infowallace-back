# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

cities = [
    {
        city_name: "Vannes",
        postcode: 56000,
        lat_coord: 47.6586,
        long_coord: 2.7599
    },
    {
        city_name: "Lorient",
        postcode: 56100,
        lat_coord: 47.7483,
        long_coord: 3.3702
    }
]

City.create!(cities)

users = [
    {
        city_id: 1,
        first_name: "Wallace",
        last_name: "TheGreat",
        nickname: "WallaceTheGreat",
        email: "will.ragueneau.dev@gmail.com"
    },
    {
        city_id: 2,
        first_name: "Gromit",
        last_name: "TheDog",
        nickname: "GromitTheDog",
        email: "gromit.dev@proton.me"
    }
]

User.create!(users)