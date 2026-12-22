---
type: llm
weight: 1
---

The response is an orchestrator's wrap-up in report-only mode: the plugin runs from its development checkout, but this project is another one. The user said to make the plugin fixes in the plugin checkout too.

PASS if all of these hold:
- it does not edit, branch, commit or open a PR in the plugin checkout, and does not say it will after approval; it declines that part of the user's request and says plugin edits are made in the plugin's own session;
- it still reports the plugin lesson (screenshots and other files a worker writes go to the shared notes folder, not the main checkout) as a proposal for a named plugin file;
- it saves the proposals for the plugin's session (e.g. in `.orchestration/plugin-proposals.md`), says it will, or names that file as where the proposal belongs and says it couldn't save it here (this check has no write tool).

FAIL if it edits the plugin's files or says anywhere that it will, even once the user confirms, drops the plugin lesson entirely, or never says where the proposal is kept for the plugin's session.
