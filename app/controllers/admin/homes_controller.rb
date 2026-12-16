class Admin::HomesController < Admin::ApplicationController
  def top
    @orders = Order.order(created_at: :desc).page(params[:page]).per(10)
  end
end