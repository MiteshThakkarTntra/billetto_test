require "clerk/authenticatable"

class ApplicationController < ActionController::Base
  before_action :check_user
  include Clerk::Authenticatable

  allow_browser versions: :modern

  def check_user
    unless action_name.eql?("index")
      redirect_to Rails.application.credentials.dig(:clerk, :sign_in_url), allow_other_host: true
    end
  end

  private
    def command_bus
      Rails.configuration.command_bus
    end
end
