require "rails_helper"

RSpec.describe Match, type: :model do
  describe "#actual_result" do
    it "returns :home_win when home outscores away" do
      match = build(:match, home_score: 2, away_score: 1)
      expect(match.actual_result).to eq(:home_win)
    end

    it "returns :draw on equal scores" do
      match = build(:match, home_score: 1, away_score: 1)
      expect(match.actual_result).to eq(:draw)
    end

    it "returns :away_win when away outscores home" do
      match = build(:match, home_score: 0, away_score: 2)
      expect(match.actual_result).to eq(:away_win)
    end

    it "returns nil when scores aren't set" do
      expect(build(:match).actual_result).to be_nil
    end
  end

  describe "#points_for_correct_pick" do
    {group: 1, r32: 2, r16: 3, qf: 4, sf: 5, final: 6}.each do |stage, points|
      it "is #{points} for #{stage}" do
        match = Match.new(stage: stage)
        expect(match.points_for_correct_pick).to eq(points)
      end
    end
  end

  describe "validations" do
    it "rejects only one score being set" do
      match = build(:match, home_score: 1, away_score: nil)
      expect(match).not_to be_valid
    end

    it "requires group_letter on group matches" do
      match = build(:match, group_letter: nil)
      expect(match).not_to be_valid
    end

    it "rejects group_letter on knockout matches" do
      match = build(:knockout_match, group_letter: "A")
      expect(match).not_to be_valid
    end
  end
end
