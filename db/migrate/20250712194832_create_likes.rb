class CreateLikes < ActiveRecord::Migration[8.0]
  def change
    create_table :likes do |t|
      t.timestamps
      t.belongs_to :user
      t.belongs_to :post
    end

    remove_column :posts, :like
  end
end
