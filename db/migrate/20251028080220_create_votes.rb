class CreateVotes < ActiveRecord::Migration[8.0]
  def change
    create_table :votes do |t|
      t.integer :event_id
      t.integer :upvotes, default: 0
      t.integer :downvotes, default: 0
      t.timestamps
    end
  end
end
