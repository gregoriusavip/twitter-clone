class PostsController < ApplicationController
  before_action :set_post, only: %i[ show update ]

  def create
    @post = Post.new(post_params)
    @post.author = current_user
    if @post.save
      redirect_to :root
    else
      render :new, status: :unprocessable_entity  # new has no render yet
    end
  end

  def update
    if @post.update(post_params)
      redirect_to @post
    else
      render :edit, status: :unprocessable_entity # edit has no render yet
    end
  end

  def show
  end

  private

  def set_post
    @post = Post.find(params[:id])
  end

  def post_params
    params.expect(post: [ :body, :original_post_id ])
  end
end
