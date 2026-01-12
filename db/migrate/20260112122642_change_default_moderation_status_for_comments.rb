class ChangeDefaultModerationStatusForComments < ActiveRecord::Migration[8.1]
  def change
    change_column_default :comments, :moderation_status, 'approved'
    Comment.where(moderation_status: 'pending').update_all(moderation_status: 'approved')
  end
end
