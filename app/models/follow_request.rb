class FollowRequest < ApplicationRecord
  validates :requester, comparison: { other_than: :requestee }
  belongs_to :requester, class_name: "User"
  belongs_to :requestee, class_name: "User"
end
