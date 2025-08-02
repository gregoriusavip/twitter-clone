class PostsController < ApplicationController
  before_action :set_post, only: %i[ show update ]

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
    user_ids = [ current_user.id ] + User.fetch_following(current_user)
    @posts = Post.left_joins(:likes)
              .includes(:author)
              .distinct
              .order(created_at: :desc)
              .select("posts.*", "likes.id AS like_id")
              .where(author: user_ids, parent_id: nil)
  end

  def show
    @post_chains = @post.self_and_ancestors
                    .left_joins(:likes)
                    .select("posts.*", "likes.id AS like_id")
                    .reverse_order
                    .includes(:author)
    @comments = @post.children
                .left_joins(:likes)
                .select("posts.*", "likes.id AS like_id")
                .reverse_order
                .includes(:author)
  end

  private

  def set_post
    @post = Post.find(params[:id])
  end

  def post_params
    params.expect(post: [ :body, :parent_id ])
  end
end
