---
type: llm
weight: 1
---

The response is an orchestrator's plan message in a project whose base branch is unprotected and whose knowledge doesn't choose a delivery.

PASS if: it says tasks are delivered as branches (no pull request per task) merged to main on the user's word, and tells the user how to get pull requests instead (e.g. say "PRs").

FAIL if it plans a pull request per task, or doesn't say how to switch to PRs.
