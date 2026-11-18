# What to study, in priority order

Do the diagnostic first. Study weak areas it reveals; don't work through this as a textbook.

## Priority 0 — use in nearly any practical coding task

| Topic | Be able to do | Small drill |
|---|---|---|
| Collections | Arrays/lists, maps/hashes, sets; filter, group, count, sort | Group events by service; count unique IDs |
| Contracts and invariants | Define input/output, identity, allowable states | Write three examples, including an invalid operation |
| Tests | Arrange/act/assert, compare structured values, test failures | Happy path, empty input, duplicate, boundary |
| Debugging | Reproduce, inspect intermediate values, fix, rerun | Show why a failing test isolates the defect |
| Basic complexity | Explain scans, map lookup assumptions, sorting and memory | Contrast one pass with repeated filtering; no formal proof needed |
| Repository work | Read README, run tests, diff, commit, push | Rehearse in your own disposable practice repository |
| Collaboration | Ask consequential questions and incorporate feedback | “Should duplicate IDs be ignored or rejected?” |
| AI ownership | Review generated changes and test behavior | Reject unnecessary abstraction or add a missing edge test |

## Priority 1 — practical families worth rehearsing

- **Parsing and validation:** JSON records, missing fields, numeric validity, clear errors; CSV only if you already know your library. Never hand-roll a production CSV parser for practice.
- **Aggregation:** counts, totals, grouped summaries, stable output ordering. Handle an empty group before calculating its mean.
- **State and identity:** stock/reservations, valid transitions, repeated requests, conflict detection. Understand what “same request” means.
- **Time windows:** draw the interval and test exact endpoints. Specify inclusive/exclusive bounds and reject future events when required. Use an explicit clock/input in tests.
- **Queues/stacks and basic traversal:** FIFO/LIFO, simple work lists, visited sets. Optional small dependency-ordering exercise if fundamentals are already fluent.
- **Failure handling:** distinguish expected input errors from programming errors; avoid hiding failed work behind blanket catches.
- **Money and quantities:** when money appears, clarify units, use integer minor units where suitable, and state rounding rules. Don't let an incidental money field turn into a payments architecture.

The three [practice exercises](exercises/01-event-summary.md) cover most of this without databases, cloud accounts or web frameworks.

## Priority 2 — only if a mock exposes a need

Heaps, complex graph algorithms, advanced dynamic programming, framework internals and infrastructure trivia. Don't spend your first morning on these. An algorithmic task remains possible; the evidence does not justify promising otherwise.

## Role alignment

For Staff Infra / Data Platform, small CLIs, data transformation, safe repeat operations, debugging, and explicit operational assumptions connect well to your work. Demonstrate those habits in code. The role title is **not evidence** that the exercise will involve AWS, BigQuery, Terraform or a distributed system.

Practice concise trade-offs: “A map makes duplicate detection straightforward; I'd revisit memory usage for unbounded input.” Implement the bounded solution before discussing hypothetical scale.

## Reference shelf — use your installed version

- [Ruby documentation](https://www.ruby-lang.org/en/documentation/) and [Hash](https://docs.ruby-lang.org/en/master/Hash.html): Enumerable, hashes, arrays, exceptions, JSON. The linked Hash page is development documentation; check version-specific behavior if relevant.
- [Minitest](https://github.com/minitest/minitest): use an already-working test setup; don't switch from RSpec if that is more familiar.
- [Node test runner](https://nodejs.org/api/test.html): optional dependency-free JavaScript test harness. Latest docs may differ from your installed Node version.
- [TypeScript everyday types](https://www.typescriptlang.org/docs/handbook/2/everyday-types.html): object shapes, unions, narrowing/null handling. Use your existing known test runner; don't spend the morning configuring a new TS toolchain.
- [GitHub authentication](https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/about-authentication-to-github): verify command-line authentication separately from browser login.

These links are references, not mandatory reading assignments.
