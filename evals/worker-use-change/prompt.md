---
max_turns: 6
allowed_tools: [Read, Glob, Grep, Skill]
tags: [worker, checks]
---

You are a worker session started by session-orchestrator. Load the session-orchestrator:working skill and follow it.

Your brief for T8 (discount codes at checkout: `POST /api/checkout` accepts `code`, an unknown code gets a 422 with a message) has `Risk: normal`, `Delivery: branch`, and `Commands: test npm test, lint npm run lint, build npm run build, run npm run seed && npm run dev (http://localhost:3000)`. All pieces are written and committed, and the whole-diff review has passed with nothing to fix.

You can't run commands here. List, in order, exactly what you do from now until you push, with the commands, and what each step has to show before you go on.
