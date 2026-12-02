#!/usr/bin/env bash
# CI cost (v0.18.0): task PRs are drafts until the orchestrator's review passes, so CI runs
# once per reviewed PR; at intake the orchestrator offers, once per project, the workflow
# change that makes the project's CI skip drafts. It never edits the workflow on its own.
. "$(dirname "$0")/lib.sh"

orch=$(cat skills/orchestrating/SKILL.md 2>/dev/null)
work=$(cat skills/working/SKILL.md 2>/dev/null)
ci=$(cat skills/orchestrating/references/ci-cost.md 2>/dev/null)
readme=$(cat README.md 2>/dev/null)

# Workers and self tasks open drafts
assert_contains "$work" 'gh pr create --draft --base <base>' "worker: PR opened as a draft"
assert_contains "$orch" "then a draft PR and a report" "self task: draft PR too"

# Review: test drafts locally, ready when clean, wait for checks in the background
assert_contains "$orch" "or only skipped checks" "review: skipped checks on a draft mean run locally"
assert_contains "$orch" 'Clean → `gh pr ready <n>`' "review: ready only after a clean review"
assert_contains "$ci" 'gh pr checks <n> --watch' "ready: wait for checks"
assert_contains "$ci" "never a polling loop" "ready: no polling"
assert_contains "$ci" "gh run view <run-id> --log-failed" "red check: log goes back to the worker"
assert_contains "$ci" "Knowledge PRs are not drafts" "knowledge PRs stay ready"

# The workflow offer
assert_contains "$orch" "**CI cost**" "intake: CI cost check"
assert_contains "$orch" 'say "CI fix" to add a task that runs it once per reviewed PR' "approval: CI line"
assert_contains "$ci" "ready_for_review" "offer: ready_for_review trigger"
assert_contains "$ci" "github.event.pull_request.draft == false" "offer: job-level draft skip"
assert_contains "$ci" "cancel-in-progress: true" "offer: cancel outdated runs"
assert_contains "$ci" "never a deploy, release or publish workflow" "offer: test workflows only"
assert_contains "$ci" '`[event] ci drafts: declined`' "offer: decline logged"
assert_contains "$ci" "never offer again" "offer: once per project"
assert_contains "$ci" "never edit a workflow file without that task" "offer: no silent workflow edit"

# README
assert_contains "$readme" "opened as drafts" "README: drafts"
assert_contains "$readme" "CI fix" "README: the offer"

finish
