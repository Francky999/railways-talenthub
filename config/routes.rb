Rails.application.routes.draw do
  devise_for :users

  root "accueil#index", as: :accueil
  get "/accueil", to: "accueil#index"
  get "/employees", to: "employees#index", as: :gestion
  post "/employees", to: "employees#create"
  get "/employees/new", to: "employees#new", as: :formulaire
  get "/employees/:id", to: "employees#show", as: :employee
  delete "/employees/:id", to: "employees#destroy", as: :supprimer
  patch "/employees/:id", to: "employees#update", as: :update
  get "/employees/:id/edit", to: "employees#edit", as: :edit
end
