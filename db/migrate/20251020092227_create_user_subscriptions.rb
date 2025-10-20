class CreateUserSubscriptions < ActiveRecord::Migration[8.0]
  def change
    create_table :user_subscriptions do |t|
      t.references :follower, null: false, foreign_key: { to_table: :users }
      t.references :followed, null: false, foreign_key: { to_table: :users }
      t.timestamp :created_at, default: -> { 'CURRENT_TIMESTAMP' }

      t.index [:follower_id, :followed_id], unique: true
    end
  end
end
