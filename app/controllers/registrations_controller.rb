class RegistrationsController < ApplicationController
  def new
    role = %w[customer mistri].include?(params[:role]) ? params[:role] : "customer"
    @user = User.new(role: role, category_id: params[:category_id])
    @categories = Category.ordered
  end

  def create
    @user = User.new(registration_params)
    @categories = Category.ordered

    unless %w[customer mistri].include?(@user.role)
      @user.role = "customer"
    end

    if @user.save
      if @user.mistri?
        @user.wallet_transactions.create!(
          amount: 100,
          kind: "bonus",
          description: "Welcome bonus for joining MistriApp"
        )
      end
      start_new_session_for(@user)
      redirect_to after_authentication_url, notice: "Welcome to MistriApp, #{@user.name}!"
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def registration_params
    params.require(:user).permit(
      :name, :phone, :email_address, :address, :city, :role, :category_id,
      :experience_years, :daily_rate, :rate_unit, :bio, :skills,
      :password, :password_confirmation, :terms_accepted
    )
  end
end
