class CircleStock < ApplicationRecord
  validates :model, :model_type, presence: true
  validates :stock_value, numericality: { greater_than_or_equal_to: 0 }, allow_nil: true
end
