class UsersController < ApplicationController
  before_action :set_user, only: %i[ show ]
  before_action :post_variables, only: %i[ show ]
  def index
  end

  def show
    if current_user.eql? @user
      # select all follow requests for current user
      @follow_requests = FollowRequest.includes([ :requester ]).where(requestee_id: current_user)
    elsif @following = Follow.find_by(follower_id: current_user, followed_id: @user)
    else
    @requestee = FollowRequest.find_by(requester_id: current_user, requestee_id: @user)
    end
  end

  private

  def set_user
    @user = User.find(params[:id])
  end

  def post_variables
    # variables to display multiple posts
    @like = Like.new
    @users_likes = {}
    @posts = @user.posts.includes([ :author ]).where(parent_id: nil).order(created_at: :desc)
    yield_post_id(Like.liked_by_user(current_user, @posts)) { |post_id, like| @users_likes[post_id] = like }
  end

  def yield_post_id(likes)
    likes.each do |like|
      yield like.post_id, like
    end
  end
end
