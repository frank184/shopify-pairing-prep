# Infra exercises: coach notes

Read this as the practice partner. Keep it closed for a fresh candidate experience. These are original tasks derived from broad research themes, not reported interview questions. The candidate may use AI/docs. Do not prescribe an algorithm before they propose an approach.

## Rules for this round

Read the complete baseline aloud or let the candidate read it. Answer behavior questions clearly. Candidate owns design and tests. Introduce at most ONE extension after a runnable baseline; don't turn omitted polish into an endless session. Stop at the agreed time and review one strength, one bottleneck and one next action. Never infer elapsed coding time from asynchronous chat gaps.

## Exercise 4: replica changes in bounded steps

Extend `plan_changes` with optional `max_replica_step: nil`. When supplied it must be a positive integer or raise ArgumentError. Limit absolute replica movement on updates to existing pools to that many units toward desired. Image changes still take effect in that update. Creates, deletes and blocked deletes keep baseline semantics. Return planned intermediate config; do not mutate inputs. For an existing pool at 8 replicas, desired 2 and step 3, plan 5; if the caller applies that and replans, plan 2; then no action if image also matches. No separate apply engine is required: the test can construct the next actual state explicitly.

Observe: absent versus zero, deterministic order, planning versus execution, preserved deletion safety, convergence. Ask how stale snapshots could affect a real apply step; discussion only, no database implementation. A candidate may reasonably discuss revision preconditions.

## Exercise 5: parallel waves

Implement a separate `deployment_waves(services, max_parallel:)`; retain baseline method/tests. Positive integer max_parallel required, else ArgumentError. At each wave's start choose up to max_parallel lexicographically smallest ready services. All finish at the wave's end; their dependents become eligible only in the next wave. No start-time/duration simulation. Keep unknown-dependency/cycle rejection and duplicate-edge semantics. For the baseline manifest at max_parallel 2, expect [['cache', 'db'], ['api', 'metrics'], ['web']].

Observe: readiness recalculation, independent components, cycle detection, duplicate dependencies, actual complexity including ordering. A repeated whole-graph scan can be a valid first implementation; discuss improvement if time remains. Do not require a heap merely to look sophisticated.

## Exercise 6: fairer selection within a dispatch

Add a separate `select_jobs_fair` with the same inputs/limits. Eligible jobs are queued per tenant, each in baseline job order. Visit tenants lexicographically in repeated rounds, selecting at most one job per tenant each round, respecting running plus selected capacity. Stop when global capacity is exhausted or a whole round selects nothing. Start at the first tenant each call; persistent cross-call fairness is outside scope and should be acknowledged as a limitation. All baseline eligibility and nonmutation rules remain.

Example: no running jobs, global_limit 3, tenant_limit 3; eligible a1,a2,a3 for tenant a at times 1,2,3, and b1 for tenant b at time 4. Baseline selects a1,a2,a3; fair variant selects a1,b1,a2. Ask how the candidate would avoid starvation across repeated small dispatches; discuss a cursor, don't silently introduce persistent state.

## Review without scope creep

Use the main mock rubric. Look for small runnable progress, tests that distinguish wrong implementations, validation before mutation, and accurate cost reasoning. Extensions simulate scaling decisions in bounded code. Do not demand distributed consensus, Kubernetes internals or a production scheduler.
