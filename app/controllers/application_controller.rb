class ApplicationController < ActionController::API
  include Pundit::Authorization

  # Devise helper
  before_action :authenticate_user!

   def authenticate_user!
    Rails.logger.debug "AUTH HEADER: #{request.headers['Authorization']}"
    super
  end
  # Handle authorization errors
  rescue_from Pundit::NotAuthorizedError, with: :forbidden

  private

  def forbidden
    render json: { error: "Forbidden" }, status: :forbidden
  end



  before_action do
  Rails.logger.debug "AUTH HEADER: #{request.headers['Authorization']}"
end

end