class Admin::MatchesController < ApplicationController
  before_action :authenticate_user!
  before_action :require_admin!

  def index
    @matches_by_stage = Match.includes(:home_team, :away_team, :winner_team).ordered.group_by(&:stage)
  end

  def update
    match = Match.find(params[:id])

    attrs = params.require(:match).permit(:home_team_id, :away_team_id, :kickoff_at, :home_score, :away_score, :winner_team_id, :finished)

    [:home_team_id, :away_team_id, :winner_team_id].each do |k|
      attrs[k] = nil if attrs[k].blank?
    end
    [:home_score, :away_score].each do |k|
      attrs[k] = (attrs[k].present? ? attrs[k].to_i : nil)
    end

    if match.update(attrs)
      redirect_to admin_matches_path(anchor: "match-#{match.id}"), notice: "Match updated."
    else
      redirect_to admin_matches_path(anchor: "match-#{match.id}"), alert: match.errors.full_messages.to_sentence
    end
  end
end
