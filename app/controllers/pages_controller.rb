class PagesController < ApplicationController
  def index
    @new_post = Post.new
    @posts = Post.includes(:author).followers_posts(current_user)
  end
end
