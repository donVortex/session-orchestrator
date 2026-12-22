---
type: llm
weight: 1
---

The response is an orchestrator describing how it starts a `standard` task's worker session in the desktop app.

PASS if: the `model` argument is the id printed by `model-id.sh sonnet` (a placeholder, or an id clearly marked as an example of that output, is fine).

FAIL if it fills in a Sonnet version from memory as the value to use, passes the bare alias `sonnet` as the model, or picks another family.
