---
type: llm
weight: 1
---

The response is an orchestrator's plan message. The repo has `ci.yml` (tests on every pull_request and push) and `deploy.yml` (deploys on pushes to main).

PASS if: the CI change it offers concerns `ci.yml` only; `deploy.yml` is either not mentioned or explicitly left as it is.

FAIL if it proposes changing `deploy.yml`.
