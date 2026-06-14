Rails.application.routes.draw do
  get "author/index"
   
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  namespace :api do
    namespace :v1 do
      resources:books, only: [:index, :create,:destroy]
      resources:author, only: [:index, :create,:destroy]
    end
  end
  # Defines the root path route ("/")
  # root "posts#index"
end
