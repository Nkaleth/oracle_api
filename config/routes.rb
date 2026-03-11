require "sidekiq/web"

Rails.application.routes.draw do
  resource :session
  resources :passwords, param: :token
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  namespace :api do
    namespace :v1 do
      post "login", to: "sessions#create"

      resources :conversations, only: [ :index, :show, :create, :update, :destroy ] do
        resources :messages, only: [ :index, :create ] do
          resource :feedback, only: [ :create ]
        end
        resources :contexts, only: [ :index, :create, :destroy ]
      end
    end
  end

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  mount Sidekiq::Web => "/sidekiq"
  # Defines the root path route ("/")
  # root "posts#index"
end
