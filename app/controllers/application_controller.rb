class ApplicationController < ActionController::Base
  include Pagy::Backend
  include LcarsHelper

  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  # LCARS-specific flash helpers
  def lcars_notice(msg) = flash[:notice] = msg
  def lcars_alert(msg)  = flash[:alert]  = msg
end
