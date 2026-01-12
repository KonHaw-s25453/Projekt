class InterestsController < ApplicationController
  before_action :authenticate_user!, only: [:new, :create]

  def index
    @interests = Interest.all
  end

  def show
    @interest = Interest.find(params[:id])
    @comments = if current_user&.moderator?
                  @interest.comments.includes(:user).order(:created_at)
                else
                  @interest.comments.approved.includes(:user).order(:created_at)
                end
    @comment = Comment.new
  end

  def new
    @interest = Interest.new
  end

  def create
    @interest = Interest.new(interest_params)
    if @interest.save
      current_user.interests << @interest
      redirect_to @interest, notice: "Zainteresowanie zostało utworzone."
    else
      render :new
    end
  end

  private

  def interest_params
    params.require(:interest).permit(:name, :description)
  end
end
