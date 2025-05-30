Rails.application.routes.draw do
  root "games#index"   # <-- Set homepage to the game
  resources :games, only: [:index, :create]   # <-- Only need these two actions
end
