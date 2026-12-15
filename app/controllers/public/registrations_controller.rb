class Public::RegistrationsController < Public::ApplicationController
  allow_unauthenticated_access only: %i[ new create ]

def new
redirect_to root_path if authenticated_customer?
@customer = Customer.new
end

def create
@customer = Customer.new(customer_params)
if @customer.save
start_new_session_for @customer
redirect_to after_authentication_url, notice: "会員登録が完了しました"
else
render :new, status: :unprocessable_entity
end
end

private

def customer_params
params.require(:customer).permit(:last_name, :first_name, :last_name_kana, :first_name_kana, :postal_code, :address, :telephone_number, :email_address, :password, :password_confirmation)
end
end