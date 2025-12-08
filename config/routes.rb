Rails.application.routes.draw do
  resources :interests, only: [:index, :show]
  resources :users, only: [:show]
  resources :user_interests, only: [:create, :destroy]
  root "interests#index"
end