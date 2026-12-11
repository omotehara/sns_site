
class MypagesController < ApplicationController
  # ログインしていないユーザーはログイン画面へ
  before_action :authenticate_user!

  def show
    @user = current_user
  end

  def edit
    @user = current_user
  end

  def update
    @user = current_user

    if @user.update(mypage_params)
      redirect_to mypages_show_path, notice: "プロフィールを更新しました！"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def mypage_params
    params.require(:user).permit(:name, :content)
  end
end
