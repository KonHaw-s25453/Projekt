require "test_helper"

class UserTest < ActiveSupport::TestCase
  test "should have default role user" do
    user = User.new(name: "Test", email: "test@example.com", password: "password")
    assert_equal "user", user.role
  end

  test "should be moderator if role is moderator" do
    user = User.new(name: "Test", email: "test@example.com", password: "password", role: "moderator")
    assert user.moderator?
    assert_not user.admin?
  end

  test "should be admin if role is admin" do
    user = User.new(name: "Test", email: "test@example.com", password: "password", role: "admin")
    assert user.moderator?
    assert user.admin?
  end

  test "should not be moderator if role is user" do
    user = User.new(name: "Test", email: "test@example.com", password: "password", role: "user")
    assert_not user.moderator?
    assert_not user.admin?
  end
end
