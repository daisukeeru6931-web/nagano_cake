class Admin::OrdersController < Admin::ApplicationController
  def show
    @order = Order.find(params[:id])
    @order_details = @order.order_details
  end

  def update
    @order = Order.find(params[:id])
    @order.update(order_params)

    # 注文ステータスが「入金確認」になったら、製作ステータスをすべて「製作待ち」にする
    if @order.payment_confirmed?
      @order.order_details.update_all(making_status: OrderDetail.making_statuses[:waiting_production])
    end

    redirect_to admin_order_path(@order)
  end

  private

  def order_params
    params.require(:order).permit(:status)
  end
end