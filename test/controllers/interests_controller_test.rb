require "test_helper"

class InterestsControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  test "should get index" do
    get interests_path
    assert_response :success
  end

  test "should get show" do
    get interest_path(interests(:one))
    assert_response :success
  end

  test "should show comments for moderator" do
    sign_in users(:moderator)
    get interest_path(interests(:one))
    assert_response :success
    assert_select "div#comments" do
      assert_select "p.card-text", "This is a test comment"
    end
  end

  test "should show only approved comments for user" do
    sign_in users(:one)
    get interest_path(interests(:one))
    assert_response :success
    assert_select "div#comments" do
      assert_select "p.card-text", "Another comment" # approved
      assert_select "p.card-text", { text: "This is a test comment", count: 0 } # pending
    end
  end
end
