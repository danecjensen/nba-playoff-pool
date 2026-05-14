Rails.application.routes.draw do
  devise_for :users

  authenticate :user, lambda { |u| u.admin? } do
    mount RailsAdmin::Engine => "/rails_admin", as: "rails_admin"
  end

  namespace :admin do
    resources :matches, only: [:index, :update]
  end

  resources :picks, only: [:index, :new, :create]
  get "/picks/new/:stage", to: "picks#new", as: :new_stage_picks, constraints: {stage: /group|r32|r16|qf|sf|final/}

  root to: "standings#index"
  get "/standings", to: "standings#index", as: :standings
end
