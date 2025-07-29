class ChangeColumnNamesForFollowRequest < ActiveRecord::Migration[8.0]
  def up
    rename_column(:follow_requests, :follower_request_id, :requester_id)
    rename_column(:follow_requests, :requested_follow_id, :requestee_id)
  end

  def down
    rename_column(:follow_requests, :requester_id, :follower_request_id)
    rename_column(:follow_requests, :requestee_id, :requested_follow_id)
  end
end
