Rails.application.routes.draw do
  get "pages/index"
  resources :cohorts
  resources :programs
  get "up" => "rails/health#show", as: :rails_health_check
  # root "posts#index"
end
