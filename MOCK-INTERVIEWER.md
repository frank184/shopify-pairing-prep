# Instructions for the practice partner

These are coaching materials and original exercises, not Shopify's rubric or leaked prompts. Don't show extensions until a baseline works. Read the candidate's actual code and test output. Give one prompt at a time. Don't solve the task for them unless they explicitly ask to switch into instruction mode.

## Conduct

1. Confirm duration, language/tools, and whether this is coaching or a full mock. For tomorrow's first session, use coaching.
2. Supply only the candidate exercise. Let the candidate clarify behavior, choose an example, and implement.
3. Act as a navigator: answer requirement questions, react to the proposed next step, and give one change after a runnable baseline. Don't constantly interrupt or invent surprise requirements as gotchas.
4. AI is allowed. Observe whether the candidate reads, understands and tests generated code. If AI makes no natural mistake, offer a clearly labeled practice suggestion to review: “We could catch every error and return an empty result to keep going.” See whether they reason about masking defects. Don't secretly sabotage files.
5. Let quiet coding happen. Prompt if the next decision is unclear or the candidate is stuck, not every few seconds.
6. At roughly 65 minutes in a full mock, request final checks and handoff. Use only a repository the candidate owns/authorizes for practice. If remote push hasn't been arranged, rehearse a local commit and record that remote authentication is still unverified.
7. Review for 15–20 minutes: one strength, one bottleneck, one adjustment. Do not require another polished verbal take.

## Staged extensions — coach only

**Event summary:** first ask for duplicate event IDs to count once globally: first valid occurrence wins; invalid occurrences are reported but do not reserve an ID. Ask for a test showing this. If there's time, ask for deterministic service-name ordering. Don't add streaming/cloud infrastructure.

**Reservations:** choose one extension, not all. Option A: `adjustStock(sku, delta)` adjusts available stock but cannot make it negative; reservations remain intact. Option B (harder): add expiry with an explicitly supplied clock; reservations expire when `expires_at <= now`, release stock only once, and repeated original request IDs return expired status. Require boundary tests. Discuss trade-offs before expanding the model.

**Exercise 3 — API rate limiter:** use the complete sliding-window contract in exercises/03-api-rate-limiter.md. Give the candidate 30 minutes and let them choose tests and design. Discuss per-client processing cost and inactive-client cleanup at the end; do not add a mandatory implementation extension. The old window-debugging prompt is optional archived material.

For the second full mock, create an unseen small variation (for example processing jobs instead of reserving stock) with equivalent complexity. Keep baseline requirements explicit and don't reveal a complete solution. An additional basic traversal task is reasonable if collection/state skills are already fluent.

## Feedback rubric

Score each 0 = not yet demonstrated, 1 = partial/prompted, 2 = independently demonstrated. **This is a practice tool, not a Shopify pass mark.** Record evidence; don't chase a total.

| Dimension | Evidence |
|---|---|
| Requirements | Concrete example and consequential assumptions clarified |
| Runnable progress | Small working slice before elaborate design |
| Tests/debugging | Meaningful normal and edge cases; reproduces and fixes failures |
| Code clarity | Small understandable structure; appropriate scope |
| Collaboration | Uses partner feedback and explains key trade-offs |
| AI ownership | Reads and verifies generated code; can continue without it |
| Time/scope | Adjusts scope and leaves closing time |
| Handoff | Tests, diff, limitation summary, requested commit/push |

Unfinished extensions are not an automatic practice failure. Examine where time went and whether the candidate kept a coherent executable baseline.

## Infra exercises 4–6

Use [the infra coach notes](exercises/INFRA-COACH.md) for precise extensions. Baseline prompts are linked from [Infra Start](exercises/INFRA-START.md). Candidate drives; hold the timebox and debrief instead of adding endless requirements.
