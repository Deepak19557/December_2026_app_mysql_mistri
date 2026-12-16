class PagesController < ApplicationController
  def about
    @categories_count = Category.count
    @mistris_count = User.mistris.count
    @completed_jobs_count = Booking.where(status: "completed").count
  end

  def how_it_works
  end

  def show
    @slug = params[:slug]
    unless %w[terms-of-service privacy-policy].include?(@slug)
      redirect_to root_path, alert: "Page not found."
    end
  end
end
