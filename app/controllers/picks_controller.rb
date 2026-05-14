class PicksController < ApplicationController
  before_action :authenticate_user!

  STAGES = Match::STAGES.keys.map(&:to_s).freeze

  def index
    @picks_by_match_id = current_user.picks.includes(match: [:home_team, :away_team, :winner_team, :predicted_team])
      .index_by(&:match_id)
    @matches_by_stage = Match.includes(:home_team, :away_team, :winner_team).ordered.group_by(&:stage)
    @stage_locks = stage_locks
    @total_points = current_user.picks.includes(:match).sum(&:points)
  end

  def new
    @stage = (params[:stage].presence_in(STAGES) || "group")
    @matches = matches_for_stage(@stage)
    if @matches.empty?
      redirect_to picks_path, alert: "No matches available yet for #{Match::STAGE_NAMES[@stage]}."
      return
    end

    @locked = stage_locked?(@stage)
    @picks_by_match_id = current_user.picks
      .where(match_id: @matches.map(&:id))
      .index_by(&:match_id)
  end

  def create
    stage = (params[:stage].presence_in(STAGES) || "group")
    if stage_locked?(stage)
      redirect_to picks_path, alert: "#{Match::STAGE_NAMES[stage]} picks are locked."
      return
    end

    matches = matches_for_stage(stage).index_by(&:id)
    submitted = params.require(:picks).permit!.to_h

    Pick.transaction do
      submitted.each do |match_id_str, attrs|
        match = matches[match_id_str.to_i]
        next unless match

        pick = current_user.picks.find_or_initialize_by(match_id: match.id)

        if match.group?
          result = attrs[:predicted_result]
          if result.blank?
            pick.destroy if pick.persisted?
            next
          end
          pick.predicted_result = result
          pick.predicted_team_id = nil
        else
          team_id = attrs[:predicted_team_id]
          if team_id.blank?
            pick.destroy if pick.persisted?
            next
          end
          pick.predicted_team_id = team_id.to_i
          pick.predicted_result = nil
        end
        pick.save!
      end
    end

    redirect_to picks_path, notice: "#{Match::STAGE_NAMES[stage]} picks saved."
  rescue ActiveRecord::RecordInvalid => e
    redirect_to new_pick_path(stage: stage), alert: "Couldn't save picks: #{e.record.errors.full_messages.to_sentence}"
  end

  private

  def matches_for_stage(stage)
    Match.includes(:home_team, :away_team).for_stage(stage).ordered.to_a
  end

  def stage_locks
    Match.group(:stage).minimum(:kickoff_at).transform_keys { |k| Match.stages.key(k) }
  end

  def stage_locked?(stage)
    lock_time = Match.for_stage(stage).minimum(:kickoff_at)
    lock_time.present? && lock_time <= Time.current
  end
end
