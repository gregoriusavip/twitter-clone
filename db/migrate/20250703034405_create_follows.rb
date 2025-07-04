class CreateFollows < ActiveRecord::Migration[8.0]
  def change
    create_table :follows do |t|
      t.timestamps
      t.belongs_to :follower
      t.belongs_to :followed
    end
  end
end
