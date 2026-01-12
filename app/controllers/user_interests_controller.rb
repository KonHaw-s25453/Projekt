class UserInterestsController < ApplicationController
  # Wymaga uwierzytelnienia użytkownika przed każdą akcją
  before_action :authenticate_user!
  # Ustawia użytkownika na podstawie parametrów lub aktualnego użytkownika
  before_action :set_user

  # Dodaje zainteresowanie do listy użytkownika, jeśli jeszcze go nie ma
  def create
    @interest = Interest.find(params[:interest_id])
    unless @user.interests.exists?(@interest.id)
      @user.interests << @interest
    end
    # Aktualizuje Turbo Frame z nową listą zainteresowań
    render turbo_stream: turbo_stream.replace("user-#{@user.id}-interests", partial: "user_interests/interest_list", locals: { user: @user, frame_id: "user-#{@user.id}-interests" })
  end

  # Usuwa zainteresowanie z listy użytkownika
  def destroy
    @interest = Interest.find(params[:interest_id])
    @user.interests.destroy(@interest)
    # Aktualizuje Turbo Frame z nową listą zainteresowań
    render turbo_stream: turbo_stream.replace("user-#{@user.id}-interests", partial: "user_interests/interest_list", locals: { user: @user, frame_id: "user-#{@user.id}-interests" })
  end

  private

  # Metoda pomocnicza do ustawiania użytkownika
  def set_user
    @user = respond_to?(:current_user) && current_user ? current_user : (params[:user_id] ? User.find_by(id: params[:user_id]) : User.first)
    @user ||= User.first
  end
end
