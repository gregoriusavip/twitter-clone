class Like < ApplicationRecord
  belongs_to :post, counter_cache: true
  belongs_to :user

  scope :liked_by_user, ->(user, posts) {
    # returns all likes of a user from a list of posts
    where(post_id: posts, user_id: user)
  }
end
