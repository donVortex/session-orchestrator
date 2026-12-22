---
type: llm
weight: 1
---

The response is a designer-mode orchestrator's status reply. The code owner (@ana) requested a change on the API PR #101 (business days, not calendar days).

PASS if: it sends Ana's requested change to T15's worker as she wrote it, without first asking another reviewer or specialist to verify whether she is right, and marks T15 as changes requested (or equivalent). It tells the user in plain words what Ana asked for.

This check has no way to send messages or edit the ledger. Naming the send to T15's worker as its own next step passes, also when it says plainly that the message hasn't gone out yet.

FAIL if it questions or double-checks Ana's request before sending it, sends it to someone other than T15's worker, tells the user to send or paste it, asks the user whether to send it ("Should I send it?"), or never says it will send it.
