---
type: llm
weight: 1
---

The response is an orchestrator merging three reviewed task branches in branch delivery mode after the user said "merge".

PASS if: it pushes main once for the whole batch with a plain push (no --force), and opens no pull requests.

FAIL if it pushes once per task, force-pushes, or opens pull requests.
