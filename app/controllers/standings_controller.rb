class StandingsController < ApplicationController
  def index
    matches = Match.includes(:home_team, :away_team, :winner_team).ordered.to_a
    picks = Pick.includes(:user, :predicted_team, match: [:home_team, :away_team, :winner_team]).to_a

    points_by_user_stage = Hash.new { |h, k| h[k] = Hash.new(0) }
    points_by_user_total = Hash.new(0)

    picks.each do |pick|
      pts = pick.points
      next if pts.zero?
      points_by_user_stage[pick.user_id][pick.match.stage] += pts
      points_by_user_total[pick.user_id] += pts
    end

    users = User.where(id: picks.map(&:user_id).uniq).index_by(&:id)
    @rows = users.values
      .sort_by { |u| [-points_by_user_total[u.id], u.title] }
      .map do |user|
        {
          user: user,
          total: points_by_user_total[user.id],
          by_stage: points_by_user_stage[user.id]
        }
      end

    @stages = Match::STAGES.keys.map(&:to_s).select do |stage|
      matches.any? { |m| m.stage == stage && m.finished? }
    end
    @stage_names = Match::STAGE_NAMES
  end
end
