# == Schema Information
#
# Table name: orders
#
#  id           :integer          not null, primary key
#  customer_id  :integer
#  total_amount :decimal(, )
#  status       :string
#  created_at   :datetime         not null
#  updated_at   :datetime         not null
#
# rails generate model Order customer_id:integer total_amount:decimal status:string
class Order < ApplicationRecord
  has_many :order_items
  has_one :payment
  validates :customer_id, :total_amount, :status, presence: true
end
