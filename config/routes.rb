Rails.application.routes.draw do
  # 管理者用
  namespace :admin do
    get '/' => 'homes#top', as: 'top'
    resource :session, only: [:new, :create, :destroy]
  end

  # 顧客用
  scope module: :public do
    root to: 'homes#top'
    get 'about' => 'homes#about', as: 'about'
    resource :session, only: [:new, :create, :destroy]

    # 会員登録
    get 'customers/sign_up', to: 'registrations#new', as: :new_customer_registration
    post 'customers', to: 'registrations#create', as: :customer_registration
  end

  get "up" => "rails/health#show", as: :rails_health_check
end