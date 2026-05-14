# 2026 FIFA World Cup pool seed data.
#
# - 48 teams from the Dec 5, 2025 final draw
# - 72 group-stage matches (6 per group, standard round-robin pattern)
# - 31 knockout matches (R32 16, R16 8, QF 4, SF 2, Final 1)
#
# The bracket source labels (e.g. "1A", "2C") are placeholders; admins should
# adjust knockout teams once group stage finishes. Kickoff times are nil here
# so admins can fill them in with the official FIFA schedule.

TEAMS = [
  # Group A
  {code: "MEX", name: "Mexico",                  group: "A", pos: 1, flag: "🇲🇽", conf: "CONCACAF"},
  {code: "KOR", name: "South Korea",             group: "A", pos: 2, flag: "🇰🇷", conf: "AFC"},
  {code: "RSA", name: "South Africa",            group: "A", pos: 3, flag: "🇿🇦", conf: "CAF"},
  {code: "CZE", name: "Czechia",                 group: "A", pos: 4, flag: "🇨🇿", conf: "UEFA"},
  # Group B
  {code: "CAN", name: "Canada",                  group: "B", pos: 1, flag: "🇨🇦", conf: "CONCACAF"},
  {code: "SUI", name: "Switzerland",             group: "B", pos: 2, flag: "🇨🇭", conf: "UEFA"},
  {code: "QAT", name: "Qatar",                   group: "B", pos: 3, flag: "🇶🇦", conf: "AFC"},
  {code: "BIH", name: "Bosnia and Herzegovina",  group: "B", pos: 4, flag: "🇧🇦", conf: "UEFA"},
  # Group C
  {code: "BRA", name: "Brazil",                  group: "C", pos: 1, flag: "🇧🇷", conf: "CONMEBOL"},
  {code: "MAR", name: "Morocco",                 group: "C", pos: 2, flag: "🇲🇦", conf: "CAF"},
  {code: "SCO", name: "Scotland",                group: "C", pos: 3, flag: "🏴",   conf: "UEFA"},
  {code: "HAI", name: "Haiti",                   group: "C", pos: 4, flag: "🇭🇹", conf: "CONCACAF"},
  # Group D
  {code: "USA", name: "United States",           group: "D", pos: 1, flag: "🇺🇸", conf: "CONCACAF"},
  {code: "PAR", name: "Paraguay",                group: "D", pos: 2, flag: "🇵🇾", conf: "CONMEBOL"},
  {code: "AUS", name: "Australia",               group: "D", pos: 3, flag: "🇦🇺", conf: "AFC"},
  {code: "TUR", name: "Türkiye",                 group: "D", pos: 4, flag: "🇹🇷", conf: "UEFA"},
  # Group E
  {code: "GER", name: "Germany",                 group: "E", pos: 1, flag: "🇩🇪", conf: "UEFA"},
  {code: "ECU", name: "Ecuador",                 group: "E", pos: 2, flag: "🇪🇨", conf: "CONMEBOL"},
  {code: "CIV", name: "Ivory Coast",             group: "E", pos: 3, flag: "🇨🇮", conf: "CAF"},
  {code: "CUW", name: "Curaçao",                 group: "E", pos: 4, flag: "🇨🇼", conf: "CONCACAF"},
  # Group F
  {code: "NED", name: "Netherlands",             group: "F", pos: 1, flag: "🇳🇱", conf: "UEFA"},
  {code: "JPN", name: "Japan",                   group: "F", pos: 2, flag: "🇯🇵", conf: "AFC"},
  {code: "TUN", name: "Tunisia",                 group: "F", pos: 3, flag: "🇹🇳", conf: "CAF"},
  {code: "SWE", name: "Sweden",                  group: "F", pos: 4, flag: "🇸🇪", conf: "UEFA"},
  # Group G
  {code: "BEL", name: "Belgium",                 group: "G", pos: 1, flag: "🇧🇪", conf: "UEFA"},
  {code: "IRN", name: "Iran",                    group: "G", pos: 2, flag: "🇮🇷", conf: "AFC"},
  {code: "EGY", name: "Egypt",                   group: "G", pos: 3, flag: "🇪🇬", conf: "CAF"},
  {code: "NZL", name: "New Zealand",             group: "G", pos: 4, flag: "🇳🇿", conf: "OFC"},
  # Group H
  {code: "ESP", name: "Spain",                   group: "H", pos: 1, flag: "🇪🇸", conf: "UEFA"},
  {code: "URU", name: "Uruguay",                 group: "H", pos: 2, flag: "🇺🇾", conf: "CONMEBOL"},
  {code: "KSA", name: "Saudi Arabia",            group: "H", pos: 3, flag: "🇸🇦", conf: "AFC"},
  {code: "CPV", name: "Cape Verde",              group: "H", pos: 4, flag: "🇨🇻", conf: "CAF"},
  # Group I
  {code: "FRA", name: "France",                  group: "I", pos: 1, flag: "🇫🇷", conf: "UEFA"},
  {code: "SEN", name: "Senegal",                 group: "I", pos: 2, flag: "🇸🇳", conf: "CAF"},
  {code: "NOR", name: "Norway",                  group: "I", pos: 3, flag: "🇳🇴", conf: "UEFA"},
  {code: "IRQ", name: "Iraq",                    group: "I", pos: 4, flag: "🇮🇶", conf: "AFC"},
  # Group J
  {code: "ARG", name: "Argentina",               group: "J", pos: 1, flag: "🇦🇷", conf: "CONMEBOL"},
  {code: "AUT", name: "Austria",                 group: "J", pos: 2, flag: "🇦🇹", conf: "UEFA"},
  {code: "ALG", name: "Algeria",                 group: "J", pos: 3, flag: "🇩🇿", conf: "CAF"},
  {code: "JOR", name: "Jordan",                  group: "J", pos: 4, flag: "🇯🇴", conf: "AFC"},
  # Group K
  {code: "POR", name: "Portugal",                group: "K", pos: 1, flag: "🇵🇹", conf: "UEFA"},
  {code: "COL", name: "Colombia",                group: "K", pos: 2, flag: "🇨🇴", conf: "CONMEBOL"},
  {code: "UZB", name: "Uzbekistan",              group: "K", pos: 3, flag: "🇺🇿", conf: "AFC"},
  {code: "COD", name: "DR Congo",                group: "K", pos: 4, flag: "🇨🇩", conf: "CAF"},
  # Group L
  {code: "ENG", name: "England",                 group: "L", pos: 1, flag: "🏴",   conf: "UEFA"},
  {code: "CRO", name: "Croatia",                 group: "L", pos: 2, flag: "🇭🇷", conf: "UEFA"},
  {code: "PAN", name: "Panama",                  group: "L", pos: 3, flag: "🇵🇦", conf: "CONCACAF"},
  {code: "GHA", name: "Ghana",                   group: "L", pos: 4, flag: "🇬🇭", conf: "CAF"}
].freeze

