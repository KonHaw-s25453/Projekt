class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable
  has_many :user_interests, dependent: :destroy
  has_many :interests, through: :user_interests
  has_many :comments, dependent: :destroy
  validates :email, presence: true, uniqueness: true
  validates :name, presence: true

  enum :role, { user: 'user', moderator: 'moderator', admin: 'admin' }, default: 'user'

  def moderator?
    role.in?(['moderator', 'admin'])
  end

  def admin?
    role == 'admin'
  end
end