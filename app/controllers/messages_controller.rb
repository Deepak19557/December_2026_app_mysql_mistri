class MessagesController < ApplicationController
  before_action :require_authentication

  def create
    @booking = Booking.find(params[:booking_id])
    unless @booking.participant?(Current.user) || (Current.user.mistri? && @booking.category_id == Current.user.category_id)
      redirect_to bookings_path, alert: "Unauthorized."
      return
    end

    @message = @booking.messages.build(message_params)
    @message.sender = Current.user

    if @message.save
      redirect_to @booking, notice: "Message sent."
    else
      redirect_to @booking, alert: @message.errors.full_messages.to_sentence
    end
  end

  private

  def message_params
    params.require(:message).permit(:body)
  end
end
