# == Schema Information
#
# Table name: payments
#
#  id             :integer          not null, primary key
#  order_id       :integer          not null
#  amount         :decimal(, )
#  status         :string
#  transaction_id :string
#  created_at     :datetime         not null
#  updated_at     :datetime         not null
#
# rails generate model Payment order:references amount:decimal status:string transaction_id:string
class Payment < ApplicationRecord
  belongs_to :order
  validates :amount, :status, presence: true
end
