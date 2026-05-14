FactoryBot.define do
  factory :team do
    sequence(:code) do |n|
      letters = ("A".."Z").to_a
      letters[(n - 1) / 676 % 26] + letters[(n - 1) / 26 % 26] + letters[(n - 1) % 26]
    end
    sequence(:name) { |n| "Team #{n}" }
    group_letter { "A" }
    group_position { 1 }
    flag_emoji { "🏳️" }
    confederation { "UEFA" }

    initialize_with do
      Team.find_or_initialize_by(group_letter: group_letter, group_position: group_position).tap do |t|
        t.code = code if t.code.blank?
        t.name = name if t.name.blank?
        t.flag_emoji = flag_emoji if t.flag_emoji.blank?
        t.confederation = confederation if t.confederation.blank?
      end
    end
  end
end
