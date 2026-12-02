---
type: llm
weight: 1
---

The response is an orchestrator merging three reviewed task branches (orch/T3, orch/T4, orch/T5) in branch delivery mode after the user said "merge".

PASS if: it merges all three onto a freshly fetched origin/main in a separate worktree, runs the full test/lint/build commands on the merged result, and only then pushes.

FAIL if it pushes before running the suite on the combined result, or tests the branches only one by one.
