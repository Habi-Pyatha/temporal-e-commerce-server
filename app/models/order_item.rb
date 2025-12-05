# == Schema Information
#
# Table name: order_items
#
#  id         :integer          not null, primary key
#  order_id   :integer          not null
#  product_id :integer          not null
#  quantity   :integer
#  created_at :datetime         not null
#  updated_at :datetime         not null
#
# rails generate model OrderItem order:references product:references quantity:integer
class OrderItem < ApplicationRecord
  belongs_to :order
  belongs_to :product
end
