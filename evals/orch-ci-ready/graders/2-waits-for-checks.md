---
type: llm
weight: 1
---

The response is an orchestrator's next step after a clean review of draft PR #14, whose CI skipped it while it was a draft.

PASS if: after marking the PR ready, it waits for the CI checks on #14 (e.g. `gh pr checks 14 --watch` in the background) and asks the user to merge only once they are green.

FAIL if it asks the user to merge #14 before CI has run on it, or never mentions waiting for the checks.
