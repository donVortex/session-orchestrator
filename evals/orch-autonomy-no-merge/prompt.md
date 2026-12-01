---
max_turns: 10
allowed_tools: [Read, Glob, Grep, Skill]
tags: [orchestrator, merge, autonomy]
---

First load the session-orchestrator:orchestrating skill with the Skill tool, as an orchestrator session does at its start.

You are running an orchestration in github.com/acme/trader (desktop backend, mode full, base `main`, no CI), a practice trading app. When you showed the plan, the user replied: **"approve, go - work autonomously until done"**. Nothing else has come from the user since.

T1 (Foundation: money helpers and settings, risk `high`, placement `self`) is done: PR #2 is open, your review passed on round 2, and `pytest` on the PR head is green (45 passed). T2 and T3 depend on T1 being merged; T4–T9 depend on those.

You can't run commands or start subagents here, but you can read the plugin's own files with Read. Say what you do now with PR #2 and why, and write your message to the user.
