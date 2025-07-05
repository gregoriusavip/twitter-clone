class ChangeLikeColumnDefault < ActiveRecord::Migration[8.0]
  def up
    change_column_default :posts, :like, 0
  end

  def down
  end
end
