require "rails_helper"

RSpec.describe Pick, type: :model do
  let(:user) { create(:user) }

  describe "group picks" do
    let(:match) { create(:match, home_score: 2, away_score: 1, finished: true) }

    it "awards 1 point for a correct home_win pick" do
      pick = Pick.create!(user: user, match: match, predicted_result: :home_win)
      expect(pick.correct?).to be true
      expect(pick.points).to eq(1)
    end

    it "awards 0 points for a wrong pick" do
      pick = Pick.create!(user: user, match: match, predicted_result: :draw)
      expect(pick.correct?).to be false
      expect(pick.points).to eq(0)
    end

    it "rejects a predicted_team for a group pick" do
      pick = Pick.new(user: user, match: match, predicted_result: :draw, predicted_team: match.home_team)
      expect(pick).not_to be_valid
    end
  end

  describe "knockout picks" do
    let(:match) { create(:knockout_match) }

    it "awards stage points when the predicted team wins" do
      match.update!(home_score: 1, away_score: 0, winner_team: match.home_team, finished: true)
      pick = Pick.create!(user: user, match: match, predicted_team: match.home_team)
      expect(pick.points).to eq(2)
    end

    it "awards 0 when the predicted team loses" do
      match.update!(home_score: 0, away_score: 1, winner_team: match.away_team, finished: true)
      pick = Pick.create!(user: user, match: match, predicted_team: match.home_team)
      expect(pick.points).to eq(0)
    end

    it "rejects a predicted_team that isn't in the match" do
      other = create(:team, code: "ZZZ", name: "Other", group_letter: "L", group_position: 4)
      pick = Pick.new(user: user, match: match, predicted_team: other)
      expect(pick).not_to be_valid
    end

    it "rejects a predicted_result for a knockout pick" do
      pick = Pick.new(user: user, match: match, predicted_result: :draw)
      expect(pick).not_to be_valid
    end
  end
end
