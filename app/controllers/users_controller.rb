class UsersController < ApplicationController
  def show
    @user = User.find(params[:id])
    @interests = Interest.all
  end
end
