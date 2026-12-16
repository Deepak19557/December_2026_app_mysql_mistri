class ContactsController < ApplicationController
  def new
    @contact = Contact.new(email: params[:email])
  end

  def create
    @contact = Contact.new(contact_params)
    if @contact.save
      redirect_to new_contact_path, notice: "Thank you! Your message has been received. Our support team will reply within one working day."
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def contact_params
    params.require(:contact).permit(:name, :email, :subject, :message)
  end
end
