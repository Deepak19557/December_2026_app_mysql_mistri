class ReviewsController < ApplicationController
  before_action :require_authentication

  def create
    @booking = Booking.find(params[:booking_id])
    unless @booking.customer_id == Current.user.id && @booking.reviewable?
      redirect_to @booking, alert: "You can only review a completed booking once."
      return
    end

    @review = @booking.build_review(review_params)
    @review.customer = Current.user
    @review.mistri = @booking.mistri

    if @review.save
      redirect_to @booking, notice: "Thank you for rating #{@booking.mistri.name}!"
    else
      redirect_to @booking, alert: @review.errors.full_messages.to_sentence
    end
  end

  private

  def review_params
    params.require(:review).permit(:rating, :comment)
  end
end
