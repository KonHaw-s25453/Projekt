require "application_system_test_case"

class LoginTest < ApplicationSystemTestCase
  test "user can log in" do
    user = users(:one)

    visit new_user_session_path

    fill_in "Email", with: user.email
    fill_in "Password", with: "password"

    click_button "Log in"

    assert_text "Signed in successfully."
    assert_current_path root_path
  end
end
