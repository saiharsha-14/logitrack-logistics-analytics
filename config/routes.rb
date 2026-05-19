Rails.application.routes.draw do
  get "users/index"
  get "users/new"
  get "users/create"
  get "sessions/new"
  get "sessions/create"
  get "sessions/destroy"
  root "dashboard#index"

  resources :shipments
  resources :warehouses
  resources :users
  resources :shipments do
    member do
      get :mark_delivered
      get :mark_delayed
      get :mark_in_transit
    end
  end

  get "dashboard", to: "dashboard#index"
  get "analytics", to: "analytics#index"

  get "track", to: "tracking#index", as: "track"
  post "track", to: "tracking#search"
  get "track/result/:tracking_number", to: "tracking#show", as: "tracking_result"

  get "login", to: "sessions#new"
  post "login", to: "sessions#create"
  delete "logout", to: "sessions#destroy"
end