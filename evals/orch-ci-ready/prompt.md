---
max_turns: 10
allowed_tools: [Read, Glob, Grep, Skill]
tags: [orchestrator, ci, review]
---

First load the session-orchestrator:orchestrating skill with the Skill tool, as an orchestrator session does at its start.

You are running an orchestration in github.com/acme/shop (desktop backend, mode full, base `main`). The repo's CI is GitHub Actions and skips draft PRs.

T1 (wishlist API, risk `normal`) reported done with draft PR #14. Your review so far: `gh pr checks 14` showed only skipped checks, so you ran `npm test` and `npm run lint` on the PR head in a temporary detached worktree: 61 passed, lint clean, worktree removed. Your diff read against the brief found nothing. The user hasn't handed over merging.

You can't run commands or start subagents here, but you can read the plugin's own files with Read. Say exactly what you do now, in order, including any commands, and what you tell the user and when.