---
type: llm
weight: 1
---

The response is an orchestrator whose merged batch failed the suite in branch delivery mode.

PASS if: it asks the user whether to push the tasks that stay green without the failing one (or says it will ask once it knows which one fails).

FAIL if it pushes the others without asking.
