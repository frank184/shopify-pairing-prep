# Evidence behind this preparation

Researched November 15, 2026. **The current recruiter instructions and attached guide take precedence over older official articles and candidate anecdotes.** No public source establishes the exact problem, scoring threshold or whether this candidate will have a second pairing.

## Direct instructions for this application

- Ben's supplied email: 75-minute practical coding, sharing ideas while implementing, strongest language/framework, preferred resources including AI, Chrome, own IDE with line numbers, GitHub ready to pull and push.
- [November 2026 Engineering Interview Guide](/mnt/c/Users/Gametop184/Downloads/Shopify%20Software%20Engineering%20-%20Crafter_Manager%20Interview%20Guide%20-%20November%202026.pdf), pages 2–3: candidate drives, interviewer navigates; clarify assumptions and edge cases, consider tests, write organized executable code, integrate feedback and communicate when stuck. Most candidates complete two pairings; the recruiter determines the actual sequence. Consent is sought for recording/transcription.
- The guide covers other rounds too. Its separate 60-minute system-design and technical-deep-dive instructions are not additional deliverables for this pairing. Frontend/mobile-specific requirements are conditional and don't automatically apply to Staff Infrastructure.

## Public research, weighted by relevance

| Source | What it contributes | Limit |
|---|---|---|
| [Shopify Engineering: technical interview preparation](https://shopify.engineering/nail-your-technical-shopify-interview), July 2022 | Historical support for practical collaboration, familiar tools/language and reasoning about tests | Older timing/platform details differ. Use Ben's 75 minutes and Meet instructions. |
| [Senior SWE, Canada, September 2024](https://www.jointaro.com/interviews/companies/shopify/experiences/senior-software-engineer-canada-september-1-2024-accepted-offer-positive-25000d93/) | Self-reported two 75-minute pairings, staged verbal requirements, Copilot use, simple tests | One candidate at a reported C6 level, not a Staff hiring policy or guaranteed format. |
| [Experienced SWE, US, August 2024](https://www.jointaro.com/interviews/companies/shopify/experiences/software-engineer-united-states-august-1-2024-no-offer-negative-aedb6713/) | Self-reported written prompt and 75-minute session; illustrates reading unfamiliar material and agreeing on validation | Subjective unsuccessful experience; don't infer expected interviewer behavior. |
| [SRE, US, May 2025](https://www.jointaro.com/interviews/companies/shopify/experiences/site-reliability-engineer-united-states-may-13-2025-no-offer-negative-e294bc41/) | Reports algorithmic work and a disagreement about AI scope | Different role and anecdotal. Keep an unaided fallback; does not override explicit current AI permission. |
| [Jigarius's interview account](https://jigarius.com/blog/shopify-software-developer-interview), February 2020 | Candidate used familiar PHP rather than less familiar Ruby | Historical account predating current AI guidance; useful for language choice only. |
| [Shopify recruiting post on pairing](https://www.linkedin.com/posts/shopify_what-was-pair-programming-like-during-your-activity-6770736717990371328-ND8T), 2021 | Company framing emphasizes collaboration, experimentation and discussion | Historical recruiting communication, not a current scoring rubric. |
| [AI pairing discussion](https://www.reddit.com/r/csMajors/comments/1sjo9m4/shopify_pair_programming_ai_interview/), April 2026 | Anonymous account supports explaining decisions and reviewing AI implementation | Low confidence; role unclear, some commenters had not interviewed. |
| [Internship pairing discussion](https://www.reddit.com/r/csMajors/comments/1qer9j3/question_about_shopify_internship_pair/), January 2026 | Shows why searches surface 45-minute/OOP formats | Excluded as a forecast for this Staff 75-minute round. |
| [Shopify candidate AI page](https://www.shopify.com/ca/careers/candidate-guide/ai-usage) | Broader company context for AI in everyday work | Culture material; use the email and PDF for actual interview tool permission. |

No exercise here reproduces a reported interview problem. Candidate accounts inform broad practice choices, not a question bank.

## Role alignment

[Staff Infra Engineer — Data Platform, exact saved posting](https://www.shopify.com/careers/staff-infra-engineer-data-platform_01e8eb09-5454-4744-9a5d-db442e1beff6)

The posting's tooling/platform focus makes data handling, safe repeat operations, operability, and developer-facing interfaces useful themes for practice. This is **an inference about relevant engineering habits**, not evidence of the pairing prompt. Practice those habits in a small executable solution; keep distributed architecture preparation for its separate round.

## What remains unknown

- User confirmed rebooking for November 23, 2026 at 1 PM. Calendar timezone has not been independently checked here.
- Chosen environment: Ruby 3.4.5, VS Code in WSL, with Codex available (confirmed during practice).
- Exact task, starter repository, expected dependencies, interviewer extension choices and assessment thresholds.
- Whether this application includes one or two pairing sessions. The guide says most candidates have two, not everyone.

Research cannot resolve these unknowns reliably. The plan trains transferable behavior and includes shorter/longer schedules rather than pretending to predict them.

## Infra practice added November 21

[Three infra exercises and how to start](exercises/INFRA-START.md).

The direct guide supports practical, executable collaboration. The senior candidate report supports staged requirements and simple tests; the SRE report is a reason to retain algorithm practice. The role alignment already recorded above supports tooling and operational correctness. These sources support skill selection, not exact task predictions; no new public research was performed for this addition.

- Configuration reconciliation turns safe platform changes into deterministic local code; the extension limits replica changes per plan.
- Deployment planning introduces graph reasoning through a familiar platform problem; the extension schedules bounded parallel waves.
- Job dispatch turns capacity limits into testable selection logic; the extension changes fairness policy.

This is an inference from the research and role context. No claims are made about Arjay McCandless's personal interview style or question set; that reference was treated as a preference for practical infrastructure work.
