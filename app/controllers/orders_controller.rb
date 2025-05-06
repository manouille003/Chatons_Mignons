class OrdersController < ApplicationController
  before_action :authenticate_user!

  def create
    cart = current_user.cart
    order = current_user.orders.create(total_price: cart.photos.sum(&:price), status: "paid")

    cart.photos.each do |photo|
      order.order_items.create(photo: photo)
    end

    cart.cart_items.destroy_all

    redirect_to root_path, notice: "Commande validée. Les photos seront envoyées par email !"
  end
end

