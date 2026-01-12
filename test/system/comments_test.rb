require "application_system_test_case"

class CommentsTest < ApplicationSystemTestCase
  setup do
    @user = users(:one)
    @moderator = users(:moderator)
    @interest = interests(:one)
  end

  test "user can add comment" do
    sign_in @user
    visit interest_path(@interest)
    fill_in "Dodaj komentarz", with: "This is my comment"
    click_on "Dodaj"
    assert_text "Komentarz dodany."
    assert_text "This is my comment"
  end

  test "user can flag comment" do
    sign_in @user
    visit interest_path(@interest)
    click_on "Zgłoś"
    assert_text "Komentarz zgłoszony."
  end

  test "moderator can approve comment" do
    sign_in @moderator
    visit interest_path(@interest)
    click_on "Zatwierdź"
    assert_text "Komentarz zatwierdzony."
  end

  test "moderator can reject comment" do
    sign_in @moderator
    visit interest_path(@interest)
    click_on "Odrzuć"
    assert_text "Komentarz odrzucony."
  end

  test "non-moderator cannot approve comment" do
    sign_in @user
    visit interest_path(@interest)
    click_on "Zatwierdź"
    assert_text "Brak uprawnień."
  end
end
