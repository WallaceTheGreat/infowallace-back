class User < ApplicationRecord
    belongs_to :city

    has_many :follows, class_name: 'UserSubscription', foreign_key: 'follower_id'
    has_many :followed_users, through: :follows, source: :followed

    has_many :followers_links, class_name: 'UserSubscription', foreign_key: 'followed_id'
    has_many :followers, through: :followers_links, source: :follower
end
