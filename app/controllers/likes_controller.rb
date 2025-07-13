class LikesController < ApplicationController
  def create
    @new_like = Like.new(like_params)
    if @new_like.save
      redirect_to :root
    else
      render :new, status: :unprocessable_entity  # new has no render, works as a debugger
    end
  end

  private

  def like_params
    params.expect(like: [ :post_id, :user_id ])
  end
end
