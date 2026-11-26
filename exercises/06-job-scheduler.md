# Exercise 6: bounded platform-job scheduler

Original platform coding practice. 50 minutes for the baseline, then a 10-minute review. Use a separate session for an extension if the baseline consumes the timebox. No worker processes, sleeping, networking or real clock.

## Scenario

A data platform has queued maintenance jobs from several tenants. A dispatcher needs a deterministic selection of jobs to start without exceeding total or per-tenant concurrency limits.

## Interface and baseline contract

Implement `select_jobs(pending, running, now:, global_limit:, tenant_limit:)`, returning selected job IDs in dispatch order.

`pending` is an array of hashes with symbol keys `:id`, `:tenant`, and `:ready_at`. `running` is an array with `:id` and `:tenant`. IDs/tenants are strings; IDs are unique across both arrays. Timestamps and `now` are integer seconds. Limits are nonnegative integers. Assume these input constraints are already validated.

- A pending job is eligible when `ready_at <= now`.
- Consider eligible jobs by ascending `ready_at`, then lexicographic ID for ties. Input arrays need not be sorted.
- Existing running jobs count against both limits. Each selected job also consumes one global slot and one slot for its tenant.
- If a tenant is full, skip that job and continue considering other tenants.
- If running jobs already meet/exceed a limit, do not stop them. Start no additional jobs for that exhausted capacity. Zero limits are allowed.
- Return `[]` when nothing can start. Do not mutate inputs or retain state between calls. The caller, outside this exercise, updates running/pending after accepting the selection.

This baseline prioritizes age; it does not promise equal shares or freedom from starvation. Do not implement retries or deduplication unless the coach explicitly introduces them.

## Example

```ruby
running = [{ id: 'live-a', tenant: 'a' }]
pending = [
  { id: 'j4', tenant: 'c', ready_at: 101 },
  { id: 'j3', tenant: 'b', ready_at: 90 },
  { id: 'j1', tenant: 'a', ready_at: 80 },
  { id: 'j2', tenant: 'b', ready_at: 85 }
]
# now: 100, global_limit: 3, tenant_limit: 1
# => ['j2']
```

Tenant a is full; j2 uses tenant b's slot; j3 must wait; j4 is not ready. One global slot remains unused because no eligible tenant can take it. With tenant_limit 2 instead, the selection is `['j1', 'j2']`.

## How to work

Clarify what capacity measures, choose tests and implement a runnable selection. Explain why skipping one blocked tenant must not stop the whole scan. Discuss how sorting and tenant accounting affect cost when there are many jobs. Keep the result a plan: no pretend parallel workers or AWS integration.

Starter: `starter-ruby/exercise_6/job_scheduler.rb` and `job_scheduler_test.rb`. Run `ruby starter-ruby/exercise_6/job_scheduler_test.rb` from the pack root.

A coach-only extension changes selection to tenant round-robin fairness. This exercises resource limits and scheduling code, not a claim about Shopify's actual interview prompt.
