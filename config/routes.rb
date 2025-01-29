Rails.application.routes.draw do
  root to: 'home#index'
 
  devise_for :users, controllers: { registrations: 'registrations' }

  resources :dishes
  resources :categories
  resources :orders
  resources :tables
  resources :order_items
  resources :inventories

  get 'reports/sales', to: 'reports#sales'
  get 'reports/dish_performance', to: 'reports#dish_performance'
  get 'reports/waiter_performance', to: 'reports#waiter_performance'
  get 'reports/sales_dish_performance', to: 'reports#sales_dish_performance'
end