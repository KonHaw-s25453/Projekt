require "test_helper"

class UserInterestsControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  setup do
    @user = users(:one)
  end

  test "should get create" do
    sign_in @user
    post create_user_interest_path(interests(:one).id)
    assert_response :success
  end

  test "should get destroy" do
    sign_in @user
    delete destroy_user_interest_path(interests(:one).id)
    assert_response :success
  end
end
