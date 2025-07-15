class Post < ApplicationRecord
  belongs_to :author, class_name: "User"

  # A post can have many sub posts and a sub post belongs to a post
  has_many :comments, class_name: "Post", foreign_key: "original_post_id"
  belongs_to :original_post, class_name: "Post", optional: true

  has_many :likes

  # validations
  validates :body, presence: true

  scope :followers_posts, ->(user) { where(author_id: User.joins(:followers).where("follows.follower_id = ?", user)).or(self.where(author_id: user)).where(original_post_id: nil) }
end
