class OrdersController < ApplicationController
  skip_before_action :verify_authenticity_token
  def create 
    order = Order.new(order_params)
    if order.save
      render json:{order: order,created:true},status: :created
    else
      render json:{order: order,created: false, errors: order.errors.full_messages},status: :created
    end
  end

  private
  def order_params
    params.require(:order).permit(:customer_id,:total_amount,:status)
  end
end
