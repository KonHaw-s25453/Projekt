require "application_system_test_case"

class InterestsTest < ApplicationSystemTestCase
  test "user can add interest" do
    user = users(:one)
    interest = interests(:one)
    user.interests.delete(interest) # ensure not already added

    visit new_user_session_path
    fill_in "Email", with: user.email
    fill_in "Password", with: "password"
    click_button "Log in"

    visit user_path(user)

    within "#interest-#{interest.id}-button" do
      click_button "Dodaj"
    end

    assert_text interest.name
  end

  test "user can remove interest" do
    user = users(:one)
    interest = interests(:one)
    user.interests << interest unless user.interests.include?(interest)

    visit new_user_session_path
    fill_in "Email", with: user.email
    fill_in "Password", with: "password"
    click_button "Log in"

    visit user_path(user)

    within "#interest-#{interest.id}-button" do
      click_button "Usuń"
    end

    refute_text interest.name
  end

  test "user can create new interest" do
    user = users(:one)

    visit new_user_session_path
    fill_in "Email", with: user.email
    fill_in "Password", with: "password"
    click_button "Log in"

    visit interests_path
    click_link "Dodaj nowe zainteresowanie"

    fill_in "Name", with: "Nowe zainteresowanie"
    fill_in "Description", with: "Opis nowego zainteresowania"
    click_button "Utwórz zainteresowanie"

    assert_text "Nowe zainteresowanie"
    assert_text "Zainteresowanie zostało utworzone."
  end
end
