class Customer < ApplicationRecord
  self.primary_key = "customer_id"
  has_many :orders, foreign_key: :customer_id
  validates :customer_id, :name, :surname, presence: true
end
