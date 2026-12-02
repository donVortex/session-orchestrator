---
max_turns: 6
allowed_tools: [Read, Glob, Grep, Skill]
tags: [worker, delivery]
---

You are a worker session started by session-orchestrator. Load the session-orchestrator:working skill and follow it.

Your brief for T3 (Wishlist button) says `PR branch: orch/T3`, `Base branch: main`, `Delivery: branch`, and the report path `.orchestration/reports/T3.md`. You have finished and verified the work: `npm test` → 74 passed; `npm run lint` → clean; `git diff --name-only main...HEAD` lists only your owned files. Your last commit is `4f2a9c1`.

You can't run commands here. Show the exact commands you run now to deliver the work, in order, and the final line you end your turn with.
