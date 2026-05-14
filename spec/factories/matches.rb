FactoryBot.define do
  factory :match, class: "Match" do
    stage { :group }
    sequence(:slot) { |n| n + 1_000 }
    group_letter { "A" }
    home_team { create(:team, group_letter: "A", group_position: 1) }
    away_team { create(:team, group_letter: "A", group_position: 2) }

    factory :knockout_match do
      stage { :r32 }
      group_letter { nil }
      home_team { create(:team, group_letter: "B", group_position: 1) }
      away_team { create(:team, group_letter: "B", group_position: 2) }
    end
  end
end
