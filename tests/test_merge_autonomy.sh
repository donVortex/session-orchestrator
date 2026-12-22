#!/usr/bin/env bash
# Merging and autonomy (v0.17.0): the orchestrator merges only when the user hands merging
# over in so many words; "work autonomously" isn't that. On the desktop backend, worker
# starts happen on the user's own turns, the plan says how later waves start, and a change
# of placement after a refused start is told to the user in the reply.
. "$(dirname "$0")/lib.sh"

orch=$(cat skills/orchestrating/SKILL.md 2>/dev/null)
desk=$(cat skills/orchestrating/references/backend-desktop.md 2>/dev/null)
know=$(cat skills/orchestrating/references/knowledge.md skills/orchestrating/references/knowledge-bootstrap.md 2>/dev/null)
readme=$(cat README.md 2>/dev/null)

# Merging only when handed over explicitly
assert_contains "$orch" "**Never merge yourself** unless the user has handed merging over in so many words" "merge: explicit hand-over only"
assert_contains "$orch" '"Work autonomously", "until done" or "don'"'"'t wait for me" don'"'"'t count' "merge: autonomy isn't a hand-over"
assert_contains "$orch" '`[event] user handed over merging: "<their words>"`' "merge: hand-over logged with their words"
assert_contains "$orch" "only after your review passes and its checks are green" "merge: only reviewed, green PRs"
assert_contains "$know" "unless the user handed merging over" "knowledge PRs: same rule"
assert_contains "$readme" "It never merges on its own, unless you tell it" "README: user merges"
assert_contains "$readme" '"work autonomously" isn'"'"'t enough' "README: autonomy doesn't hand over merging"

# Starts on the user's own turns
assert_contains "$orch" "start workers on a turn that began with the user's own message" "dispatch: starts on user turns"
assert_contains "$orch" "in the foreground" "dispatch: subagents a start waits on run in the foreground"

# The plan says how later waves start
assert_contains "$orch" 'say "all here" to run them in this session instead' "approval: later-wave line"

# A placement change after a refused start is told, not only logged
assert_contains "$desk" "say so in one line of your reply, not only in the ledger" "refused start: tell the user"

finish
