class Interest < ApplicationRecord
  has_many :user_interests, dependent: :destroy
  has_many :users, through: :user_interests
  has_many :comments, dependent: :destroy
  validates :name, presence: true, uniqueness: true
end
