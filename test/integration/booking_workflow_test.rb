require "test_helper"

class BookingWorkflowTest < ActionDispatch::IntegrationTest
  setup do
    @electrician = Category.create!(
      name: "Electrician",
      slug: "electrician",
      tagline: "Electrical services.",
      accent_color: "#3b82f6",
      illustration_key: "electrician",
      position: 1
    )
    @customer = User.create!(
      name: "Rahul",
      email_address: "rahul_flow@example.com",
      password: "password123",
      password_confirmation: "password123",
      role: "customer",
      address: "Vijay Nagar",
      city: "Indore",
      terms_accepted: true
    )
    @mistri = User.create!(
      name: "Dinesh",
      email_address: "dinesh_flow@example.com",
      password: "password123",
      password_confirmation: "password123",
      role: "mistri",
      category: @electrician,
      experience_years: 8,
      daily_rate: 400,
      verified: true,
      terms_accepted: true
    )
  end

  test "sign up as customer and mistri" do
    assert_difference -> { User.count }, 1 do
      post sign_up_path, params: {
        user: {
          role: "mistri",
          category_id: @electrician.id,
          name: "Karan Mistri",
          phone: "9999988888",
          email_address: "karan@example.com",
          city: "Indore",
          address: "Palasia",
          experience_years: 4,
          daily_rate: 500,
          password: "password123",
          password_confirmation: "password123",
          terms_accepted: "1"
        }
      }
    end
    assert_redirected_to mistri_dashboard_path
    follow_redirect!
    assert_response :success
    assert_includes response.body, "Mistri Portal"
  end

  test "complete booking, quote, hire, start, finish, wallet credit, chat, and review flow" do
    # 1. Customer signs in and creates booking
    post session_path, params: { email_address: @customer.email_address, password: "password123" }
    assert_redirected_to bookings_path

    assert_difference -> { Booking.count }, 1 do
      post category_bookings_path(@electrician), params: {
        booking: {
          title: "Switchboard repair",
          description: "Main hall switchboard needs replacement",
          address: "42 Vijay Nagar",
          city: "Indore",
          phone: "9876543210",
          preferred_date: Date.tomorrow,
          preferred_slot: Booking::TIME_SLOTS.first,
          budget: 600
        }
      }
    end
    booking = Booking.last
    assert_redirected_to booking_path(booking)
    assert_equal "open", booking.status

    # Customer sends chat message
    assert_difference -> { Message.count }, 1 do
      post booking_messages_path(booking), params: { message: { body: "Please come around 10 AM." } }
    end
    delete session_path

    # 2. Mistri signs in, views dashboard, submits quote
    post session_path, params: { email_address: @mistri.email_address, password: "password123" }
    get mistri_dashboard_path
    assert_response :success
    assert_includes response.body, "Switchboard repair"

    assert_difference -> { Quote.count }, 1 do
      post booking_quotes_path(booking), params: {
        quote: { amount: 550, rate_type: "fixed", estimated_days: 1, message: "Will replace with modular plate." }
      }
    end
    quote = Quote.last
    assert_equal "quoted", booking.reload.status
    delete session_path

    # 3. Customer hires mistri
    post session_path, params: { email_address: @customer.email_address, password: "password123" }
    patch hire_booking_path(booking, quote_id: quote.id)
    assert_redirected_to booking_path(booking)
    assert_equal "hired", booking.reload.status
    assert_equal @mistri.id, booking.mistri_id
    assert_equal 550, booking.agreed_price
    delete session_path

    # 4. Mistri starts work
    post session_path, params: { email_address: @mistri.email_address, password: "password123" }
    patch start_work_booking_path(booking)
    assert_equal "in_progress", booking.reload.status
    delete session_path

    # 5. Customer marks complete and leaves 5-star review
    post session_path, params: { email_address: @customer.email_address, password: "password123" }
    patch complete_booking_path(booking)
    assert_equal "completed", booking.reload.status
    assert_equal 550, @mistri.reload.wallet_balance

    assert_difference -> { Review.count }, 1 do
      post booking_reviews_path(booking), params: {
        review: { rating: 5, comment: "Excellent and fast work!" }
      }
    end
    assert_equal 5.0, @mistri.average_rating
    delete session_path

    # 6. Mistri checks earnings and withdraws
    post session_path, params: { email_address: @mistri.email_address, password: "password123" }
    get mistri_earnings_path
    assert_response :success
    assert_includes response.body, "550"

    post mistri_withdraw_earnings_path, params: { amount: 200 }
    assert_redirected_to mistri_earnings_path
    assert_equal 350, @mistri.reload.wallet_balance
  end
end
