class UsersController < ApplicationController
  before_action :set_user, only: %i[edit update destroy]

  def index
    @users = User.all
  end

  def new
    @user = User.new
  end

  def create
    @user = User.new(user_params)
    @user.pass = BCrypt::Password.create(params[:user][:pass]) if params[:user][:pass].present?

    if @user.save
      redirect_to users_path, notice: "ユーザーを作成しました"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit; end

  def update
    @user.pass = BCrypt::Password.create(params[:user][:pass]) if params[:user][:pass].present?

    if @user.update(user_params.except(:pass)) # passは上で別処理
      redirect_to users_path, notice: "ユーザーを更新しました"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @user.destroy
    redirect_to users_path, notice: "ユーザーを削除しました"
  end

  private

  def set_user
    @user = User.find(params[:id])
  end

  def user_params
    params.require(:user).permit(:uid, :pass)
  end
end