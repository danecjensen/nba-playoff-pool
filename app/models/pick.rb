class Pick < ApplicationRecord
  RESULTS = Match::RESULTS
  enum predicted_result: RESULTS

  belongs_to :user
  belongs_to :match
  belongs_to :predicted_team, class_name: "Team", optional: true

  validates :user_id, uniqueness: {scope: :match_id}
  validate :prediction_matches_stage
  validate :predicted_team_is_a_participant

  def group_pick?
    match.group?
  end

  def correct?
    if group_pick?
      match.has_score? && match.actual_result.to_s == predicted_result.to_s
    else
      match.actual_winner_team_id.present? && predicted_team_id == match.actual_winner_team_id
    end
  end

  def points
    return 0 unless match.finished?
    return 0 unless correct?
    match.points_for_correct_pick
  end

  def display
    if group_pick?
      case predicted_result
      when "home_win" then match.home_team&.name || "Home"
      when "away_win" then match.away_team&.name || "Away"
      when "draw" then "Draw"
      end
    else
      predicted_team&.display_name || "—"
    end
  end

  private

  def prediction_matches_stage
    if group_pick?
      errors.add(:predicted_result, "is required for group matches") if predicted_result.blank?
      errors.add(:predicted_team_id, "must be blank for group matches") if predicted_team_id.present?
    else
      errors.add(:predicted_team_id, "is required for knockout matches") if predicted_team_id.blank?
      errors.add(:predicted_result, "must be blank for knockout matches") if predicted_result.present?
    end
  end

  def predicted_team_is_a_participant
    return if predicted_team_id.blank?
    return if group_pick?
    return unless match.teams_assigned?
    return if match.participating_team_ids.include?(predicted_team_id)
    errors.add(:predicted_team_id, "must be one of the teams in this knockout match")
  end
end
