class ProductsController < ApplicationController
  def index
    @products = Product.all
    render json: @products
  end

  def show
    begin
      product = Product.find(params[:id])
      if(product.stock < params[:quantity].to_i)
        render json: {product: product,found: false}
      else
        render json: {product: product,found: true}
      end
    rescue ActiveRecord::RecordNotFound
      render json: {product:nil , found: false}
    end
  end
end
