class CreateFollowRequests < ActiveRecord::Migration[8.0]
  def change
    create_table :follow_requests do |t|
      t.timestamps
      t.belongs_to :follower_request
      t.belongs_to :requested_follow
    end
  end
end
