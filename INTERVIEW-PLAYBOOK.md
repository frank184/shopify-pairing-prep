# Pairing playbook

## Confirmed requirements

Ben's email and the November 2026 guide say: 75 minutes, practical problem, candidate writes code with interviewer collaboration, strongest language/framework, own IDE, line numbers, Google Meet screen share, preferred tools and AI encouraged, GitHub ready to pull and push. Ben explicitly requests Chrome. The guide says most candidates have two pairings; your recruiter decides your actual sequence.

The separate system-design and deep-dive rounds are not this interview. Neither the aptitude assessment's focus restrictions nor internship anecdotes define this session.

## Setup before the day

- [ ] Fill in booked date/time/timezone from your calendar. Test the Meet link only as appropriate; don't join an active interview early.
- [ ] Use Chrome. Verify microphone, camera and screen-sharing permissions in a private test meeting; make editor and terminal legible.
- [ ] Enable line numbers. Close unrelated material and notifications so screen sharing shows the work clearly.
- [ ] In your chosen environment, run a tiny program and a passing test. Deliberately change an assertion to fail, observe it, then restore it.
- [ ] Use your familiar editor/terminal and AI assistant. Check sign-in and available usage without displaying credentials. Keep a manual fallback; no new agent framework is needed.
- [ ] Verify Git identity and command-line authentication. Browser login alone doesn't establish clone/push access.
- [ ] Rehearse clone → edit → test → diff → commit → push **only in a repository you own or have permission to modify**. A local repo checks commits but does not prove remote push access. Don't use an employer production repository.
- [ ] Keep a simple practice starter available; use the interviewer-provided repository and instructions when supplied. Don't arrive with a prebuilt domain solution.

Typical handoff commands, adapted to the actual repository and instructions:

```sh
git status --short
git diff
# Run the repository's documented tests.
git add path/to/changed-file path/to/test-file
git diff --cached
git commit -m "Implement requested behavior with tests"
git push
```

Check the remote and requested branch before pushing. Stage specific files; don't sweep local secrets or unrelated files into a commit. Do not invent repository/branch instructions. If authentication fails, tell the interviewer promptly and agree on a handoff.

## Suggested rhythm — coaching, not Shopify's official timetable

| Rough time | Purpose |
|---|---|
| 0–8 min | Read together; state the goal, concrete example, consequential assumptions; check tool expectations |
| 8–20 min | Build and run the smallest useful path with a test or agreed executable check |
| 20–50 min | Extend incrementally; handle edges; take feedback; inspect and test AI changes |
| 50–65 min | Fix remaining behavior, simplify, test changed requirements; agree on scope still feasible |
| Final 10 min | Run tests, review diff, explain limitations, commit and push as requested |

The prompt and interviewer may change this rhythm. Don't treat the times as deadlines to panic over. Use a few checkpoints: **Have I run anything? What uncertainty does my next test resolve? Does my partner agree with this next step?**

## Useful words when you need them

- Start: “Let me check the behavior with one example before I code.”
- Scope: “I'll get this path working first, then add duplicates and invalid inputs.”
- Ambiguity: “Does the interval include the lower endpoint? These two examples differ.”
- AI: “I'll ask it for this small implementation, then review and test it with you.”
- Trade-off: “This is enough for bounded input. Larger input would change the memory trade-off.”
- Stuck: “I'm uncertain about X. I'll isolate it with this small case. Does that match your expectation?”
- Feedback: “That changes my assumption. I'll update the test and implementation.”
- Closing: “These cases pass; this extension remains. Here's the commit and what I'd do next.”

You don't need continuous commentary. A short explanation before a decision and after a test gives the interviewer something to collaborate on. Quiet concentration is normal.

## AI workflow

Use your actual preferred tool; AI is explicitly encouraged. Start by explaining the approach to the interviewer. Delegate one bounded step, inspect the diff, run it, and be able to explain the behavior. Use short prompts such as:

> Implement this one function against these examples. Keep the existing style and dependencies. Don't broaden the scope. Explain assumptions.

> Review this diff for boundary and duplicate-handling errors. Give specific failing inputs; don't rewrite it yet.

> This test fails with this output. Help isolate the cause before proposing a change.

If generated code is wrong, say what is wrong and correct it. Don't let an agent silently redesign the solution, accept an unexplained large patch, or consume ten minutes in a planning loop. One assistant is enough; this preparation's critic agents are not a model for running the live interview.

If AI is slow or unavailable, keep coding manually and use documentation. Briefly align with the interviewer on how you'll use tools in their session; Ben's permission stands unless they clarify an interview-specific constraint.

## Day of

Open the repo workspace/terminal, Chrome and familiar AI tool; check sharing, audio and line numbers. Keep water and paper nearby. Do one familiar 10–15 minute warm-up, then stop. At the start, confirm the requested handoff and any repository-specific test command. No need to tell a long project story before coding.
