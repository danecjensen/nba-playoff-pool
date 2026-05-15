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

## Local setup

Requires Ruby 3.1.6, Node 18, Postgres.

```sh
bundle install
yarn install
bin/rails db:create db:migrate db:seed
bin/rails server
```

The seed file loads all 48 teams from the Dec 2025 draw, generates 72 group-stage fixtures, and creates the 31 knockout slots. Admins set kickoff times and enter results via `/admin/matches` (or `/rails_admin`).

### Promoting a user to admin

```sh
bin/rails runner 'User.find_by!(email: "you@example.com").update!(admin: true)'
```

### Tests

```sh
bundle exec rspec
```

## Deploy to Heroku

The app is Heroku-ready: Procfile, `app.json`, and `config/database.yml` all point at standard Heroku env vars.

```sh
heroku create world-cup-pool-2026
heroku stack:set heroku-24
heroku buildpacks:add heroku/nodejs
heroku buildpacks:add heroku/ruby
heroku addons:create heroku-postgresql:essential-0

# Required: RAILS_MASTER_KEY (contents of config/master.key, generated locally)
heroku config:set RAILS_MASTER_KEY=$(cat config/master.key)
heroku config:set RAILS_LOG_TO_STDOUT=enabled RAILS_SERVE_STATIC_FILES=enabled
heroku config:set NODE_OPTIONS=--openssl-legacy-provider  # Webpacker 5 + Node 18 compat

# Optional: hostname for mailer + host allowlist
heroku config:set APP_HOST=world-cup-pool-2026.herokuapp.com

# Optional: Postmark for password-reset emails
heroku config:set POSTMARK_API_TOKEN=your-token

git push heroku claude/world-cup-pool-game-BFdYa:main
heroku run rails db:seed
heroku run rails runner 'User.find_by!(email: "you@example.com").update!(admin: true)'
```

The `release` line in the `Procfile` runs `rails db:migrate` automatically on every deploy.

### Generating a master key (one-time, if `config/master.key` is missing)

```sh
rm -f config/credentials.yml.enc config/master.key
EDITOR=true bin/rails credentials:edit
```

This creates both `config/master.key` (keep secret, never commit) and `config/credentials.yml.enc` (commit this).
