class Public::CartItemsController < Public::ApplicationController
  def index
    @cart_items = current_customer.cart_items
    @total = @cart_items.sum(&:subtotal)
  end

  def create
    cart_item = current_customer.cart_items.find_by(item_id: params[:cart_item][:item_id])
    if cart_item
      cart_item.amount += params[:cart_item][:amount].to_i
      cart_item.save
    else
      current_customer.cart_items.create(cart_item_params)
    end
    redirect_to cart_items_path
  end

  def update
    cart_item = current_customer.cart_items.find(params[:id])
    cart_item.update(cart_item_params)
    redirect_to cart_items_path
  end

  def destroy
    cart_item = current_customer.cart_items.find(params[:id])
    cart_item.destroy
    redirect_to cart_items_path
  end

  def destroy_all
    current_customer.cart_items.destroy_all
    redirect_to cart_items_path
  end

  private

  def cart_item_params
    params.require(:cart_item).permit(:item_id, :amount)
  end
end