class CategoriesController < ApplicationController
  def index
    @categories = Category.ordered
  end

  def show
    @category = Category.find(params[:id])
    @mistris = @category.mistris.includes(:received_reviews).order(verified: :desc, experience_years: :desc)
    @reviews_count = Review.where(mistri_id: @category.mistris.select(:id)).count
    @avg_rating = Review.where(mistri_id: @category.mistris.select(:id)).average(:rating)&.round(1)
  end
end
