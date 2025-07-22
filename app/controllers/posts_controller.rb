class PostsController < ApplicationController
  before_action :set_post, only: %i[ show update ]
  before_action :set_form, only: %i[ show index  ]

  def create
    @post = current_user.posts.build(post_params)
    if @post.save
      redirect_back(fallback_location: root_path)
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
    @posts = Post.includes(:author).followers_posts(current_user).order(created_at: :desc)
    yield_post_id(Like.liked_by_user(current_user, @posts)) { |post_id, like| @users_likes[post_id] = like }
  end

  def show
    @post_chains = @post.self_and_ancestors.reverse_order.includes(:author)
    @comments = @post.children.includes(:author) # Get all comments
    yield_post_id(Like.liked_by_user(current_user, @post_chains)) { |post_id, like| @users_likes[post_id] = like }
    yield_post_id(Like.liked_by_user(current_user, @comments)) { |post_id, like| @users_likes[post_id] = like }
  end

  private

  def set_post
    @post = Post.find(params[:id])
  end

  def set_form
    @new_post = Post.new
    @users_likes = {}
    @like = Like.new
  end

  def post_params
    params.expect(post: [ :body, :parent_id ])
  end

  # Load likes to memory
  def yield_post_id(likes)
    likes.each do |like|
      yield like.post_id, like
    end
  end
end
