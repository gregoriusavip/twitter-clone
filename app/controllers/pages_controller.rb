class PagesController < ApplicationController
  def index
    @new_post = Post.new
    @posts = Post.includes(:author).followers_posts(current_user).references(:author)
    @users_likes = Like.includes(:post, :user).where(post_id: @posts.pluck(:id), user_id: current_user).references(:user, :post)
    @like = Like.new
  end
end
