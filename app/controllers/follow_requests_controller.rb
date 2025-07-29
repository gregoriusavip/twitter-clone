class FollowRequestsController < ApplicationController
  def create
    @follow_request = FollowRequest.new(follow_request_params)
    @follow_request.requester = current_user
    if @follow_request.save
      redirect_back(fallback_location: root_path)
    else
      render :new, status: :unprocessable_entity  # new has no render, works as a debugger
    end
  end

  def destroy
    @follow_request = FollowRequest.find(params[:id])
    @follow_request.destroy
    redirect_back(fallback_location: root_path)
  end

  private

  def follow_request_params
    params.expect(follow_request: [ :requestee_id ])
  end
end
