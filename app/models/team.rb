class Team < ApplicationRecord
  GROUP_LETTERS = ("A".."L").to_a.freeze

  has_many :home_matches, class_name: "Match", foreign_key: :home_team_id, dependent: :restrict_with_exception
  has_many :away_matches, class_name: "Match", foreign_key: :away_team_id, dependent: :restrict_with_exception
  has_many :won_matches, class_name: "Match", foreign_key: :winner_team_id, dependent: :restrict_with_exception

  validates :code, presence: true, uniqueness: true, length: {is: 3}, format: {with: /\A[A-Z]{3}\z/}
  validates :name, presence: true, uniqueness: true
  validates :group_letter, presence: true, inclusion: {in: GROUP_LETTERS}
  validates :group_position, presence: true, inclusion: {in: 1..4}
  validates :group_position, uniqueness: {scope: :group_letter}

  scope :in_group, ->(letter) { where(group_letter: letter).order(:group_position) }

  def display_name
    [flag_emoji, name].compact.join(" ")
  end

  def matches
    Match.where("home_team_id = :id OR away_team_id = :id", id: id)
  end
end
