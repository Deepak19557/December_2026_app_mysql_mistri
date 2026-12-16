class BookingsController < ApplicationController
  before_action :require_authentication
  before_action :set_booking, only: %i[show hire start_work complete cancel]

  def index
    @bookings = if Current.user.mistri?
                  Current.user.mistri_bookings.includes(:category, :customer, :quotes, :review).recent
                else
                  Current.user.customer_bookings.includes(:category, :mistri, :quotes, :review).recent
                end
  end

  def show
    unless @booking.participant?(Current.user) || (Current.user.mistri? && @booking.category_id == Current.user.category_id)
      redirect_to bookings_path, alert: "You don't have access to that booking."
      return
    end
    @quotes = @booking.quotes.includes(:mistri).order(created_at: :desc)
    @messages = @booking.messages.includes(:sender)
    @new_quote = Quote.new(amount: Current.user.daily_rate || 500)
    @new_message = Message.new
    @new_review = Review.new(rating: 5)
  end

  def new
    @category = Category.find(params[:category_id])
    @mistri = User.mistris.find_by(id: params[:mistri_id]) if params[:mistri_id].present?
    @booking = Booking.new(
      category: @category,
      mistri: @mistri,
      address: Current.user.address,
      city: Current.user.city,
      phone: Current.user.phone,
      preferred_date: Date.tomorrow
    )
  end

  def create
    @category = Category.find(params[:category_id])
    @booking = Current.user.customer_bookings.build(booking_params)
    @booking.category = @category
    @mistri = User.mistris.find_by(id: params[:booking][:mistri_id]) if params[:booking][:mistri_id].present?
    @booking.mistri = @mistri

    if @booking.save
      redirect_to @booking, notice: "Booking #{@booking.booking_code} created! Local mistris can now send you quotes."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def hire
    unless @booking.customer_id == Current.user.id
      redirect_to @booking, alert: "Only the customer can hire a mistri."
      return
    end

    quote = @booking.quotes.find(params[:quote_id])
    @booking.accept_quote!(quote)
    redirect_to @booking, notice: "#{quote.mistri.name} has been hired at ₹#{quote.amount}!"
  end

  def start_work
    unless @booking.mistri_id == Current.user.id
      redirect_to @booking, alert: "Only the hired mistri can mark work started."
      return
    end

    @booking.mark_in_progress!
    redirect_to @booking, notice: "Booking marked as In Progress."
  end

  def complete
    unless @booking.customer_id == Current.user.id
      redirect_to @booking, alert: "Only the customer can mark work as finished."
      return
    end

    if @booking.completable?
      @booking.mark_completed!
      redirect_to @booking, notice: "Work marked finished! Please leave a rating for #{@booking.mistri&.name}."
    else
      redirect_to @booking, alert: "This booking cannot be completed in its current state."
    end
  end

  def cancel
    unless @booking.customer_id == Current.user.id
      redirect_to @booking, alert: "Only the customer can cancel this booking."
      return
    end

    if @booking.cancellable?
      @booking.cancel!
      redirect_to @booking, notice: "Booking cancelled."
    else
      redirect_to @booking, alert: "Cannot cancel a booking that is already #{@booking.status.humanize}."
    end
  end

  private

  def set_booking
    @booking = Booking.includes(:category, :customer, :mistri).find(params[:id])
  end

  def booking_params
    params.require(:booking).permit(:title, :description, :address, :city, :phone, :preferred_date, :preferred_slot, :budget, :photo)
  end
end
