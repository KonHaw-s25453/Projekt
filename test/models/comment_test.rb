require "test_helper"

class CommentTest < ActiveSupport::TestCase
  test "should be valid with body, user, and interest" do
    user = users(:one)
    interest = interests(:one)
    comment = Comment.new(body: "This is a comment", user: user, interest: interest)
    assert comment.valid?
  end

  test "should be invalid without body" do
    user = users(:one)
    interest = interests(:one)
    comment = Comment.new(user: user, interest: interest)
    assert_not comment.valid?
  end

  test "should have default moderation_status approved" do
    user = users(:one)
    interest = interests(:one)
    comment = Comment.create(body: "Test", user: user, interest: interest)
    assert_equal "approved", comment.moderation_status
  end

  test "should flag comment" do
    user = users(:one)
    interest = interests(:one)
    comment = Comment.create(body: "Test", user: user, interest: interest)
    comment.flag!
    assert comment.flagged?
  end

  test "should approve comment" do
    user = users(:one)
    interest = interests(:one)
    moderator = users(:moderator)
    comment = Comment.create(body: "Test", user: user, interest: interest)
    comment.approve!(moderator)
    assert_equal "approved", comment.moderation_status
    assert_equal moderator.id, comment.moderated_by
  end

  test "should reject comment" do
    user = users(:one)
    interest = interests(:one)
    moderator = users(:moderator)
    comment = Comment.create(body: "Test", user: user, interest: interest)
    comment.reject!(moderator)
    assert_equal "rejected", comment.moderation_status
    assert_equal moderator.id, comment.moderated_by
  end
end
