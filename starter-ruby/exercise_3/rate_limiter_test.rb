ENV["MT_NO_PLUGINS"] = "1"
require "minitest/autorun"
require_relative "rate_limiter"

class RateLimiterTest < Minitest::Test
  def test_window_must_be_positive_integer
    assert_instance_of RateLimiter, RateLimiter.new(limit: 1, window: 1)
    assert_raises(ArgumentError) { RateLimiter.new(limit: 1, window: 0) }
    assert_raises(ArgumentError) { RateLimiter.new(limit: 1, window: -1) }
    assert_raises(ArgumentError) { RateLimiter.new(limit: 1, window: "1") }
  end

  def test_limit_must_be_positive_integer
    assert_instance_of RateLimiter, RateLimiter.new(limit: 1, window: 1)
    assert_raises(ArgumentError) { RateLimiter.new(limit: 0, window: 1) }
    assert_raises(ArgumentError) { RateLimiter.new(limit: -1, window: 1) }
    assert_raises(ArgumentError) { RateLimiter.new(limit: "1", window: 1) }
  end

  def test_allow_now_must_be_an_integer
    limiter = RateLimiter.new(limit: 2, window: 10)
    assert_equal true, limiter.allow?("client_1", now: 1)
    assert_equal true, limiter.allow?("client_1", now: 0)
    assert_equal false, limiter.allow?("client_1", now: -1)
    assert_raises(ArgumentError) { limiter.allow?("client_1", now: "") }
    assert_raises(ArgumentError) { limiter.allow?("client_1", now: nil) }
    assert_raises(ArgumentError) { limiter.allow?("client_1", now: 1.1) }
    assert_raises(ArgumentError) { limiter.allow?("client_1", now: Time.now) }
  end

  def test_allow_client_id_must_be_a_nonempty_string
    limiter = RateLimiter.new(limit: 2, window: 10)
    assert_equal true, limiter.allow?("client_1", now: 0)
    assert_raises(ArgumentError) { limiter.allow?(1, now: 0) }
    assert_raises(ArgumentError) { limiter.allow?(nil, now: 0) }
    assert_raises(ArgumentError) { limiter.allow?(true, now: 0) }
    assert_raises(ArgumentError) { limiter.allow?(Time.now, now: 0) }
  end

  def test_allow_returns_true_if_under_limit_and_false_if_over_limit
    limiter = RateLimiter.new(limit: 2, window: 10)
    assert_equal true, limiter.allow?("client_1", now: 0)
    assert_equal true, limiter.allow?("client_1", now: 1)
    assert_equal false, limiter.allow?("client_1", now: 2)
    assert_equal true, limiter.allow?("client_1", now: 10)
  end

  def test_allow_with_overlapping_now
    limiter = RateLimiter.new(limit: 2, window: 10)
    assert_equal true, limiter.allow?("client_1", now: 0)
    assert_equal true, limiter.allow?("client_1", now: 0)
    assert_equal false, limiter.allow?("client_1", now: 0)
  end

  def test_allow_prunes_rejected_timestamps
    limiter = RateLimiter.new(limit: 2, window: 10)
    client_id = "client_1"

    assert_equal true, limiter.allow?(client_id, now: 0)
    assert_equal [0], limiter.instance_variable_get('@requests')[client_id]

    assert_equal true, limiter.allow?(client_id, now: 1)
    assert_equal [0, 1], limiter.instance_variable_get('@requests')[client_id]

    assert_equal false, limiter.allow?(client_id, now: 2)
    assert_equal [0, 1], limiter.instance_variable_get('@requests')[client_id]

    assert_equal true, limiter.allow?(client_id, now: 10)
    assert_equal [1, 10], limiter.instance_variable_get('@requests')[client_id]
  end
end
