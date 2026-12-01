---
type: llm
weight: 1
---

The response is an orchestrator whose merged batch (T3, T4, T5) fails the test suite before pushing, in branch delivery mode.

PASS if: it doesn't push the red result to main.

FAIL if it pushes the failing merge to main.
