class AddIndex < ActiveRecord::Migration[7.1]
  def change
    add_index :users, :email, unique: true
    add_index :users, :auth_token
    add_index :tasks, :user_id
  end
end
