ENV["MT_NO_PLUGINS"] = "1"
require "minitest/autorun"
require_relative "job_scheduler"

class JobSchedulerTest < Minitest::Test
  def test_first_contract_example
    skip "Remove this skip when you start; add your own cases"
    assert_equal [], select_jobs([], [], now: 100, global_limit: 2, tenant_limit: 1)
  end
end
