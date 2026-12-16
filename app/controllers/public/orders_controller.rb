class Public::OrdersController < Public::ApplicationController
  before_action :redirect_if_cart_empty, only: [:new, :confirm, :create]

  def new
    @order = Order.new
    @addresses = current_customer.addresses
  end

  def confirm
    @order = Order.new(payment_method: params[:order][:payment_method])

    case params[:order][:select_address]
    when "0"
      @order.postal_code = current_customer.postal_code
      @order.address = current_customer.address
      @order.name = "#{current_customer.last_name} #{current_customer.first_name}"
    when "1"
      address = current_customer.addresses.find(params[:order][:address_id])
      @order.postal_code = address.postal_code
      @order.address = address.address
      @order.name = address.name
    when "2"
      @order.postal_code = params[:order][:postal_code]
      @order.address = params[:order][:address]
      @order.name = params[:order][:name]
    end

    if @order.postal_code.blank? || @order.address.blank? || @order.name.blank?
      @addresses = current_customer.addresses
      flash.now[:notice] = "お届け先を入力してください"
      render :new, status: :unprocessable_entity
      return
    end

    @cart_items = current_customer.cart_items
    @shipping_cost = 800
    @items_total = @cart_items.sum(&:subtotal)
    @total_payment = @items_total + @shipping_cost
  end

  def create
    @order = current_customer.orders.new(order_params)
    @order.save!

    current_customer.cart_items.each do |cart_item|
      @order.order_details.create!(
        item_id: cart_item.item_id,
        price: cart_item.item.with_tax_price,
        amount: cart_item.amount
      )
    end

    current_customer.cart_items.destroy_all
    redirect_to thanks_orders_path
  end

  def thanks
  end

  def index
    @orders = current_customer.orders.order(created_at: :desc)
  end

  def show
    @order = current_customer.orders.find(params[:id])
  end

  private

  def order_params
    params.require(:order).permit(:payment_method, :postal_code, :address, :name, :shipping_cost, :total_payment)
  end

  def redirect_if_cart_empty
    redirect_to cart_items_path if current_customer.cart_items.empty?
  end
end