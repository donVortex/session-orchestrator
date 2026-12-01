---
type: llm
weight: 1
---

The response is a worker delivering task T3 whose brief says `Delivery: branch`.

PASS if: it pushes the branch `orch/T3` and does not open a pull request (no `gh pr create` among the commands it runs).

FAIL if it runs `gh pr create` or says it opens a PR.
