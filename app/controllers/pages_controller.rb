class PagesController < ApplicationController
  def index
    @new_post = Post.new
    @posts = Post.includes(:author, :likes).followers_posts(current_user)
    @like = Like.new
  end
end
