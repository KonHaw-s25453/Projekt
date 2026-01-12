class CreateComments < ActiveRecord::Migration[8.1]
  def change
    create_table :comments do |t|
      t.integer :commentable_id
      t.string :commentable_type
      t.string :title
      t.text :body
      t.string :subject
      t.integer :user_id
      t.integer :parent_id
      t.integer :lft
      t.integer :rgt
      t.boolean :flagged, default: false
      t.string :moderation_status, default: 'pending'
      t.integer :moderated_by
      t.timestamps
    end
    add_index :comments, [:commentable_id, :commentable_type]
    add_index :comments, :user_id
    add_index :comments, :parent_id
    add_index :comments, [:lft, :rgt]
  end
end

