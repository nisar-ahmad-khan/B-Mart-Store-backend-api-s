Rails.application.routes.draw do
  resources :orders
  resources :carts
  resources :categories
  resources :checkouts , only: [:create]
  defaults format: :json do
    resources :products
  root "products#index"
  end
   devise_for :users,
   defaults: {format: :json},
   controllers: {
    registrations: "users/registrations",
    sessions: "users/sessions"
   }

end
