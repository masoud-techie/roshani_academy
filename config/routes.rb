Rails.application.routes.draw do
  resources :coaches
  resources :students
  resources :cohorts
  resources :programs
  get "up" => "rails/health#show", as: :rails_health_check
  root "pages#index"
end
