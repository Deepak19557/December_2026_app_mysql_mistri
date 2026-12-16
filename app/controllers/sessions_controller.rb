class SessionsController < ApplicationController
  def new
  end

  def create
    user = User.authenticate_by(email_address: params[:email_address], password: params[:password])
    if user
      start_new_session_for(user, remember_me: params[:remember_me] == "1")
      redirect_to after_authentication_url, notice: "Welcome back, #{user.name}!"
    else
      flash.now[:alert] = "Invalid email address or password."
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    terminate_session
    redirect_to root_path, notice: "You have been signed out."
  end
end
