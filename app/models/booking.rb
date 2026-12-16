class Booking < ApplicationRecord
  STATUSES = %w[open quoted hired in_progress completed cancelled].freeze
  TIME_SLOTS = [
    "Morning (9 AM - 12 PM)",
    "Afternoon (12 PM - 4 PM)",
    "Evening (4 PM - 7 PM)"
  ].freeze

  belongs_to :customer, class_name: "User"
  belongs_to :category
  belongs_to :mistri, class_name: "User", optional: true
  has_many :quotes, dependent: :destroy
  has_many :messages, -> { order(:created_at) }, dependent: :destroy
  has_one :review, dependent: :destroy
  has_many :wallet_transactions, dependent: :nullify
  has_one_attached :photo

  validates :title, presence: true
  validates :description, presence: true
  validates :address, presence: true
  validates :preferred_date, presence: true
  validates :status, inclusion: { in: STATUSES }

  before_validation :assign_booking_code, on: :create

  scope :active, -> { where(status: %w[open quoted hired in_progress]) }
  scope :open_for_quotes, -> { where(status: %w[open quoted]) }
  scope :recent, -> { order(created_at: :desc) }

  def accept_quote!(quote)
    transaction do
      quote.update!(status: "accepted")
      quotes.where.not(id: quote.id).where(status: "pending").update_all(status: "rejected")
      update!(
        mistri: quote.mistri,
        agreed_price: quote.amount,
        status: "hired"
      )
    end
  end

  def mark_in_progress!
    update!(status: "in_progress")
  end

  def mark_completed!
    transaction do
      update!(status: "completed", completed_at: Time.current)
      if mistri.present? && agreed_price.to_i.positive?
        unless wallet_transactions.exists?(user: mistri, kind: "earning")
          wallet_transactions.create!(
            user: mistri,
            amount: agreed_price,
            kind: "earning",
            description: "Completed booking #{booking_code} (#{title})"
          )
        end
      end
    end
  end

  def cancel!
    update!(status: "cancelled")
  end

  def cancellable?
    %w[open quoted hired].include?(status)
  end

  def completable?
    %w[hired in_progress].include?(status)
  end

  def reviewable?
    status == "completed" && review.nil? && mistri.present?
  end

  def participant?(user)
    return false unless user

    user.id == customer_id || user.id == mistri_id || user.admin?
  end

  private

  def assign_booking_code
    return if booking_code.present?

    loop do
      candidate = "MB-#{Time.current.year}-#{SecureRandom.random_number(1000..9999)}"
      unless Booking.exists?(booking_code: candidate)
        self.booking_code = candidate
        break
      end
    end
  end
end