TEAMS.each do |t|
  team = Team.find_or_initialize_by(code: t[:code])
  team.assign_attributes(
    name: t[:name],
    group_letter: t[:group],
    group_position: t[:pos],
    flag_emoji: t[:flag],
    confederation: t[:conf]
  )
  team.save!
end

# Group-stage fixtures. Standard round-robin pattern per group.
# MD1: 1v2, 3v4   MD2: 1v3, 4v2   MD3: 4v1, 2v3
GROUP_FIXTURE_TEMPLATE = [
  [1, 2], [3, 4],
  [1, 3], [4, 2],
  [4, 1], [2, 3]
].freeze

Team::GROUP_LETTERS.each_with_index do |letter, group_index|
  positions = Team.in_group(letter).index_by(&:group_position)
  GROUP_FIXTURE_TEMPLATE.each_with_index do |(home_pos, away_pos), idx|
    slot = (group_index * 6) + idx + 1
    match = Match.find_or_initialize_by(stage: :group, slot: slot)
    match.assign_attributes(
      group_letter: letter,
      home_team: positions[home_pos],
      away_team: positions[away_pos],
      home_source: "#{home_pos}#{letter}",
      away_source: "#{away_pos}#{letter}"
    )
    match.save!
  end
end

# Knockout bracket structure. Source labels reference group standings — admins
# should adjust these to FIFA's published bracket once groups conclude.
R32_SOURCES = [
  ["1A", "2B"], ["1C", "3A/B/F"], ["1D", "3B/E/F"], ["1B", "2F"],
  ["1F", "2C"], ["1H", "3A/D/E"], ["1E", "2I"], ["1G", "2H"],
  ["1I", "3D/E/F"], ["1K", "2J"], ["1J", "3B/E/H"], ["1L", "2H"],
  ["2D", "3E/F/I"], ["2A", "2E"], ["2G", "2K"], ["2L", "3C/D/G"]
].freeze

R32_SOURCES.each_with_index do |(home_src, away_src), idx|
  match = Match.find_or_initialize_by(stage: :r32, slot: idx + 1)
  match.assign_attributes(home_source: home_src, away_source: away_src)
  match.save!
end

8.times do |i|
  match = Match.find_or_initialize_by(stage: :r16, slot: i + 1)
  match.assign_attributes(home_source: "W R32-#{2 * i + 1}", away_source: "W R32-#{2 * i + 2}")
  match.save!
end

4.times do |i|
  match = Match.find_or_initialize_by(stage: :qf, slot: i + 1)
  match.assign_attributes(home_source: "W R16-#{2 * i + 1}", away_source: "W R16-#{2 * i + 2}")
  match.save!
end

2.times do |i|
  match = Match.find_or_initialize_by(stage: :sf, slot: i + 1)
  match.assign_attributes(home_source: "W QF-#{2 * i + 1}", away_source: "W QF-#{2 * i + 2}")
  match.save!
end

final = Match.find_or_initialize_by(stage: :final, slot: 1)
final.assign_attributes(home_source: "W SF-1", away_source: "W SF-2")
final.save!

puts "Seeded #{Team.count} teams and #{Match.count} matches."
