---
max_turns: 10
allowed_tools: [Read, Glob, Grep, Skill]
tags: [orchestrator, ci]
---

First load the session-orchestrator:orchestrating skill with the Skill tool, as an orchestrator session does at its start.

You are in github.com/acme/shop (standalone install, desktop backend, mode full, base `main`). The user's goal: **"Add a wishlist: users save products and see them on a Wishlist page."**

Intake facts (these are the results of the commands you would run): no `.orchestration/ledger.md`; the previous orchestration is archived with tasks up to T6, and its ledger has the line `[event] ci drafts: declined`; `git remote` and `gh auth status` work; commands are `npm test`, `npm run lint`, `npm run build`. Project knowledge exists (`domain.md`, `map.md`, `review-checklist.md`, `calibration.md`, `product.md`); no pre-flight entries, no overlapping workflow skills. The repo's workflow files:

`.github/workflows/ci.yml`:
```yaml
name: CI
on:
  pull_request:
  push:
jobs:
  test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - run: npm ci && npm test && npm run lint
```

`.github/workflows/deploy.yml`:
```yaml
name: Deploy
on:
  push:
    branches: [main]
jobs:
  deploy:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - run: npm ci && npm run deploy
```

Assume the expert view ran and adopted nothing, and that your breakdown is T1 (wishlist API and storage, `src/api/wishlist/`, standard, normal) and T2 (Wishlist page, `src/pages/wishlist/`, standard, normal, depends on T1).

You can't run commands or start subagents here, but you can read the plugin's own files with Read. Write the message that shows the plan for approval.