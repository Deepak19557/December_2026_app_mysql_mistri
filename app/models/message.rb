class Message < ApplicationRecord
  belongs_to :booking
  belongs_to :sender, class_name: "User"

  validates :body, presence: true, length: { maximum: 1000 }
end
