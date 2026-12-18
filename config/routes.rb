
Rails.application.routes.draw do
  # トップページ
  root "homes#top"

  # Deviseのログイン・新規登録
  devise_for :users

  # マイページ
  get "mypages/show", to: "mypages#show", as: :mypages_show
  get "mypages/edit", to: "mypages#edit", as: :mypages_edit
  patch "mypages/update", to: "mypages#update", as: :mypages_update

  # 投稿・お気に入り
  resources :posts, only: [:index, :show, :new, :create, :destroy]
  resources :favorites, only: [:create, :destroy]

  # ヘルスチェック
  get "up" => "rails/health#show", as: :rails_health_check
end
