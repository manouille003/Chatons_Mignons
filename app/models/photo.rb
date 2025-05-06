class Photo < ApplicationRecord
    has_one_attached :image
    has_many :cart_items
    has_many :carts, through: :cart_items
    has_many :order_items
    has_many :orders, through: :order_items
  
    validates :title, :price, presence: true
end
  
