class UserInterest < ApplicationRecord
  belongs_to :user
  belongs_to :interest

  validates :user_id, uniqueness: { scope: :interest_id }

  after_destroy :destroy_interest_if_empty

  private

  def destroy_interest_if_empty
    interest.destroy if interest.users.empty?
  end
end
