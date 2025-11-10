Rails.application.routes.draw do
  root "telephones#index"

  resources :telephones
end
