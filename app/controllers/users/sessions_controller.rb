class Users::SessionsController < Devise::SessionsController
  respond_to :json

  def create
    self.resource = warden.authenticate!(auth_options)

    render json: {
      message: "Logged in successfully"
    }, status: :ok
  end

  
end
