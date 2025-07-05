class PagesController < ApplicationController
  def index
    @new_post = Post.new
  end
end
