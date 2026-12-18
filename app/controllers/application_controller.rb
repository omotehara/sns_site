
class ApplicationController < ActionController::Base
  # モダンなブラウザのみ許可
  allow_browser versions: :modern

  # Importmapの変更を検知
  stale_when_importmap_changes

  # Deviseの追加情報を許可する
  before_action :configure_permitted_parameters, if: :devise_controller?

  protected

  # 新規登録・アカウント編集で使える項目
def configure_permitted_parameters
  devise_parameter_sanitizer.permit(:sign_up, keys: [:name, :email, :content])
  devise_parameter_sanitizer.permit(:account_update, keys: [:name, :email, :content])
end

  # ログイン後の移動先
  def after_sign_in_path_for(resource)
    mypages_show_path
  end

  # ログアウト後の移動先
  def after_sign_out_path_for(resource_name)
    root_path
  end
end
