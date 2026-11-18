# Exercise 2 — inventory reservations

**Original practice, not a Shopify question prediction.** A 75-minute collaborative mock. Any language. No persistence, networking, concurrency or framework required.

Create an in-memory reservation service initialized with stock per SKU. It supports:

- `reserve(request_id, sku, quantity)`: reserve available stock; return a reservation result or clear error.
- `cancel(request_id)`: cancel an active reservation and release its stock.
- `available(sku)`: report remaining stock.

Baseline rules: quantities are positive integers; initial stock is nonnegative integer stock; unknown SKUs and insufficient stock fail without changing state. A successful request ID identifies one reservation. Repeating that request ID with the same SKU and quantity returns its existing status without reserving again; a different payload for that ID is a conflict. Repeating cancellation succeeds without releasing twice. Cancelling an unknown request ID is an error. Cancelled IDs remain used: repeating the original reserve request returns the cancelled status, not a new reservation. For the baseline, failed reserve attempts do not consume the request ID.

Example: A starts at 5. Reserve r1/A/2 → available 3. Repeat r1/A/2 → still 3. Reserve r2/A/4 → error, still 3. Cancel r1 → 5. Cancel again → still 5. Reserve r1/A/2 again → cancelled status, still 5.

Agree on return values and exception/error style with your partner. Implement the core path first, then test transitions and retry behavior. Explain why each mutation happens when it does. Don't build for concurrent callers unless an extension asks for it.

**Coach:** use [the mock instructions](../MOCK-INTERVIEWER.md), introduce one extension after working baseline, and reserve closing time for Git handoff. Candidate may use AI and documentation. Don't evaluate confidence or eloquence instead of behavior.
