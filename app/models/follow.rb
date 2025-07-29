class Follow < ApplicationRecord
  after_create :delete_request

  belongs_to :follower, class_name: "User"
  belongs_to :followed, class_name: "User"

  private

  def delete_request
    FollowRequest.find_by(requester: self.follower, requestee: self.followed).destroy
  end
end
