class CommentsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_interest before_action :set_comment, only: [:flag, :approve, :reject, :submit_for_moderation, :destroy]
  before_action :authorize_comment_owner, only: [:destroy]

  def create
    @comment = @interest.comments.build(comment_params)
    @comment.user = current_user
    if @comment.save
      redirect_to @interest, notice: 'Komentarz dodany.'
    else
      redirect_to @interest, alert: 'Błąd podczas dodawania komentarza.'
    end
  end

  def flag
    @comment.flag!
    redirect_to @interest, notice: 'Komentarz zgłoszony.'
  end

  def approve
    if current_user.moderator?
      @comment.approve!(current_user)
      redirect_to @interest, notice: 'Komentarz zatwierdzony.'
    else
      redirect_to @interest, alert: 'Brak uprawnień.'
    end
  end

  def reject
    if current_user.moderator?
      @comment.reject!(current_user)
      redirect_to @interest, notice: 'Komentarz odrzucony.'
    else
      redirect_to @interest, alert: 'Brak uprawnień.'
    end
  end

  def submit_for_moderation
    @comment.update(moderation_status: 'pending')
    redirect_to @interest, notice: 'Komentarz wysłany do moderacji.'
  end

  def destroy
    @comment.destroy
    redirect_to @interest, notice: 'Komentarz usunięty.'
  end

  private

  def set_interest
    @interest = Interest.find(params[:interest_id])
  end

  def set_comment
    @comment = @interest.comments.find(params[:id])
  end

  def authorize_comment_owner
    redirect_to @interest, alert: 'Nie masz uprawnień do usunięcia tego komentarza.' unless @comment.user == current_user
  end

  def comment_params
    params.require(:comment).permit(:body)
  end
end
