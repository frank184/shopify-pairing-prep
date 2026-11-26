# Infrastructure practice: start after exercise 3

Three original tasks, based on [the existing research](../RESEARCH.md). All run locally in Ruby with Minitest. They are chosen for platform relevance and transferable coding skills, not because Shopify is known to use these exact problems.

| Order | Task | Main practice | Session |
|---|---|---|---|
| 4 | [Configuration reconciler](04-config-reconciler.md) | Deterministic diffs, safe changes, convergence | 50 min + 10 min review |
| 5 | [Deployment planner](05-deployment-planner.md) | Dependencies, graph traversal, bounded parallelism | 75-minute mock |
| 6 | [Job scheduler](06-job-scheduler.md) | Capacity accounting, ordering, tenant isolation | 50 min + 10 min review |

Each prompt has one exact interface, complete baseline behavior and an example. Each Ruby folder contains an implementation stub and one skipped contract test. A skipped test is not completion: remove `skip`, run it red, implement a small path and add your own tests. Don't read [coach notes](INFRA-COACH.md) before the mock if you want unseen extensions.

From the WSL pack root, run the relevant file:

```sh
ruby starter-ruby/exercise_4/config_reconciler_test.rb
ruby starter-ruby/exercise_5/deployment_planner_test.rb
ruby starter-ruby/exercise_6/job_scheduler_test.rb
```

For Monday November 23 at 1 PM, prioritize exercise 4 on Saturday and use exercise 5 for Sunday's full mock. Exercise 6 is optional if energy/time permits, or substitute it if you want scheduling practice more than graphs. Do not cram all three plus extensions. End each session at its agreed stop point; no indefinite validation checklist.

To begin, say: 'Start infra exercise 4. Act as navigator; I will drive design and tests. Give me the baseline, answer clarifying questions, and hold the extension until I have running code.'
