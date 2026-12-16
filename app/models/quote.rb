class Quote < ApplicationRecord
  STATUSES = %w[pending accepted rejected withdrawn].freeze
  RATE_TYPES = %w[fixed per_day].freeze

  belongs_to :booking
  belongs_to :mistri, class_name: "User"

  validates :amount, presence: true, numericality: { greater_than: 0 }
  validates :estimated_days, numericality: { greater_than: 0 }
  validates :rate_type, inclusion: { in: RATE_TYPES }
  validates :status, inclusion: { in: STATUSES }
  validates :mistri_id, uniqueness: { scope: :booking_id, message: "has already sent a quote for this booking" }

  after_create :mark_booking_quoted

  private

  def mark_booking_quoted
    booking.update!(status: "quoted") if booking.status == "open"
  end
end
