Rails.application.routes.draw do
  devise_for :users
  resources :interests, only: [:index, :show, :new, :create] do
    resources :comments, only: [:create] do
      member do
        post :flag
        post :approve
        post :reject
        post :submit_for_moderation
        delete :destroy
      end
    end
  end
  resources :users, only: [:show]
  post 'user_interests/:interest_id', to: 'user_interests#create', as: :create_user_interest
  delete 'user_interests/:interest_id', to: 'user_interests#destroy', as: :destroy_user_interest
  root "interests#index"
end