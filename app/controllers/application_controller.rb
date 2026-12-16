class ApplicationController < ActionController::Base
  before_action :resume_session
  before_action :set_locale

  helper_method :authenticated?

  private

  def authenticated?
    Current.user.present?
  end

  def resume_session
    Current.session ||= find_session_by_cookie
  end

  def find_session_by_cookie
    Session.find_by(id: cookies.signed[:session_id]) if cookies.signed[:session_id]
  end

  def require_authentication
    return if Current.user

    session[:return_to_after_authenticating] = request.fullpath if request.get?
    redirect_to new_session_path, alert: "Please sign in to continue."
  end

  def require_mistri
    require_authentication
    return if performed?
    return if Current.user&.mistri?

    redirect_to root_path, alert: "This area is available only for registered Mistri accounts."
  end

  def start_new_session_for(user, remember_me: false)
    user.sessions.create!(user_agent: request.user_agent, ip_address: request.remote_ip).tap do |user_session|
      Current.session = user_session
      cookie_options = { value: user_session.id, httponly: true, same_site: :lax }
      cookie_options[:expires] = 30.days.from_now if remember_me
      cookies.signed[:session_id] = cookie_options
    end
  end

  def terminate_session
    Current.session&.destroy
    cookies.delete(:session_id)
    Current.session = nil
  end

  def set_locale
    if params[:locale].present? && %w[en hi].include?(params[:locale])
      session[:locale] = params[:locale]
    end
    I18n.locale = session[:locale]&.to_sym || I18n.default_locale
  end

  def after_authentication_url
    session.delete(:return_to_after_authenticating) ||
      (Current.user&.mistri? ? mistri_dashboard_path : bookings_path)
  end
end
