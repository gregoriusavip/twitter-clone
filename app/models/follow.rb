class Follow < ApplicationRecord
  belongs_to :follower, class_name: "User"
  belongs_to :followed, class_name: "User"

  scope :followed_list, ->(follower) { where(follower_id: follower).pluck(:followed_id) }
end
