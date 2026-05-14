class Match < ApplicationRecord
  self.table_name = "matches"

  STAGES = {group: 0, r32: 1, r16: 2, qf: 3, sf: 4, final: 5}.freeze
  enum stage: STAGES

  STAGE_POINTS = {
    "group" => 1,
    "r32" => 2,
    "r16" => 3,
    "qf" => 4,
    "sf" => 5,
    "final" => 6
  }.freeze

  STAGE_NAMES = {
    "group" => "Group Stage",
    "r32" => "Round of 32",
    "r16" => "Round of 16",
    "qf" => "Quarterfinals",
    "sf" => "Semifinals",
    "final" => "Final"
  }.freeze

  RESULTS = {home_win: 0, draw: 1, away_win: 2}.freeze

  belongs_to :home_team, class_name: "Team", optional: true
  belongs_to :away_team, class_name: "Team", optional: true
  belongs_to :winner_team, class_name: "Team", optional: true
  has_many :picks, dependent: :restrict_with_exception

  validates :stage, presence: true
  validates :slot, presence: true, uniqueness: {scope: :stage}
  validates :group_letter, inclusion: {in: Team::GROUP_LETTERS}, if: :group?
  validates :group_letter, absence: true, unless: :group?
  validate :scores_consistent
  validate :winner_team_is_a_participant

  scope :ordered, -> { order(:stage, :slot) }
  scope :for_stage, ->(stage_name) { where(stage: STAGES[stage_name.to_sym]) }
  scope :group_stage, -> { where(stage: STAGES[:group]) }
  scope :knockout, -> { where.not(stage: STAGES[:group]) }

  def points_for_correct_pick
    STAGE_POINTS[stage]
  end

  def stage_display_name
    STAGE_NAMES[stage]
  end

  def teams_assigned?
    home_team_id.present? && away_team_id.present?
  end

  def has_score?
    home_score.present? && away_score.present?
  end

  def actual_result
    return nil unless has_score?
    return :home_win if home_score > away_score
    return :away_win if home_score < away_score
    :draw
  end

  def actual_result_code
    actual_result && RESULTS[actual_result]
  end

  def actual_winner_team_id
    return winner_team_id if winner_team_id.present?
    return nil unless has_score?
    case actual_result
    when :home_win then home_team_id
    when :away_win then away_team_id
    end
  end

  def stage_locks_at
    self.class.where(stage: stage).minimum(:kickoff_at)
  end

  def stage_locked?
    locks_at = stage_locks_at
    locks_at.present? && locks_at <= Time.current
  end

  def accepting_picks?
    !stage_locked?
  end

  def kickoff_pretty
    kickoff_at&.in_time_zone("America/New_York")&.strftime("%a %-d %b, %l:%M %p %Z") || "TBD"
  end

  def label
    if group?
      "Group #{group_letter}: #{label_for(home_team, home_source)} v #{label_for(away_team, away_source)}"
    else
      "#{stage_display_name} ##{slot}: #{label_for(home_team, home_source)} v #{label_for(away_team, away_source)}"
    end
  end

  def participating_team_ids
    [home_team_id, away_team_id].compact
  end

  private

  def label_for(team, source)
    team&.display_name.presence || source.presence || "TBD"
  end

  def scores_consistent
    if (home_score.present? && away_score.blank?) || (away_score.present? && home_score.blank?)
      errors.add(:base, "both scores must be set together")
    end
    if has_score? && (home_score.negative? || away_score.negative?)
      errors.add(:base, "scores must be non-negative")
    end
    if group? && winner_team_id.present?
      errors.add(:winner_team_id, "is set automatically for group matches")
    end
  end

  def winner_team_is_a_participant
    return if winner_team_id.blank?
    return if participating_team_ids.include?(winner_team_id)
    errors.add(:winner_team_id, "must be one of the participating teams")
  end
end
