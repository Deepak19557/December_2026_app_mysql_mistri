module Mistri
  class MistrisController < ApplicationController
    def index
      @categories = Category.ordered
      scope = User.mistris.includes(:category, :received_reviews)

      if params[:query].present?
        like = "%#{ActiveRecord::Base.sanitize_sql_like(params[:query].strip)}%"
        scope = scope.left_joins(:category).where(
          "users.name LIKE ? OR users.skills LIKE ? OR users.bio LIKE ? OR categories.name LIKE ?",
          like, like, like, like
        )
      end

      if params[:category_id].present?
        scope = scope.where(category_id: params[:category_id])
      end

      if params[:location].present?
        loc = "%#{ActiveRecord::Base.sanitize_sql_like(params[:location].strip)}%"
        scope = scope.where("users.city LIKE ? OR users.address LIKE ?", loc, loc)
      end

      if params[:verified] == "1"
        scope = scope.verified_only
      end

      scope = case params[:sort]
              when "rate_asc"
                scope.order(Arel.sql("COALESCE(daily_rate, 999999) ASC"))
              when "rate_desc"
                scope.order(Arel.sql("COALESCE(daily_rate, 0) DESC"))
              when "experience"
                scope.order(experience_years: :desc)
              else
                scope.order(verified: :desc, created_at: :desc)
              end

      @mistris = scope
    end

    def show
      @mistri = User.mistris.includes(:category, received_reviews: :customer).find(params[:id])
      @reviews = @mistri.received_reviews.order(created_at: :desc)
      @completed_count = @mistri.mistri_bookings.where(status: "completed").count
    end
  end
end
