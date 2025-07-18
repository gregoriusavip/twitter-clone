class RemoveOriginalPostIdFromPost < ActiveRecord::Migration[8.0]
  def change
    remove_reference :posts, :original_post, null: false, foreign_key: { to_table: :posts }
  end
end
