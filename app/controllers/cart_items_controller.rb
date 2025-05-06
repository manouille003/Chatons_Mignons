class CartItemsController < ApplicationController
  before_action :authenticate_user!

  def create
    cart = current_user.cart || current_user.create_cart
    photo = Photo.find(params[:photo_id])

    if cart.photos.include?(photo)
      redirect_to photo_path(photo), notice: "Photo déjà dans le panier."
    else
      cart.cart_items.create(photo: photo)
      redirect_to photo_path(photo), notice: "Photo ajoutée au panier."
    end
  end
end
