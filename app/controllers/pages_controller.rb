class PagesController < ApplicationController
  def index
    @new_post = Post.new
    @posts = Post.includes(:author).followers_posts(current_user)
    @users_likes = {}
    yield_post_id(Like.liked_by_user(current_user, @posts)) { |post_id, like| @users_likes[post_id] = like }
    @like = Like.new
  end

  private

  def yield_post_id(likes)
    likes.each do |like|
      yield like.post_id, like
    end
  end
end
