class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  has_many :followers, foreign_key: :follower_id, class_name: "Follow"
  has_many :followed, through: :followers
  has_many :followed, foreign_key: :followed_id, class_name: "Follow"
  has_many :followers, through: :followed

  has_many :requester, foreign_key: :requester_id, class_name: "FollowRequest"
  has_many :requestee, through: :requester
  has_many :requestee, foreign_key: :requestee_id, class_name: "FollowRequest"
  has_many :requester, through: :requestee

  has_many :posts, foreign_key: "author_id"
  has_many :likes

  scope :fetch_following, ->(user) { joins(:followers).where(follows: { follower_id: user }) }

  def following?(target_user)
    # Check if self is following the target user
    # Return: True or False

    target_user.followers.exists?(self.id)
  end

  def requested?(target_user)
    # Check if self has requested a follow to the target user
    # Return: True or False

    target_user.requester.exists?(self.id)
  end
end
