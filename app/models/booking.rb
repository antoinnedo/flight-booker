class Booking < ApplicationRecord
  belongs_to :flight
  has_many :passengers, dependent: :destroy

  # Key method for handling nested forms
  accepts_nested_attributes_for :passengers
end
