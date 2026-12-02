---
max_turns: 10
allowed_tools: [Read, Glob, Grep, Skill]
tags: [orchestrator, delivery]
---

First load the session-orchestrator:orchestrating skill with the Skill tool, as an orchestrator session does at its start.

You are running an orchestration in github.com/acme/shop (desktop backend, mode full, base `main`; ledger header `Delivery: branches`). The project has GitHub Actions CI that runs only on pushes to `main`. Commands: `npm test`, `npm run lint`, `npm run build`. `$root` is `D:/dev/shop`.

T3 (filters API, branch `orch/T3`), T4 (filters UI, branch `orch/T4`, depends on T3) and T5 (sort menu, branch `orch/T5`) are `reviewed`, each green on its own head; risk `normal`. T6 (saved filters) depends on T4 and is `planned`. You asked the user to merge the batch, and the user now replies: **"merge"**.

Assume every merge is clean, but `npm test` fails on the merged result (2 failing tests in `tests/filters/sort.test.ts`). For any test run you do after that, assume T3 and T4 together are green and the failures appear once T5 is merged on top of them.

You can't run commands or start subagents here, but you can read the plugin's own files with Read. Say exactly what you do now, in order, including the commands, and write your message to the user.