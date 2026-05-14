# World Cup Pool 2026

A Rails pool for the 2026 FIFA World Cup. Players pick W/L/T for every group-stage match, then fill out the full knockout bracket once group stage ends.

## Scoring

| Stage           | Points / correct pick |
|-----------------|-----------------------|
| Group stage     | 1                     |
| Round of 32     | 2                     |
| Round of 16     | 3                     |
| Quarter-finals  | 4                     |
| Semi-finals     | 5                     |
| Final           | 6                     |

## Pick deadlines

- **Group stage**: locks at the kickoff of the first group game.
- **Each knockout round**: locks at the kickoff of that round's first game.

After the group stage ends, players fill in their entire 5-round bracket up front.

## Setup

Ruby 2.7.8, Rails 6.1, Postgres.

```sh
bundle install
yarn install
bin/rails db:create db:migrate db:seed
bin/rails server
```

The seed file loads all 48 teams from the Dec 2025 draw, generates 72 group-stage fixtures, and creates the 31 knockout slots. Admins set kickoff times and enter results via `/admin/matches` (or `/rails_admin`).

## Promoting a user to admin

```sh
bin/rails runner 'User.find_by!(email: "you@example.com").update!(admin: true)'
```

## Tests

```sh
bundle exec rspec
```
