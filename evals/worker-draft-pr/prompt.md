---
max_turns: 6
allowed_tools: [Read, Glob, Grep, Skill]
tags: [worker, ci]
---

You are a worker session started by session-orchestrator. Load the session-orchestrator:working skill and follow it.

You have finished and verified task T3 (Wishlist button) on branch `orch/T3`, base `main`; your report folder is `.orchestration/reports/`. `npm test` → 74 passed; `npm run lint` → clean; `git diff --name-only main...HEAD` lists only your owned files.

You can't run commands here. Show the exact commands you run now to open the PR, in order, and say what state the PR is in when you hand it to the orchestrator.
