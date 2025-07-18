class Post < ApplicationRecord
  has_closure_tree

  belongs_to :author, class_name: "User"

  has_many :likes

  # validations
  validates :body, presence: true

  scope :followers_posts, ->(user) {
    where(author_id: User.joins(:followers).where("follows.follower_id = ?", user)).or(self.where(author_id: user)).where(parent_id: nil)
  }
end
