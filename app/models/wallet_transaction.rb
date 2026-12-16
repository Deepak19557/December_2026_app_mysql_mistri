class WalletTransaction < ApplicationRecord
  KINDS = %w[earning bonus withdrawal].freeze

  belongs_to :user
  belongs_to :booking, optional: true

  validates :amount, presence: true, numericality: { other_than: 0 }
  validates :kind, inclusion: { in: KINDS }
end
