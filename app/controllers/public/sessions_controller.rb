class Public::SessionsController < Public::ApplicationController
  allow_unauthenticated_access only: %i[ new create ]
  rate_limit to: 10, within: 3.minutes, only: :create, with: -> { redirect_to new_session_url, alert: "Try again later." }

  def new
    redirect_to root_path if authenticated_customer?
  end

  def create
    customer = Customer.authenticate_by(params.permit(:email_address, :password))

    if customer
      if customer.is_active?
        start_new_session_for customer
        redirect_to after_authentication_url
      else
        redirect_to new_customer_registration_path, alert: "退会済みのアカウントです。再度ご登録ください。"
      end
    else
      redirect_to new_session_path, alert: "メールアドレスまたはパスワードが正しくありません"
    end
  end

  def destroy
    terminate_session
    redirect_to new_session_path
  end
end