class Post < ApplicationRecord
  belongs_to :author, class_name: "User"

  # A post can have many sub posts
  has_many :comments, class_name: "Post", foreign_key: "original_post_id"

  # A sub post belongs to a post
  belongs_to :original_post, class_name: "Post", optional: true

  # validations
  validates :body, presence: true

  scope :followers_posts, ->(user) { where(author_id: Follow.followed_list(user), original_post_id: nil) }
end
