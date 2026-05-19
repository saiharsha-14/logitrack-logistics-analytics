class SessionsController < ApplicationController
  layout "login"

  skip_before_action :require_login, only: [:new, :create]

  def new
  end

  def create
    email = params[:email].to_s.strip.downcase
    password = params[:password].to_s

    user = User.find_by(email: email)

    if user&.authenticate(password)
      session[:user_id] = user.id
      redirect_to root_path, notice: "Logged in successfully."
    else
      flash.now[:alert] = "Invalid email or password."
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    reset_session
    redirect_to login_path, notice: "Logged out successfully."
  end
end