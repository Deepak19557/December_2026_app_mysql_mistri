class User < ApplicationRecord
  ROLES = %w[customer mistri admin].freeze
  RATE_UNITS = %w[visit day sqft].freeze

  has_secure_password

  belongs_to :category, optional: true
  has_many :sessions, dependent: :destroy
  has_many :customer_bookings, class_name: "Booking", foreign_key: :customer_id, dependent: :destroy
  has_many :mistri_bookings, class_name: "Booking", foreign_key: :mistri_id, dependent: :nullify
  has_many :quotes, foreign_key: :mistri_id, dependent: :destroy
  has_many :received_reviews, class_name: "Review", foreign_key: :mistri_id, dependent: :destroy
  has_many :given_reviews, class_name: "Review", foreign_key: :customer_id, dependent: :destroy
  has_many :messages, foreign_key: :sender_id, dependent: :destroy
  has_many :wallet_transactions, dependent: :destroy

  normalizes :email_address, with: ->(e) { e.strip.downcase }

  validates :name, presence: true
  validates :email_address, presence: true, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :role, inclusion: { in: ROLES }
  validates :rate_unit, inclusion: { in: RATE_UNITS }
  validates :category, presence: { message: "must be selected when joining as a Mistri" }, if: :mistri?
  validates :terms_accepted, acceptance: { accept: true }, on: :create

  before_create :assign_referral_code

  scope :mistris, -> { where(role: "mistri") }
  scope :customers, -> { where(role: "customer") }
  scope :verified_only, -> { where(verified: true) }
  scope :available_only, -> { where(available: true) }

  def mistri?
    role == "mistri"
  end

  def customer?
    role == "customer"
  end

  def admin?
    role == "admin"
  end

  def skills_array
    if skills.present?
      skills.split(",").map(&:strip).reject(&:blank?)
    elsif category.present?
      category.skills_array
    else
      []
    end
  end

  def average_rating
    return nil if received_reviews.empty?

    received_reviews.average(:rating).to_f.round(1)
  end

  def reviews_count
    received_reviews.count
  end

  def wallet_balance
    wallet_transactions.sum(:amount)
  end

  def formatted_rate
    return nil if daily_rate.blank? || daily_rate <= 0

    suffix = case rate_unit
             when "day" then "/day"
             when "sqft" then "/sq ft"
             else ""
             end
    "₹#{ActiveSupport::NumberHelper.number_to_delimited(daily_rate)}#{suffix}"
  end

  def initials
    name.to_s.split.first(2).map { |w| w[0]&.upcase }.join.presence || "M"
  end

  private

  def assign_referral_code
    return if referral_code.present?

    loop do
      candidate = "MB#{SecureRandom.alphanumeric(6).upcase}"
      unless User.exists?(referral_code: candidate)
        self.referral_code = candidate
        break
      end
    end
  end
end
