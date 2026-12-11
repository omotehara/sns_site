
Rails.application.routes.draw do
  # Deviseのログイン・新規登録
  devise_for :users

  # トップページ（ログイン画面）
  devise_scope :user do
    root to: "devise/sessions#new"
  end

  # マイページ
  get "mypages/show", to: "mypages#show", as: :mypages_show
  get "mypages/edit", to: "mypages#edit", as: :mypages_edit
  patch "mypages/update", to: "mypages#update", as: :mypages_update

  # 投稿・お気に入り
  resources :posts
  resources :favorites

  # ヘルスチェック
  get "up" => "rails/health#show", as: :rails_health_check
end
