Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  root "home#index"
  get "/home/search", to: "home#search"

  resources :categories, only: %i[index show] do
    resources :bookings, only: %i[new create]
  end

  namespace :mistri do
    resources :mistris, only: %i[index show]
    get :dashboard, to: "dashboard#index"
    patch :availability, to: "dashboard#toggle_availability"
    get :earnings, to: "earnings#index"
    post "earnings/withdraw", to: "earnings#withdraw", as: :withdraw_earnings
  end

  resources :bookings, only: %i[index show] do
    member do
      patch :hire
      patch :start_work
      patch :complete
      patch :cancel
    end
    resources :quotes, only: %i[create]
    resources :messages, only: %i[create]
    resources :reviews, only: %i[create]
  end

  resource :session, only: %i[new create destroy]
  get "/sign_up", to: "registrations#new"
  post "/sign_up", to: "registrations#create"

  get "/help_center", to: "help_center#index"
  get "/help_center/search", to: "help_center#search"
  get "/help_center/categories/:category_slug", to: "help_center#category", as: :help_center_category
  get "/help_center/categories/:category_slug/articles/:slug", to: "help_center#article", as: :help_center_article

  get "/about", to: "pages#about"
  get "/how-it-works", to: "pages#how_it_works", as: :how_it_works
  get "/p/:slug", to: "pages#show", as: :page

  resources :contacts, only: %i[new create]
  post "/chatbot/messages", to: "chatbot_messages#create", as: :chatbot_messages
end
