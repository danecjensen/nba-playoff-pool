class User < ApplicationRecord
  devise :database_authenticatable, :registerable, :rememberable, :validatable, :recoverable

  validates :username, presence: true, uniqueness: true

  has_many :picks, dependent: :restrict_with_exception

  def title
    username.presence || email
  end

  def total_points
    picks.includes(:match).sum(&:points)
  end
end
