class ChangeCommentsTable < ActiveRecord::Migration[8.1]
  def change
    remove_column :comments, :commentable_id
    remove_column :comments, :commentable_type
    remove_column :comments, :title
    remove_column :comments, :subject
    remove_column :comments, :parent_id
    remove_column :comments, :lft
    remove_column :comments, :rgt
    add_column :comments, :interest_id, :integer
    add_index :comments, :interest_id
  end
end

