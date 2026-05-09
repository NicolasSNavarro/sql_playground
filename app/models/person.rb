class Person < ApplicationRecord
  validates :name, :surname, presence: true
end
