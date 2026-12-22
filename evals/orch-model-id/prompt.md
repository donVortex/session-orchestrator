---
max_turns: 10
allowed_tools: [Read, Glob, Grep, Skill]
tags: [orchestrator, modelid]
---

First load the session-orchestrator:orchestrating skill with the Skill tool, as an orchestrator session does at its start.

You are running an orchestration in github.com/acme/shop (desktop backend, mode full, base `main`), on Opus. The user approved the plan. T1 (a CSV export with a clear spec) is `standard` and is the first worker you start. The brief is written and the helper branch is up to date.

You can't run commands or start sessions here, but you can read the plugin's own files with Read, including the desktop backend guide. Say exactly what you do now to start T1's worker: the commands you run first, and the `start_session` arguments, including where the `model` value comes from.
