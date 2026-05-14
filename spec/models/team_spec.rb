require "rails_helper"

RSpec.describe Team, type: :model do
  it "is valid with a code, name, group, and position" do
    team = build(:team, code: "ABC", name: "Test", group_letter: "A", group_position: 1)
    expect(team).to be_valid
  end

  it "requires a 3-letter uppercase code" do
    expect(build(:team, code: "ab")).not_to be_valid
    expect(build(:team, code: "abc")).not_to be_valid
    expect(build(:team, code: "ABCD")).not_to be_valid
  end

  it "requires group_letter A-L" do
    expect(build(:team, group_letter: "M")).not_to be_valid
    expect(build(:team, group_letter: "A")).to be_valid
  end

  it "requires unique group_position within a group" do
    Team.create!(code: "AAA", name: "T1", group_letter: "A", group_position: 1)
    expect {
      Team.create!(code: "BBB", name: "T2", group_letter: "A", group_position: 1)
    }.to raise_error(ActiveRecord::RecordInvalid)
  end
end
