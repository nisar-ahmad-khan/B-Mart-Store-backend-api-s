# app/lib/custom_failure.rb
class CustomFailure < Devise::FailureApp
  def respond
    json_api_error
  end

  private

  def json_api_error
    self.status = 401
    self.content_type = 'application/json'
    self.response_body = { error: 'Unauthorized' }.to_json
  end
end
