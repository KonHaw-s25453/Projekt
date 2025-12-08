class User < ApplicationRecord
  has_many :user_interests, dependent: :destroy
  has_many :interests, through: :user_interests
  # walidacje np. validates :email, presence: true, uniqueness: true
end