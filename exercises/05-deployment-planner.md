# Exercise 5: dependency-aware deployment planner

Original platform coding practice. Use a 75-minute mock: about 10 minutes to clarify/plan, 45 to implement/test, 10 for one extension if ready, and 10 for review/handoff. The coach can adjust the rhythm. No real deployments, threads or cloud accounts.

## Scenario

A release tool must deploy dependencies before their consumers. Produce a safe sequence from a service manifest, or reject a manifest that cannot be deployed.

## Interface and baseline contract

Implement `deployment_order(services)`, returning an array of service names.

Input is a hash of case-sensitive service names to arrays of dependency names. Names are valid nonempty strings; assume other basic types are valid. Every dependency must also be a key in the hash. Repeated entries in one dependency list represent the same dependency and must not change the result.

Every service must appear exactly once. A service must appear after all its dependencies. If several services are currently eligible, choose the lexicographically smallest name, reconsidering eligibility after each selection. Independent/disconnected services are included. Empty input returns `[]`.

Raise `ArgumentError` for any unknown dependency or any cycle, including self-dependency. Do not return a partial order for an invalid manifest. A useful message is welcome; listing the exact cycle path is not required. Do not mutate input. Each call is independent.

## Example

```ruby
services = {
  'web' => ['api'],
  'api' => ['db', 'cache'],
  'db' => [],
  'cache' => [],
  'metrics' => []
}
# => ['cache', 'db', 'api', 'metrics', 'web']
```

`api` becomes eligible after `db`, so it is chosen ahead of `metrics`. This is not simply sorting the names once. `{'a' => ['b'], 'b' => ['a']}` must raise.

## How to work

Explain a small example before coding. Choose how to represent pending work and how to recognize that progress is impossible. You may look up graph algorithms; demonstrate that you understand and test the implementation you use. Get a working small manifest before optimizing for large ones.

Be ready to discuss the cost of repeatedly scanning all services, of dependency lookup and of deterministic ordering. Do not claim linear complexity if your implementation sorts or repeatedly scans inside its loop. A clear correct baseline with an accurate cost explanation is useful evidence.

Starter: `starter-ruby/exercise_5/deployment_planner.rb` and `deployment_planner_test.rb`. Run `ruby starter-ruby/exercise_5/deployment_planner_test.rb` from the pack root.

A coach-only extension introduces bounded parallel deployment waves. These are simulated batches, not actual concurrent execution. This task connects graph reasoning to release tooling; it is original practice, not a predicted question.
