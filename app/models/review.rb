class Review < ApplicationRecord
  belongs_to :booking
  belongs_to :customer, class_name: "User"
  belongs_to :mistri, class_name: "User"

  validates :rating, presence: true, inclusion: { in: 1..5 }
  validates :booking_id, uniqueness: { message: "has already been reviewed" }
end
