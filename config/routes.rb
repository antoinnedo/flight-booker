Rails.application.routes.draw do
  get "flights/index"
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Set the root to the flights index page
  root "flights#index"

  # Define resources for flights (we only need index for now)
  resources :flights, only: [:index]

  # We will need booking routes later
  resources :bookings, only: [:new, :create, :show]
end
