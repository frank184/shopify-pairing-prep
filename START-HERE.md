# Start here — how to use your pairing preparation pack

**Current next step:** complete [exercise 3: API rate limiter](exercises/03-api-rate-limiter.md), then open [Infrastructure practice](exercises/INFRA-START.md) for exercises 4–6.

**First action: open the `shopify-pairing-prep` folder in your usual editor, and keep this page open beside the terminal. You don't need to read every document before starting.**

## What I created for you

This is a local folder of Markdown guides and small practice files. There is no application to install or launch. Markdown files are readable directly in your editor; its Markdown preview makes the links and tables easier to navigate.

The exercises are original practice tasks, not Shopify questions. They train implementing a small solution, testing it, discussing decisions, and adapting to a new requirement. The starter code is deliberately unfinished: you will write the implementation. A passing setup check does not mean an exercise is solved.

| Open when | File | What you do with it |
|---|---|---|
| Now | **This page** | Get oriented, set up, then start the first task |
| Setting up | [STARTERS](STARTERS.md) | Follow exact commands to run the optional JS or Ruby starter |
| First practice | [Event summary](exercises/01-event-summary.md) | Read the requirements, then implement and test them in your editor |
| After practice | [Practice log](PRACTICE-LOG.md) | Record one strength, one bottleneck, one next adjustment |
| Choosing the next session | [Plan](PLAN.md) | Pick the schedule that fits the time before your interview |
| Reviewing a weak skill | [Study topics](STUDY-TOPICS.md) | Select a targeted refresher; this isn't mandatory cover-to-cover reading |
| Full mock / interview day | [Playbook](INTERVIEW-PLAYBOOK.md) | Rehearse collaboration, AI use, tests and Git handoff |
| Checking the evidence | [Research](RESEARCH.md) | See official requirements, anecdotes and remaining unknowns |

[Mock interviewer instructions](MOCK-INTERVIEWER.md) are for me or another practice partner. Leave them closed initially so the extension requirements stay unseen. [Review](REVIEW.md) records what was checked when building the pack; you don't need to study it.

## 1. Open the folder in the environment you normally code in

Open the pack from your usual WSL terminal:

```sh
cd ~/dev/interviews/shopify-pairing-prep
code .
```

Use VS Code's WSL integrated terminal and your existing Codex setup. The full path is `/home/dev/dev/interviews/shopify-pairing-prep`.

Choose Ruby, JavaScript, or TypeScript based on which you can implement, test and debug most comfortably today. The starter folders are optional conveniences, not language recommendations. If using VS Code, open this file and use **Open Preview to the Side** from the command palette.

## 2. What “check the tools” actually means

Work through these checks once, without an interview timer:

1. **Can you run code and see a failing test?** Open [STARTERS](STARTERS.md), choose your language, and follow its commands. It identifies the implementation file, test file, expected result and a reversible intentional failure. If your usual project already has a working test harness, use it instead.
2. **Can you work comfortably while sharing?** Turn on editor line numbers, make terminal output readable, and open a private Google Meet in Chrome to check microphone and screen sharing. You should be able to show both code and test output.
3. **Can you use your normal AI tool?** Open it in the same setup and confirm it responds. During practice you may ask it for implementation help, but you still review, run and explain the code. Keep the mock coach and coding assistant roles distinct: ask the coach for requirements/feedback, the coding assistant for bounded implementation help.
4. **Can you hand code over?** Run `git --version`. Before interview day, rehearse clone/edit/commit/push in your own disposable practice repository. This pack is a local folder inside your jobs workspace, not a separate GitHub repository. Don't commit or push the whole jobs folder. You can start the first coding exercise before arranging the remote rehearsal; see [the handoff checklist](INTERVIEW-PLAYBOOK.md#setup-before-the-day).

**Setup is done when you can edit → run → see a useful failure → restore a passing check, and your sharing/AI tools work.** Remote Git authentication is a separate check to finish before interview day. If a command fails, paste the command and error here; we'll fix that specific blocker rather than reinstall everything.

## 3. Start the first exercise with me

Open [the event-summary prompt](exercises/01-event-summary.md). Keep the prompt on one side and your implementation/test files on the other. In the supplied starters, those are `starter-js/solution.cjs` and `solution.test.cjs`, or `starter-ruby/solution.rb` with your chosen test harness.

Send:

> I'm ready for the event-summary exercise in [language], using [IDE and AI tool]. My interview is [date/time]. Act as my pairing partner: help clarify requirements, let me write and run code, and reveal only one extension after the baseline works. Don't solve it for me unless I ask. Let's start untimed while I get oriented, then agree on a 30-minute practice window.

We'll first agree on one input/output example. You'll implement a small part, run it, then add tests and behavior. You can use AI as you normally would. Tell me what you changed and share code/test output when you want review; don't assume I can see unsaved editor changes or your screen.

At the end, we'll identify one useful next step. You don't have to complete every requirement for this diagnostic to help.

## After setup: your first practice session

1. **0–10 min: choose your strongest language.** Use Ruby if you can implement, test, and debug most fluently in it; use JavaScript/TypeScript if that's currently easier. Shopify's stack isn't the deciding factor. Make this choice once.
2. **10–30 min: use the setup walkthrough below and [the exact starter commands](STARTERS.md).** If you already completed setup, move straight to the exercise.
3. **30–60 min: do [the event-summary diagnostic](exercises/01-event-summary.md).** Use your normal AI tool, in small steps. Stop at 30 minutes even if unfinished: this is a diagnostic, not a pass/fail test.
4. **60–75 min: break and brief review.** Record one strength, one bottleneck, one adjustment in [the practice log](PRACTICE-LOG.md).
5. **75–120 min: target the bottleneck.** If reading/debugging was hard, do [the API rate limiter](exercises/03-api-rate-limiter.md). If implementation was hard, finish and test the diagnostic. If both went smoothly, do the baseline of [the reservation exercise](exercises/02-reservations.md).
6. **120–150 min: consolidate.** Spend 15 minutes on the relevant [study topic](STUDY-TOPICS.md), then choose your next mock from [the plan](PLAN.md). Stop there.

**Resume with this message:**
> Open the Shopify pairing prep pack. My interview is [date/time], and I'm using [language/IDE/AI tool]. Coach me through START-HERE. Give me one task at a time, don't reveal extensions or solutions early, and review the code I actually write. Don't switch back to career-story rehearsal.

## When you need them

- [75-minute playbook and day-of checklist](INTERVIEW-PLAYBOOK.md)
- [Study priorities](STUDY-TOPICS.md) · [Research and confidence levels](RESEARCH.md)
- [Mock interviewer instructions](MOCK-INTERVIEWER.md) — hand these to your coach
- [Critic review and validation record](REVIEW.md)

Remember the sequence: **example → small implementation → run → explain → extend**. You don't need polished narration or a perfect first design.

Optional tasks live in [Bonus exercises](exercises/bonus/README.md).
