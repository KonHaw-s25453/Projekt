class Comment < ActiveRecord::Base
  belongs_to :interest
  belongs_to :user

  validates :body, presence: true

  # For moderation
  enum :moderation_status, { pending: 'pending', approved: 'approved', rejected: 'rejected' }, default: 'approved'

  def flag!
    update(flagged: true)
  end

  def approve!(moderator)
    update(moderation_status: 'approved', moderated_by: moderator.id)
  end

  def reject!(moderator)
    update(moderation_status: 'rejected', moderated_by: moderator.id)
  end
end
