Rails.application.routes.draw do
  resources :users
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  namespace "v1", defaults: { format: :json } do
    resources :users
    resources :cohorts, only: [] do
      get 'leaderboard', on: :member, to: 'cohorts#users_progress'
    end
  end

  # Defines the root path route ("/")
  # root "posts#index"
end
