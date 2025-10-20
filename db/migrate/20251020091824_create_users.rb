class CreateUsers < ActiveRecord::Migration[8.0]
  def change
    create_table :users do |t|
      t.references :city, null: false, foreign_key: true
      t.text :first_name
      t.text :last_name
      t.text :nickname
      t.text :email
      t.text :passwd_digest

      t.timestamps
    end
    add_index :users, :nickname, unique: true
    add_index :users, :email, unique: true
  end
end
