require "minitest/autorun"
require_relative "job_scheduler"

class JobSchedulerTest < Minitest::Test
  # running = [{ id: 'live-a', tenant: 'a' }]
  # pending = [
  #   { id: 'j4', tenant: 'c', ready_at: 101 },
  #   { id: 'j3', tenant: 'b', ready_at: 90 },
  #   { id: 'j1', tenant: 'a', ready_at: 80 },
  #   { id: 'j2', tenant: 'b', ready_at: 85 }
  # ]
  # now: 100, global_limit: 3, tenant_limit: 1
  # => ['j2']
  def test_select_jobs_example
    running = [{ id: 'live-a', tenant: 'a' }]
    pending = [
      { id: 'j4', tenant: 'c', ready_at: 101 },
      { id: 'j3', tenant: 'b', ready_at: 90 },
      { id: 'j1', tenant: 'a', ready_at: 80 },
      { id: 'j2', tenant: 'b', ready_at: 85 }
    ]
    result = schedule_jobs(pending, running, now: 100, global_limit: 3, tenant_limit: 1)
    assert_equal(['j2'], result)
  end

  # Nothing ready: pending has one job with ready_at: 101, and now is 100.
  def test_select_jobs_with_nothing_ready
    running = [{ id: 'live-a', tenant: 'a' }]
    pending = [
      { id: 'j1', tenant: 'b', ready_at: 101 }
    ]
    result = schedule_jobs(pending, running, now: 100, global_limit: 3, tenant_limit: 1)
    assert_equal([], result)
  end

  # Tie-break: two jobs are ready at the same time, but the lexicographically later ID appears first in the input.
  def test_select_jobs_tie_breaker
    running = []
    pending = [
      { id: 'j2', tenant: 'b', ready_at: 100 },
      { id: 'j1', tenant: 'a', ready_at: 100 }
    ]
    result = schedule_jobs(pending, running, now: 100, global_limit: 3, tenant_limit: 1)
    assert_equal(['j1', 'j2'], result)
  end

  # Skip a full tenant: a ready job belongs to a tenant already at its limit,
  # followed by a ready job for a tenant with room. The second job should still be considered.
  def test_select_jobs_with_full_tenant
    running = [{ id: 'live-a', tenant: 'a' }]
    pending = [
      { id: 'j1', tenant: 'a', ready_at: 100 },
      { id: 'j2', tenant: 'b', ready_at: 100 }
    ]
    result = schedule_jobs(pending, running, now: 100, global_limit: 3, tenant_limit: 1)
    assert_equal(['j2'], result)
  end

  # Selection fills a tenant: two ready jobs share a tenant with tenant_limit: 1. Selecting the earlier one should make the other ineligible for this call.
  def test_select_jobs_with_selection_filling_tenant
    running = []
    pending = [
      { id: 'j1', tenant: 'a', ready_at: 100 },
      { id: 'j2', tenant: 'a', ready_at: 100 }
    ]
    result = schedule_jobs(pending, running, now: 100, global_limit: 3, tenant_limit: 1)
    assert_equal(['j1'], result)
  end

  # Global limit: only a limited number of jobs can run globally, even if tenants have room.
  def test_select_jobs_with_global_limit
    running = [{ id: 'live-a', tenant: 'a' }, { id: 'live-b', tenant: 'b' }]
    pending = [
      { id: 'j1', tenant: 'c', ready_at: 100 },
      { id: 'j2', tenant: 'd', ready_at: 100 }
    ]
    result = schedule_jobs(pending, running, now: 100, global_limit: 3, tenant_limit: 1)
    assert_equal(['j1'], result)
  end

  # Global Limit: without capacity remaining, no additional jobs should be selected.
  def test_select_jobs_with_no_global_capacity
    running = [{ id: 'live-a', tenant: 'a' }, { id: 'live-b', tenant: 'b' }, { id: 'live-c', tenant: 'c' }]
    pending = [
      { id: 'j1', tenant: 'd', ready_at: 100 },
      { id: 'j2', tenant: 'e', ready_at: 100 }
    ]
    result = schedule_jobs(pending, running, now: 100, global_limit: 3, tenant_limit: 1)
    assert_equal([], result)
  end

  # Global Limit: with global_limit set to 0, no jobs should be selected.
  def test_select_jobs_with_zero_global_limit
    running = []
    pending = [
      { id: 'j1', tenant: 'a', ready_at: 100 },
      { id: 'j2', tenant: 'b', ready_at: 100 }
    ]
    result = schedule_jobs(pending, running, now: 100, global_limit: 0, tenant_limit: 1)
    assert_equal([], result)
  end

  # Global Limit: should raise an error if global_limit is not a non-negative integer.
  def test_select_jobs_with_invalid_global_limit
    running = []
    pending = [
      { id: 'j1', tenant: 'a', ready_at: 100 },
      { id: 'j2', tenant: 'b', ready_at: 100 }
    ]
    invalid = [nil, -1]
    invalid.each do |value|
      err = assert_raises(ArgumentError) do
        schedule_jobs(pending, running, now: 100, global_limit: value, tenant_limit: 1)
      end
      assert_match(/global_limit must be a non-negative integer/, err.message)
    end
  end

  # Tenant Limit: with tenant_limit set to 0, no jobs should be selected.
  def test_select_jobs_with_zero_tenant_limit
    running = []
    pending = [
      { id: 'j1', tenant: 'a', ready_at: 100 },
      { id: 'j2', tenant: 'b', ready_at: 100 }
    ]
    result = schedule_jobs(pending, running, now: 100, global_limit: 3, tenant_limit: 0)
    assert_equal([], result)
  end

  # Tenant Limit: should raise an error if tenant_limit is not a non-negative integer.
  def test_select_jobs_with_invalid_tenant_limit
    running = []
    pending = [
      { id: 'j1', tenant: 'a', ready_at: 100 },
      { id: 'j2', tenant: 'b', ready_at: 100 }
    ]
    invalid = [nil, -1]
    invalid.each do |value|
      err = assert_raises(ArgumentError) do
        schedule_jobs(pending, running, now: 100, global_limit: 3, tenant_limit: value)
      end
      assert_match(/tenant_limit must be a non-negative integer/, err.message)
    end
  end

  # Now: should raise an error if now is invalid.
  def test_select_jobs_with_invalid_now
    running = []
    pending = [
      { id: 'j1', tenant: 'a', ready_at: 100 },
      { id: 'j2', tenant: 'b', ready_at: 100 }
    ]
    invalid = [nil, 'invalid']
    invalid.each do |value|
      err = assert_raises(ArgumentError) do
        schedule_jobs(pending, running, now: value, global_limit: 3, tenant_limit: 1)
      end
      assert_match(/now must be an integer/, err.message)
    end
  end

  # Now: with now set to a past time, only jobs ready at or before now should be selected.
  def test_select_jobs_with_past_now
    running = []
    pending = [
      { id: 'j1', tenant: 'a', ready_at: -10 },
      { id: 'j2', tenant: 'b', ready_at: 150 }
    ]
    result = schedule_jobs(pending, running, now: -10, global_limit: 3, tenant_limit: 1)
    assert_equal(['j1'], result)
  end

  # Input arrays should not be modified by the scheduler.
  def test_select_jobs_input_arrays_not_modified
    running = [{ id: 'live-a', tenant: 'a' }]
    pending = [{ id: 'j1', tenant: 'b', ready_at: 100 }]
    scheduler = JobScheduler.new(pending.dup, running.dup)
    assert_equal(running, scheduler.running)
    assert_equal(pending, scheduler.pending)
    result = scheduler.select_jobs
    assert_equal(['j1'], result)
    assert_equal(running, scheduler.running)
    assert_equal(pending, scheduler.pending)
  end

  # Round Robin: jobs should be selected in a round-robin fashion across tenants.
  def test_select_jobs_round_robin
    pending = [
      { id: "a1", tenant: "a", ready_at: 1 },
      { id: "a2", tenant: "a", ready_at: 2 },
      { id: "b1", tenant: "b", ready_at: 10 },
      { id: "c1", tenant: "c", ready_at: 20 }
    ]
    running = []
    result = schedule_jobs(pending, running, now: 100, global_limit: 5, tenant_limit: 3)
    assert_equal(['a1', 'b1', 'c1', 'a2'], result)
  end
end
