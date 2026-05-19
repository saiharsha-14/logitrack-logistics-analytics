class ApplicationController < ActionController::Base
  before_action :require_login

  helper_method :current_user

  private

  def current_user
    @current_user ||= User.find_by(id: session[:user_id])
  end

  def require_login
    redirect_to login_path, alert: "Please login first." unless current_user
  end

  def require_admin
    redirect_to root_path, alert: "Admin access required." unless current_user&.admin?
  end

  def require_admin_or_manager
    unless current_user&.admin? || current_user&.warehouse_manager?
      redirect_to root_path, alert: "Access denied."
    end
  end
end