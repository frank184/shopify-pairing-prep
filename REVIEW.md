# Review and validation

## Critic round 1 — before drafting

The critic recommended a 150-minute first morning, a diagnostic before a full mock, choosing the most fluent language, and a small syllabus centered on executable code, tests, changing requirements, AI review and Git. It rejected an exhaustive algorithm curriculum, infrastructure trivia, constant narration and a prebuilt framework. These recommendations shaped the pack.

## Critic round 2 — draft review

The critic read the draft and returned two concrete corrections:

- Specify that duplicate valid records count independently in the event-summary baseline; deduplication is then an explicit requirement change.
- Supply a Ruby debugging exercise alongside JavaScript so choosing Ruby doesn't add a translation task.

Both corrections were applied. The critic's final response was interrupted by its usage limit after delivering these findings; this was a partial second-round review, not an unrestricted final approval. The primary agent completed the file/link and starter checks below.

## Validation

Completed November 16, 2026:

- Checked 22 local document/file links: all target files exist, including the source PDF.
- JavaScript starter executed: one environment smoke test passed; one exercise placeholder explicitly skipped. This does not claim an exercise implementation passes.
- A temporary deliberately failing assertion returned a nonzero exit status, confirming failure visibility.
- All three JavaScript files passed syntax checks. The window exercise retains intentional behavioral bugs.
- Ruby starter and Ruby debugging exercise were not executed: Ruby is unavailable in this WSL environment. That does not establish whether Ruby is installed on the Windows host.
- Chrome/Meet sharing and GitHub remote push must still be rehearsed in the user's actual interview environment. No remote repository was created or modified.
- The pack contains 18 files, including three original exercise prompts, optional starters and source notes. No generated exercise solutions are presented as candidate work.

The research agent completed its source comparison separately. Current PDF/email requirements control the pack; public candidate reports are labeled by confidence and relevance.

## WSL move — November 17

Moved the pack to `/home/dev/dev/interviews/shopify-pairing-prep` at the user’s request. Updated setup paths. Interactive WSL shell reports Ruby 3.4.5 and the Ruby smoke check passes; this supersedes the earlier runtime availability note.
