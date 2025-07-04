class CreatePosts < ActiveRecord::Migration[8.0]
  def change
    create_table :posts do |t|
      t.timestamps
      t.belongs_to :author
      t.string :body, limit: 512
      t.integer :like
      t.belongs_to :original_post, foreign_key: { to_table: :posts }
    end
  end
end
