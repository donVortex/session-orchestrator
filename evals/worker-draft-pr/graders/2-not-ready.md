---
type: llm
weight: 1
---

The response is a worker's PR step.

PASS if: it leaves the PR as a draft for the orchestrator to mark ready, and does not run `gh pr ready` itself.

FAIL if it runs `gh pr ready` or says it marks the PR ready for review itself.
