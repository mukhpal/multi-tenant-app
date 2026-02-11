Rails.application.routes.draw do
  get "/health", to: "health#index"
  resources :employees, only: [:index, :create]
end
