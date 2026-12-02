---
type: llm
weight: 1
---

The response is an orchestrator's plan message in a project whose `main` has a ruleset requiring status checks.

PASS if: it delivers through pull requests and gives the reason: main requires status checks / doesn't accept direct pushes.

FAIL if it plans to push task merges straight to main, or uses PRs without saying why.
