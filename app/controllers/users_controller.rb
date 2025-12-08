class UsersController < ApplicationController
  def show
    # prefer current_user if available (Devise); otherwise find by params[:id] or use first user as fallback
    @user = respond_to?(:current_user) && current_user ? current_user : (params[:id] ? User.find_by(id: params[:id]) : User.first)
    @user ||= User.first
    @interests = Interest.all
  end
end
