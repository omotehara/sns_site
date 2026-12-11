
class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  # Changes to the importmap will invalidate the etag for responses
  stale_when_importmap_changes

  # Deviseで追加のユーザー情報を登録・編集できるようにする
  before_action :configure_permitted_parameters, if: :devise_controller?

  protected

  def configure_permitted_parameters
    devise_parameter_sanitizer.permit(:sign_up, keys: [:name, :content])
    devise_parameter_sanitizer.permit(:account_update, keys: [:name, :content])
  end
end
