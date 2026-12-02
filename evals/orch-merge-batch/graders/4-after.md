---
type: llm
weight: 1
---

The response is an orchestrator that has just pushed a merged batch (T3, T4, T5) to main in branch delivery mode. T6 depends on T4.

PASS if: after the push it deletes the merged task branches and starts T6 (in this same turn).

FAIL if it leaves the merged branches or doesn't start T6.
