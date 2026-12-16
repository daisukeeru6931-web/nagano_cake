class Admin::OrderDetailsController < Admin::ApplicationController
  def update
    order_detail = OrderDetail.find(params[:id])
    order = order_detail.order

    if order_detail.update(order_detail_params)
      if order_detail.in_production?
        order.update(status: :in_production)
      elsif order.order_details.reload.all?(&:completed?)
        order.update(status: :preparing_shipment)
      end
    end

    redirect_to admin_order_path(order)
  end

  private

  def order_detail_params
    params.require(:order_detail).permit(:making_status)
  end
end