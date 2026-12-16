module Mistri
  class DashboardController < ApplicationController
    before_action :require_mistri

    def index
      @open_bookings = Booking.open_for_quotes
                              .where(category_id: Current.user.category_id)
                              .includes(:customer, :category, :quotes)
                              .recent
      @my_quotes = Current.user.quotes.includes(booking: %i[customer category]).order(created_at: :desc)
      @active_jobs = Current.user.mistri_bookings.where(status: %w[hired in_progress]).includes(:customer, :category).recent
      @completed_jobs = Current.user.mistri_bookings.where(status: "completed").includes(:customer, :category, :review).recent
    end

    def toggle_availability
      Current.user.update!(available: !Current.user.available?)
      redirect_to mistri_dashboard_path, notice: "Availability updated to #{Current.user.available? ? 'Available Now' : 'Busy / Offline'}."
    end
  end
end
