# Bonus exercise: diagnose a time-window defect

**Original practice.** 45-minute targeted session. This is intentionally faulty code, not a reference implementation. Choose the JavaScript or Ruby version; the behavior contract is identical.

`recentIds(events, now, window)` must return event IDs in original input order whose numeric timestamps are in **(now - window, now]**: lower bound excluded, upper included. Window is positive; inputs otherwise valid for the baseline. Don't mutate input or use the real clock. Events may arrive in any order. The faulty implementation is in [JavaScript](buggy-window.cjs) or [Ruby](buggy-window.rb).

Example: now=100, window=10; timestamps `[90,91,100,101,89]` should keep the IDs at 91 and 100 only.

1. Read the implementation and predict failures before editing.
2. Write tests proving at least two distinct failures, including an out-of-order case.
3. Make the smallest understandable correction and run the suite.
4. Explain the time/space cost and what your tests cover.
5. If time remains, ask your coach for an extension.

The existing implementation is deliberately not covered by the starter's passing smoke test. Your task is to create those regression tests. Don't infer any Shopify preference for JavaScript from this sample.
