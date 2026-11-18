# Exercise 1 — deployment-event summary

**Original practice, not a reported Shopify question.** 30-minute diagnostic. Use any language and normal tools. No HTTP server, database or cloud access.

Build `summarize(events)` for records with `event_id`, `service`, `status` (`ok` or `failed`), and nonnegative integer `duration_ms`. IDs and services must be nonempty strings. Ignore extra fields. For this exercise, whitespace-only strings are invalid, IDs are otherwise case-sensitive, and booleans are not valid durations.

Return per-service totals: event count, failure count, total duration and average duration. Also return invalid record indices (zero-based); invalid records do not contribute. For no valid records, return an empty summary. Choose a clear output shape and tell your partner; compare summaries by keys, not incidental map order. For the baseline, duplicate valid records count independently, even when their event IDs match. Failed-event durations count in totals. No rounding requirement; use numeric means.

Example input:

```json
[
  {"event_id":"e1","service":"orders","status":"ok","duration_ms":100},
  {"event_id":"e2","service":"orders","status":"failed","duration_ms":300},
  {"event_id":"e3","service":"catalog","status":"ok","duration_ms":90},
  {"event_id":"e4","service":"orders","status":"ok","duration_ms":-1}
]
```

Expected: orders count 2, failures 1, total 400, average 200; catalog count 1, failures 0, total/average 90; invalid index `[3]`. The input must remain unchanged.

Start with the happy path. Add invalid/empty cases once it runs. A working partial solution with clear remaining behavior is useful diagnostic evidence.

**Coach:** after the baseline runs, reveal one extension from [the interviewer notes](../MOCK-INTERVIEWER.md). Don't reveal it before the candidate starts. Reserve the last five minutes to run checks and discuss complexity. Don't push a repo unless this is an explicitly arranged rehearsal.

Afterward record what actually slowed you down. Do not memorize the implementation for the real interview.
