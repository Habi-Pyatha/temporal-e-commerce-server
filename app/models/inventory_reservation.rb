# == Schema Information
#
# Table name: inventory_reservations
#
#  id                :integer          not null, primary key
#  order_item_id     :integer          not null
#  reserved_quantity :integer
#  status            :string
#  created_at        :datetime         not null
#  updated_at        :datetime         not null
#
# rails generate model InventoryReservation order_item:references reserved_quantity:integer status:string
class InventoryReservation < ApplicationRecord
  belongs_to :order_item
  validates :reserved_quantity, :status, presence: true
end
