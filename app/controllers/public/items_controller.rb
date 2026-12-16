class Public::ItemsController < Public::ApplicationController
  allow_unauthenticated_access only: %i[ index show ]

  def index
    @genres = Genre.all
    if params[:genre_id]
      @genre = Genre.find(params[:genre_id])
      items = @genre.items.where(is_active: true)
    else
      items = Item.where(is_active: true)
    end
    @items_count = items.count
    @items = items.order(created_at: :desc).page(params[:page]).per(8)
  end

  def show
    @item = Item.find(params[:id])
    @genres = Genre.all
    @cart_item = CartItem.new
  end
end