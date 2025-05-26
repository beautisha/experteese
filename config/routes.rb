Rails.application.routes.draw do
  get "sessions/new"
  namespace :api do
    get "api/next_image"
    get "api/prev_image"
  end
  get "work/index"
  get "work/choose_theme"
  get "work/display_theme"
  resources :themes
  resources :values
  resources :images
  resources :users
  get "main/index"
  get "main/help"
  get "main/contacts"
  get "main/about"
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
  match 'work', to: 'work#index',                  via: 'get'
  get 'choose_theme', to: 'work#choose_theme'
  post 'display_theme', to: 'work#display_theme'
  # Defines the root path route ("/")
  get 'signup', to: 'users#new'
  get 'login', to: 'sessions#new'
  post 'login', to: 'sessions#create'
  delete 'logout', to: 'sessions#destroy'
  get 'takevalue', to: 'values#new'
  root "main#index"
end
