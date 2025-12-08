class UserInterestsController < ApplicationController
  before_action :set_user

  def create
    @interest = Interest.find(params[:interest_id])
    unless @user.interests.exists?(@interest.id)
      @user.interests << @interest
    end
    render partial: "user_interests/interest_list", locals: { user: @user }
  end

  def destroy
    @interest = Interest.find(params[:interest_id])
    @user.interests.destroy(@interest)
    render partial: "user_interests/interest_list", locals: { user: @user }
  end

  private

  def set_user
    @user = respond_to?(:current_user) && current_user ? current_user : (params[:user_id] ? User.find_by(id: params[:user_id]) : User.first)
    @user ||= User.first
  end
end
