require "minitest/autorun"
require "minitest/benchmark"
require_relative "job_scheduler"

class JobSchedulerBenchmark < Minitest::Benchmark
  def self.bench_range
    bench_exp(1_000, 1_000_000)
  end

  def setup
    @scenarios = self.class.bench_range.to_h do |n|
      [n, build_scenario(n)]
    end
  end

  def bench_schedule_jobs
    # This checks whether the measured timings fit a power curve. The scheduler
    # is expected to be closer to n log n, so treat this as an observation,
    # not proof of the algorithm's complexity.
    assert_performance_power(0.95) do |n|
      scenario = @scenarios.fetch(n)

      schedule_jobs(
        scenario[:pending],
        scenario[:running],
        now: scenario[:now],
        global_limit: scenario[:global_limit],
        tenant_limit: scenario[:tenant_limit]
      )
    end
  end

  private

  def build_scenario(n)
    rng = Random.new(42)
    tenants = Array.new([n / 10, 1].max) { |i| "tenant-#{i}" }

    running = Array.new(n / 4) do |i|
      { id: "live-#{i}", tenant: tenants.sample(random: rng) }
    end

    pending = Array.new(n / 2) do |i|
      { id: "j#{i}", tenant: tenants.sample(random: rng), ready_at: i }
    end

    {
      pending: pending,
      running: running,
      now: n,
      global_limit: n,
      tenant_limit: n / 100
    }
  end
end
