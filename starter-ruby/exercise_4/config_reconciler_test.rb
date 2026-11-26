ENV["MT_NO_PLUGINS"] = "1"
require "minitest/autorun"
require_relative "config_reconciler"

class ConfigReconcilerTest < Minitest::Test
  def test_plan_changes_example
    desired =  {
      'api' => { image: 'v2', replicas: 3 },
      'jobs' => { image: 'v1', replicas: 0 }
    }
    actual = {
      'api' => { image: 'v1', replicas: 3 },
      'legacy' => { image: 'v1', replicas: 1 }
    }
    expected = [
      { action: :update, name: 'api', config: { image: 'v2', replicas: 3 } },
      { action: :create, name: 'jobs', config: { image: 'v1', replicas: 0 } },
      { action: :blocked_delete, name: 'legacy' }
    ]
    assert_equal expected, plan_changes(desired, actual)
  end

  def test_plan_changes_with_no_changes
    desired =  {
      'api' => { image: 'v2', replicas: 3 },
      'jobs' => { image: 'v1', replicas: 0 }
    }
    actual = {
      'api' => { image: 'v2', replicas: 3 },
      'jobs' => { image: 'v1', replicas: 0 }
    }
    expected = []
    assert_equal expected, plan_changes(desired, actual)
  end

  def test_plan_changes_with_allow_delete
    desired =  {
      'api' => { image: 'v2', replicas: 3 },
      'jobs' => { image: 'v1', replicas: 0 }
    }
    actual = {
      'api' => { image: 'v1', replicas: 3 },
      'legacy' => { image: 'v1', replicas: 1 }
    }
    expected = [
      { action: :update, name: 'api', config: { image: 'v2', replicas: 3 } },
      { action: :create, name: 'jobs', config: { image: 'v1', replicas: 0 } },
      { action: :delete, name: 'legacy' }
    ]
    assert_equal expected, plan_changes(desired, actual, allow_delete: true)
  end

  def test_plan_changes_actions_sorted_lexicographically
    desired =  {
      'b' => { image: 'v1', replicas: 1 },
      'a' => { image: 'v1', replicas: 1 }
    }
    actual = {
      'b' => { image: 'v1', replicas: 2 }
    }
    expected = [
      { action: :create, name: 'a', config: { image: 'v1', replicas: 1 } },
      { action: :update, name: 'b', config: { image: 'v1', replicas: 1 } }
    ]
    assert_equal expected, plan_changes(desired, actual)
  end
end
