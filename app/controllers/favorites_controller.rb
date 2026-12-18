
class FavoritesController < ApplicationController
  before_action :check_login

  def create
    @favorite = current_user.favorites.find_or_create_by(post_id: params[:post_id])

    redirect_to post_path(params[:post_id])
  end

  def destroy
    @favorite = current_user.favorites.find(params[:id])
    post = @favorite.post

    @favorite.destroy

    redirect_to post_path(post)
  end

  private

  def check_login
    redirect_to root_path unless user_signed_in?
  end
end
