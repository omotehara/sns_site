
class PostsController < ApplicationController
  before_action :check_login
  before_action :set_post, only: %i[show destroy]

  def index
    @posts = Post.all.order(created_at: :desc)
  end

  def show
  end

  def new
    @post = Post.new
  end

  def create
    @post = current_user.posts.build(post_params)

    if @post.save
      redirect_to posts_path, notice: "投稿しました！"
    else
      render :new, status: :unprocessable_entity
    end
  end

def destroy
  if @post.user == current_user
    @post.destroy
    redirect_to posts_path, notice: "投稿を削除しました！"
  else
    redirect_to posts_path, alert: "削除できません。"
  end
end

  private

  def check_login
    redirect_to root_path unless user_signed_in?
  end

  def set_post
    @post = Post.find(params[:id])
  end

  def post_params
    params.require(:post).permit(:title, :comment)
  end
end
