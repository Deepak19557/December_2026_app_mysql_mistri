class Category < ApplicationRecord
  has_many :mistris, -> { where(role: "mistri") }, class_name: "User", dependent: :nullify
  has_many :bookings, dependent: :restrict_with_error

  validates :name, presence: true, uniqueness: true
  validates :slug, presence: true, uniqueness: true
  validates :tagline, presence: true

  scope :ordered, -> { order(:position, :id) }

  def skills_array
    return [] if skills_list.blank?

    skills_list.split(",").map(&:strip).reject(&:blank?)
  end

  def display_name(locale = I18n.locale)
    locale.to_s == "hi" && name_hi.present? ? name_hi : name
  end

  def display_tagline(locale = I18n.locale)
    locale.to_s == "hi" && tagline_hi.present? ? tagline_hi : tagline
  end

  def display_description(locale = I18n.locale)
    locale.to_s == "hi" && description_hi.present? ? description_hi : description
  end

  def available_mistris_count
    mistris.where(available: true).count
  end
end
