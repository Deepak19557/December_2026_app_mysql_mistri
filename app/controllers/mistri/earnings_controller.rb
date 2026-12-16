module Mistri
  class EarningsController < ApplicationController
    before_action :require_mistri

    def index
      @balance = Current.user.wallet_balance
      @total_earned = Current.user.wallet_transactions.where(kind: %w[earning bonus]).sum(:amount)
      @total_withdrawn = Current.user.wallet_transactions.where(kind: "withdrawal").sum(:amount).abs
      @transactions = Current.user.wallet_transactions.includes(:booking).order(created_at: :desc)
    end

    def withdraw
      amount = params[:amount].to_i
      if amount <= 0
        redirect_to mistri_earnings_path, alert: "Please enter a valid withdrawal amount."
        return
      end

      if amount > Current.user.wallet_balance
        redirect_to mistri_earnings_path, alert: "Insufficient wallet balance."
        return
      end

      Current.user.wallet_transactions.create!(
        amount: -amount,
        kind: "withdrawal",
        description: "Payout requested to bank/UPI"
      )
      redirect_to mistri_earnings_path, notice: "Withdrawal of ₹#{amount} initiated!"
    end
  end
end
