Rails.application.routes.draw do
namespace :admin do
resource :session, only: [:new, :create, :destroy]
end

scope module: :public do
resource :session, only: [:new, :create, :destroy]

# 会員登録
get 'customers/sign_up', to: 'registrations#new', as: :new_customer_registration
post 'customers', to: 'registrations#create', as: :customer_registration

end

get "up" => "rails/health#show", as: :rails_health_check
end