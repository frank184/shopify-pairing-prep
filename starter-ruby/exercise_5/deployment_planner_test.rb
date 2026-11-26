ENV["MT_NO_PLUGINS"] = "1"
require "minitest/autorun"
require_relative "deployment_planner"

class DeploymentPlannerTest < Minitest::Test
  def test_deployment_order_example
    services = {
      'web' => ['api'],
      'api' => ['db', 'cache'],
      'db' => [],
      'cache' => [],
      'metrics' => []
    }
    expected = ['cache', 'db', 'api', 'metrics', 'web']
    assert_equal expected, deployment_order(services)
  end

  def test_deployment_order_no_dependencies
    services = {
      'web' => [],
      'api' => [],
      'db' => [],
      'cache' => [],
      'metrics' => []
    }
    expected = ['api', 'cache', 'db', 'metrics', 'web']
    assert_equal expected, deployment_order(services)
  end

  def test_deployment_order_circular_raises
    services = {
      'web' => ['api'],
      'api' => ['db', 'cache'],
      'db' => ['web'],
      'cache' => [],
      'metrics' => []
    }
    err = assert_raises(ArgumentError) { deployment_order(services) }
    assert_equal "Circular dependency detected", err.message
  end

  def test_deployment_missing_dependency
    services = {
      'web' => ['api'],
      'api' => ['db', 'cache', 'missing'],
      'db' => [],
      'cache' => [],
      'metrics' => []
    }
    err = assert_raises(ArgumentError) { deployment_order(services) }
    assert_equal "Missing dependency: missing", err.message
  end
end
