class OrderItemsController < ApplicationController
  skip_before_action :verify_authenticity_token

  def create
    order_item = OrderItem.new(order_item_params)
    if order_item.save
      render json: {order_item: order_item, created: true}, status: :created
    else 
      render json: {order_item: nil, created: false, errors: order_item.errors.full_messages}, status: :unprocessable_entity
    end
  end

  private

  def order_item_params
    params.require(:order_item).permit(:order_id,:product_id,:quantity)
  end
end
