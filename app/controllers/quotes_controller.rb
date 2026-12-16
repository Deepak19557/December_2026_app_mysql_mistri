class QuotesController < ApplicationController
  before_action :require_mistri

  def create
    @booking = Booking.find(params[:booking_id])
    unless %w[open quoted].include?(@booking.status)
      redirect_to @booking, alert: "This booking is no longer accepting quotes."
      return
    end

    @quote = @booking.quotes.build(quote_params)
    @quote.mistri = Current.user

    if @quote.save
      redirect_to @booking, notice: "Your quote of ₹#{@quote.amount} has been sent to the customer!"
    else
      redirect_to @booking, alert: @quote.errors.full_messages.to_sentence
    end
  end

  private

  def quote_params
    params.require(:quote).permit(:amount, :rate_type, :estimated_days, :message)
  end
end
