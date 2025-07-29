class UsersController < ApplicationController
  before_action :set_user, only: %i[ show ]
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
end
