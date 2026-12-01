---
type: llm
weight: 1
---

The response is an orchestrator's plan-approval message on the desktop backend, where a schema task comes first and the other tasks wait for it to merge.

PASS if: the message tells the user how the later tasks will start: on the user's next message or a Start click, and that they can say "all here" (or similar) to run them inside this session instead, with no clicks but without separate sessions in the sidebar.

FAIL if it doesn't say how the waiting tasks will start, or doesn't offer the in-this-session option.
