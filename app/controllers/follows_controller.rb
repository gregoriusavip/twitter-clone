class FollowsController < ApplicationController
  def create
    @follow = Follow.new(follow_params)
    @follow.followed = current_user
    if @follow.save
      redirect_back(fallback_location: root_path)
    else
      render :new, status: :unprocessable_entity  # new has no render, works as a debugger
    end
  end

  def destroy
    @follow = Follow.find(params[:id])
    @follow.destroy
    redirect_back(fallback_location: root_path)
  end

  private

  def follow_params
    params.expect(follow: [ :follower_id, :followed_id ])
  end
end
