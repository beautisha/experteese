class SessionsController < ApplicationController
  def new
  end
  def create
    unless params[:session].blank?
      user = User.find_by(email: params[:session][:email].downcase)
      if user && user.authenticate(params[:session][:password])
        # Sign the user in and redirect to the user's show page.
        log_in user
        redirect_to user  # goto work place
      else
        flash.now[:danger] = 'Login failed. Invalid email/password combination. Repeat'
        render 'new'
      end
    end

  end
  def destroy
    log_out
    redirect_to root_url
  end
end
