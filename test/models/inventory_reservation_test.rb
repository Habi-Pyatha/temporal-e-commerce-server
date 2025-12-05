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
require "test_helper"

class InventoryReservationTest < ActiveSupport::TestCase
  # test "the truth" do
  #   assert true
  # end
end
