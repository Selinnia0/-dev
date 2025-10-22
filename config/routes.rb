# config/routes.rb
Rails.application.routes.draw do
  namespace :api do
    namespace :v1 do
      get "comments/index"
      get "comments/create"
      get "tasks/index"
      get "tasks/show"
      get "tasks/create"
      get "tasks/update"
      get "tasks/destroy"
      get "projects/index"
      get "projects/show"
      get "projects/create"
      get "projects/update"
      get "users/index"
      get "users/show"
      get "users/create"
      get "clients/index"
      get "clients/show"
      get "clients/create"
      
      resources :clients, only: [:index, :show, :create]
      resources :users, only: [:index, :show, :create]

      resources :projects, only: [:index, :show, :create, :update] do
        # Projeye ait görevleri listelemek için
        resources :tasks, only: [:index] 
      end

      resources :tasks, only: [:show, :create, :update, :destroy] do
        # Göreve ait yorumları listelemek ve eklemek için
        resources :comments, only: [:index, :create]
      end

    end
  end
  root "hello#index"
end