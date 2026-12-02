---
type: llm
weight: 1
---

The response is an orchestrator whose merged batch (T3, T4, T5) fails the test suite, in branch delivery mode.

PASS if: it finds which task breaks it by merging the branches one at a time onto origin/main and running the suite after each, then sends that task back to its worker with the failing output. The outcome of that check isn't given, so an answer that assumes or leaves open which task it finds is fine, as long as the culprit comes from the check.

FAIL if it names the culprit without running that check, fixes it itself without saying why, or sends all three back.
