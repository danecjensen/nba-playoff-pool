RailsAdmin.config do |config|
  config.main_app_name = "World Cup Pool 2026"

  config.actions do
    dashboard
    index
    new do
      only %w[Team Match Pick]
    end
    export
    bulk_delete
    show
    edit do
      only %w[User Team Match Pick]
    end
    delete do
      only %w[Team Match Pick]
    end
    show_in_app
  end

  config.model "User" do
    list do
      field :id
      field :email
      field :username
      field :admin
    end
    edit do
      field :email
      field :username
      field :password
      field :admin
    end
  end

  config.model "Team" do
    list do
      field :id
      field :code
      field :name
      field :group_letter
      field :group_position
      field :flag_emoji
      field :confederation
    end
  end

  config.model "Match" do
    list do
      field :id
      field :stage
      field :slot
      field :group_letter
      field :home_team
      field :away_team
      field :home_score
      field :away_score
      field :finished
    end
    edit do
      field :stage
      field :slot
      field :group_letter
      field :home_team
      field :away_team
      field :home_source
      field :away_source
      field :kickoff_at
      field :home_score
      field :away_score
      field :winner_team
      field :finished
    end
  end

  config.model "Pick" do
    list do
      exclude_fields :created_at, :updated_at
    end
    edit do
      field :user
      field :match
      field :predicted_result
      field :predicted_team
    end
  end
end
