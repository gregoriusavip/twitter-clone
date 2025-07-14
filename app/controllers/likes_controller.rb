class LikesController < ApplicationController
  before_action :set_like, only: %i[ destroy ]
  def create
    @new_like = Like.new(like_params)
    if @new_like.save
      redirect_to :root
    else
      render :new, status: :unprocessable_entity  # new has no render, works as a debugger
    end
  end

  def destroy
    @like.destroy
    redirect_to :root
  end

  private

  def set_like
    @like = Like.find(params[:id])
  end

  def like_params
    params.expect(like: [ :post_id, :user_id ])
  end
end
