class PostsController < ApplicationController
  def create
    @post = Post.new(post_params)
    @post.author = current_user
    if @post.save
      redirect_to :root
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def post_params
    params.expect(post: [ :body, :original_post_id ])
  end
end
