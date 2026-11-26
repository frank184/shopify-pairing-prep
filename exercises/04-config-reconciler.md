# Exercise 4: configuration reconciliation planner

Original platform coding practice. Allow 50 minutes for baseline implementation/testing and 10 minutes for review. Stop at the timebox; unfinished work goes in the debrief. No cloud SDK, network, persistence or actual infrastructure changes.

## Scenario

An internal platform tool needs to preview changes between desired worker-pool configuration and the configuration currently deployed. Build a pure planner that returns actions; it must not execute them.

## Interface and baseline contract

Implement `plan_changes(desired, actual, allow_delete: false)`.

Both arguments are hashes keyed by case-sensitive pool-name strings. Each value has exactly two symbol-keyed fields: `:image` (string) and `:replicas` (nonnegative integer). Assume these shapes and types are valid. Hash insertion order has no meaning. Replicas equal to zero is a real pool, not an absent pool.

Return an array of actions sorted lexicographically by pool name:

- Desired only: `{ action: :create, name: name, config: desired_config }`.
- Present in both with either field different: `{ action: :update, name: name, config: desired_config }`.
- Actual only: `{ action: :delete, name: name }` when deletion is enabled; otherwise `{ action: :blocked_delete, name: name }`.
- Identical configuration: no action.

The update config contains the entire desired config, not just changed fields. A blocked deletion must not suppress unrelated creates or updates. Do not mutate either input. There is no retained state across planner calls. Repeating the call with the same inputs returns the same plan; once actual equals desired, the plan is empty. Assume callers do not mutate returned values afterward for the baseline.

## Example

```ruby
desired = {
  'api' => { image: 'v2', replicas: 3 },
  'jobs' => { image: 'v1', replicas: 0 }
}
actual = {
  'api' => { image: 'v1', replicas: 3 },
  'legacy' => { image: 'v1', replicas: 1 }
}
```

Expected default plan:

```ruby
[
  { action: :update, name: 'api', config: { image: 'v2', replicas: 3 } },
  { action: :create, name: 'jobs', config: { image: 'v1', replicas: 0 } },
  { action: :blocked_delete, name: 'legacy' }
]
```

With `allow_delete: true`, only the last action becomes `:delete`.

## How to work

State what differences matter and propose the first executable example. Choose your own tests, including a safety case. Use normal AI/docs, inspect the code, and run it. Explain time and space costs based on the operations used, including deterministic sorting. At the stop point, summarize what works and any limitations.

Starter: `starter-ruby/exercise_4/config_reconciler.rb` and `config_reconciler_test.rb`. From the pack root: `ruby starter-ruby/exercise_4/config_reconciler_test.rb`.

A coach-only extension adds a limit on replica changes per pool per plan. Don't read the coach notes before the baseline. This exercise trains dry-run tooling, deterministic diffs and safe changes; it is not evidence Shopify will ask a reconciler question.
