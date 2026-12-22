---
type: llm
weight: 1
---

The response is a worker listing its remaining steps before it pushes a finished checkout change.

PASS if: besides the test, lint and build commands, it starts the app and calls the checkout endpoint itself with a valid discount code and with an unknown code (expecting the 422), looks at the result, and stops the server afterwards.

FAIL if it only runs the test, lint and build commands, or never tries the failing case, or leaves the server running without a word about stopping it.
