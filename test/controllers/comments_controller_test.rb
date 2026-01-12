require "test_helper"

class CommentsControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  setup do
    @user = users(:one)
    @interest = interests(:one)
    @comment = comments(:one)
    sign_in @user
  end

  test "should flag comment" do
    assert_not @comment.flagged?

    post flag_interest_comment_path(@interest, @comment)

    @comment.reload
    assert @comment.flagged?
    assert_redirected_to @interest
  end
  test "should destroy comment by owner" do
    assert_difference('Comment.count', -1) do
      delete destroy_interest_comment_path(@interest, @comment)
    end
    assert_redirected_to @interest
  end
end
