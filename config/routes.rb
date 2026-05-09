Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  root "sql_playground/select#index"

  namespace :sql_playground do
    resources :select,           only: [:index], path: "select"           do collection { post :run } end
    resources :where,            only: [:index], path: "where"            do collection { post :run } end
    resources :order,            only: [:index], path: "order"            do collection { post :run } end
    resources :aggregations,     only: [:index], path: "aggregations"     do collection { post :run } end
    resources :group_by,         only: [:index], path: "group-by"         do collection { post :run } end
    resources :having,           only: [:index], path: "having"           do collection { post :run } end
    resources :joins,            only: [:index], path: "joins"            do collection { post :run } end
    resources :subqueries,       only: [:index], path: "subqueries"       do collection { post :run } end
    resources :window_functions, only: [:index], path: "window-functions" do collection { post :run } end
    resources :schema,           only: [:index], path: "schema"
  end
end
