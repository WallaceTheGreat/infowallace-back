Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Defines the root path route ("/")
  # root "posts#index"
  namespace :api do
    namespace :v1 do
      resources :events, only: [:index, :show, :create, :update, :destroy] do
		  get :picture, on: :member
	  end
      resources :users, only: [:index, :show, :create, :update, :destroy] do
          get :following, on: :member
          get :picture, on: :member
      end
      resources :invoices, only: [:index, :show, :create, :update, :destroy]
      resources :cities, only: [:index, :show] do
          resources :events, only: [:index]
      end
    end
  end
end
