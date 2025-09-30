class UsersController < ApplicationController
before_action :authenticate_user!


  def index
    @users = User.all
    @user = current_user
    @book = Book.new
  end
  
  def show
    unless current_user
      redirect_to root_path and return
    end

    @user= User.find(params[:id])
    @books = @user.books
    @book = Book.new
  end

  def edit
    @user = User.find(params[:id])
    unless @user == current_user
      redirect_to user_path(current_user)
    end
  end

  def update
    @user = User.find(params[:id])
    if @user.update(user_params)
      flash[:notice] = "You have updated user successfully."
      redirect_to user_path(@user)
    else
      flash.now[:alert] = "error Failed to update user information."
      render :edit
    end
  end

  private
  def user_params
  params.require(:user).permit(:name, :introduction, :profile_image)
  end

end
