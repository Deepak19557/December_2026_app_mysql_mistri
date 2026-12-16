class Contact < ApplicationRecord
  TOPICS = [
    "A booking or quote",
    "Payment or price",
    "My account or sign-in",
    "Joining or working as a mistri",
    "Report a problem or safety concern",
    "Feedback or a suggestion",
    "Something else"
  ].freeze

  validates :name, presence: true
  validates :email, presence: true, format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :subject, presence: true
  validates :message, presence: true
end
