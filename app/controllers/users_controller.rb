class UsersController < ApplicationController
  before_action :set_user, only: %i[ show ]
  def index
    @users = User.all
    @followed_map = Follow.where(follower: current_user).index_by(&:followed_id)
    @requested_map = FollowRequest.where(requester: current_user).index_by(&:requestee_id)
  end

  def show
    if current_user.eql? @target_user
      # select all follow requests for current user
      @follow_requests = FollowRequest.includes([ :requester ]).where(requestee_id: current_user)
    end
    @posts = @target_user.posts
              .includes([ :author ])
              .left_joins(:likes)
              .distinct
              .select("posts.*", "likes.id AS like_id")
              .where(parent_id: nil)
              .order(created_at: :desc)
  end

  private

  def set_user
    @target_user = User.find(params[:id])
  end
end
