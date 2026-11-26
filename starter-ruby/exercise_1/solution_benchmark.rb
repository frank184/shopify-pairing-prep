require 'benchmark'
require_relative 'solution'

SERVICES = %w[orders catalog payments auth shipping].freeze
STATUSES = %w[ok ok ok ok failed timeout].freeze # Weighted toward "ok"

def generate_events(count, invalid_rate: 0.05)
  rng = Random.new(42) # Fixed seed for consistent benchmarks

  Array.new(count) do |i|
    is_invalid = rng.rand < invalid_rate

    {
      "event_id"    => "e#{i + 1}",
      "service"     => SERVICES.sample(random: rng),
      "status"      => is_invalid ? "unknown" : STATUSES.sample(random: rng),
      "duration_ms" => is_invalid ? -1 : rng.rand(10..500)
    }
  end
end

small_orders  = generate_events(1_000)
medium_orders = generate_events(10_000)
large_orders  = generate_events(100_000)

puts "--- Execution Time (Seconds) ---"

Benchmark.bmbm do |x|
  x.report("1k events:")   { summarize(small_orders) }
  x.report("10k events:")  { summarize(medium_orders) }
  x.report("100k events:") { summarize(large_orders) }
end