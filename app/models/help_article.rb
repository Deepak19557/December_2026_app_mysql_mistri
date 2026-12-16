class HelpArticle < ApplicationRecord
  validates :category_slug, :category_name, :slug, :title, :body, presence: true
  validates :slug, uniqueness: true

  scope :ordered, -> { order(:position, :id) }
  scope :popular, -> { where(popular: true).ordered }

  def display_title(locale = I18n.locale)
    locale.to_s == "hi" && title_hi.present? ? title_hi : title
  end

  def display_body(locale = I18n.locale)
    locale.to_s == "hi" && body_hi.present? ? body_hi : body
  end

  def display_category_name(locale = I18n.locale)
    locale.to_s == "hi" && category_name_hi.present? ? category_name_hi : category_name
  end
end
