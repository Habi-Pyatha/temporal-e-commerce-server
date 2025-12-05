# == Schema Information
#
# Table name: products
#
#  id         :integer          not null, primary key
#  name       :string
#  price      :decimal(, )
#  stock      :integer
#  created_at :datetime         not null
#  updated_at :datetime         not null
#
# rails generate model Product name:string price:decimal stock:integer
class Product < ApplicationRecord
  has_many :order_items
  validates :name, :price, :stock, presence: true
end
