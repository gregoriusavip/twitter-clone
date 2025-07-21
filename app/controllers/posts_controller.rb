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

  def index
    @new_post = Post.new
    @posts = Post.includes(:author).followers_posts(current_user)
    @users_likes = {}
    yield_post_id(Like.liked_by_user(current_user, @posts)) { |post_id, like| @users_likes[post_id] = like }
    @like = Like.new
  end

  def show
    @posts = @post.self_and_ancestors.reverse_order.includes(:author)
    @users_likes = {}
    yield_post_id(Like.liked_by_user(current_user, @posts)) { |post_id, like| @users_likes[post_id] = like }
    @like = Like.new
  end

  private

  def set_post
    @post = Post.find(params[:id])
  end

  def post_params
    params.expect(post: [ :body, :parent_id ])
  end

  def yield_post_id(likes)
    likes.each do |like|
      yield like.post_id, like
    end
  end
end
