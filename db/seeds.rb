# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

# Create users
User.create(email: "example@gmail.com", password: "12345678", name: "example")
User.create(email: "foo@gmail.com", password: "87654321", name: "foo")
User.create(email: "dontuserealemail@gmail.com", password: "asdfghjkl", name: "notreal")

# Following other users
User.first.followers << User.second
User.third.followers << User.first
User.second.followers << User.first

# Create posts
User.first.posts.create(body: "foobar")
User.second.posts.create(body: "helloworld")

# Create comments
p1 = Post.first
sub_p1 = p1.children.build(body: "barfoo")
sub_p1.author = User.first
sub_p1.save

p2 = Post.second
sub_p2 = p2.children.build(body: "asdfgh")
sub_p2.author = User.first
sub_p2.save

# Create a comment and supply parent id to build the hierarchy
p3 = Post.new(body: "real words has never been said before")
p3.parent = p1.children.first
p3.author = User.second
p3.save
