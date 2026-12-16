class HomeController < ApplicationController
  def index
    @categories = Category.ordered
    @top_mistris = User.mistris.includes(:category, :received_reviews)
                       .order(verified: :desc, experience_years: :desc, id: :desc)
                       .limit(5)
  end

  def search
    q = params[:query].to_s.strip
    categories_scope = Category.ordered
    mistris_scope = User.mistris.includes(:category, :received_reviews)

    if q.present?
      like = "%#{ActiveRecord::Base.sanitize_sql_like(q)}%"
      categories_scope = categories_scope.where("name LIKE ? OR tagline LIKE ? OR skills_list LIKE ?", like, like, like)
      mistris_scope = mistris_scope.left_joins(:category).where(
        "users.name LIKE ? OR users.skills LIKE ? OR categories.name LIKE ? OR users.city LIKE ?",
        like, like, like, like
      )
    end

    render json: {
      categories: categories_scope.limit(5).map do |cat|
        {
          id: cat.id,
          name: cat.display_name,
          mistris_count: cat.available_mistris_count,
          booking_url: new_category_booking_path(cat)
        }
      end,
      mistris: mistris_scope.limit(5).map do |m|
        {
          id: m.id,
          name: m.name,
          verified: m.verified,
          category_name: m.category&.display_name || "Mistri",
          experience_years: m.experience_years,
          formatted_rate: m.formatted_rate,
          profile_url: mistri_mistri_path(m)
        }
      end
    }
  end
end
