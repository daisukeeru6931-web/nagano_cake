Rails.application.routes.draw do
  # 管理者用
  namespace :admin do
    get '/' => 'homes#top', as: 'top'
    resource :session, only: [:new, :create, :destroy]
    resources :genres, only: [:index, :create, :edit, :update]
    resources :items, only: [:index, :new, :create, :show, :edit, :update]
    resources :customers, only: [:index, :show, :edit, :update]
    resources :orders, only: [:show, :update]
    resources :order_details, only: [:update]
  end

  # 顧客用
  scope module: :public do
    root to: 'homes#top'
    get 'about' => 'homes#about', as: 'about'
    resource :session, only: [:new, :create, :destroy]

    # 会員登録
    get 'customers/sign_up', to: 'registrations#new', as: :new_customer_registration
    post 'customers', to: 'registrations#create', as: :customer_registration

    # マイページ・会員情報編集・退会
    get 'customers/mypage', to: 'customers#show', as: :mypage
    get 'customers/edit', to: 'customers#edit', as: :edit_customer
    patch 'customers', to: 'customers#update', as: :customer
    get 'customers/unsubscribe', to: 'customers#unsubscribe', as: :unsubscribe
    patch 'customers/withdraw', to: 'customers#withdraw', as: :withdraw

    # 商品
    resources :items, only: [:index, :show]

    # カート（destroy_all は resources より上に書く）
    delete 'cart_items/destroy_all', to: 'cart_items#destroy_all', as: :destroy_all_cart_items
    resources :cart_items, only: [:index, :create, :update, :destroy]

    # 注文（confirm と thanks は resources より上に書く）
    post 'orders/confirm', to: 'orders#confirm', as: :confirm_orders
    get 'orders/thanks', to: 'orders#thanks', as: :thanks_orders
    resources :orders, only: [:new, :create, :index, :show]

    # 配送先
    resources :addresses, only: [:index, :create, :edit, :update, :destroy]
  end

  get "up" => "rails/health#show", as: :rails_health_check
end