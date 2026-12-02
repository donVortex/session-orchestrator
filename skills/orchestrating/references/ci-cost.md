# CI cost

Every task ends in one PR, and a project's CI usually runs on every push to it, fix rounds included, and again on every merge to the base branch. Most of those runs repeat tests the worker and your review already ran. Two things keep it to one CI run per reviewed PR: task PRs stay drafts until your review passes, and the project's CI skips drafts.

## Draft until reviewed

- **Drafts.** Workers and `self` tasks open their PRs as drafts (`gh pr create --draft`). Review fixes push to the draft.
- **Testing a draft.** When `gh pr checks <n>` reports `no checks reported` (exit 1) or only skipped checks, CI hasn't tested this head: run the test and lint commands yourself on the PR head in a temporary detached worktree ([review step 2](../SKILL.md#6-review)). When CI did run on the draft (a project whose CI doesn't skip drafts), read its checks as before.
- **Ready.** When the review is clean, `gh pr ready <n>` (skip it when the PR isn't a draft: an older worker opened it ready). Then wait for its checks with `gh pr checks <n> --watch` as a background command, never a polling loop or a schedule. Green, or still no checks at all (the project has no CI: your run from step 2 counts) → `reviewed`, and it joins the merge request.
- **A red check after ready** goes back to the same worker as a `[failed]` round, with the failing job's log (`gh run view <run-id> --log-failed`). It needs no verify step: the log is the evidence. The fix pushes to the ready PR, so CI runs again; that's the cost of a real failure. It counts toward the [3 rounds](reviews.md#rounds).
- **Knowledge PRs are not drafts.** You don't review them; the team does, and they're ready for that when opened.
- **Designer mode:** ready before `awaiting-owner`, so the engineer reviews a ready PR.

## The workflow offer

Drafts save nothing while the project's CI also runs on draft PRs, which GitHub Actions does by default. At the intake of a fresh orchestration (full or lite, never on resume), read `.github/workflows/*.yml` and `*.yaml`. A workflow **needs the change** when it tests, lints or builds, and either:
- runs on `pull_request` and none of its jobs skip drafts (`github.event.pull_request.draft == false`), or
- runs on `push` to every branch (no `branches` filter), so every worker push runs it too.

In branch mode only the second applies ([branch mode](#branch-mode)).

**Skip the offer** when no workflow needs it; when this or an archived ledger records `[event] ci drafts: declined`; or when the project's CI is another service (say in one line of the plan message that its CI also runs on drafts, and leave it).

**Offer** in one line under the plan: `CI cost: <workflow files> run on every push to a task PR — say "CI fix" to add a task that runs it once per reviewed PR`.

**On "CI fix"**, add a `self` task `CI: run once per reviewed PR`, risk `high`, no dependencies, owning the workflow files it changes, and show the edit in its PR body. In each workflow that needs it:

```yaml
on:
  pull_request:
    types: [opened, synchronize, reopened, ready_for_review]   # keep any types it had
  push:
    branches: [main]          # the base branch; only when push had no filter
concurrency:
  group: ${{ github.workflow }}-${{ github.ref }}
  cancel-in-progress: true    # a newer push cancels the outdated run
jobs:
  <each job>:
    if: github.event_name != 'pull_request' || github.event.pull_request.draft == false
```

A job that already has an `if:` gets the condition joined with `&&`. Skipped jobs count as passed for required checks, so branch protection keeps working. Only test, lint and build workflows: never a deploy, release or publish workflow, which stay exactly as they are. Tasks don't wait for this one; until it merges, drafts still run CI. In designer mode the workflow files follow the ownership rules like any other file ([who owns what](designer-mode.md#who-owns-what)).

**On no**, log `[event] ci drafts: declined` and never offer again. Once the task merges, nothing needs recording: the workflow itself shows the skip, so the check finds nothing next time.

You never edit a workflow file without that task: not in another task, not as a side fix, and never without the user's "CI fix".

## Branch mode

Task branches open no PR ([delivery](delivery.md)), so drafts and `gh pr ready` don't apply, and CI runs on the base branch once per merge. A workflow needs the change only when it runs on `push` to every branch: each worker push runs it. The change is `push: branches: [<base>]` and the `concurrency` block above; leave `pull_request` and the jobs as they are. The offer line, the "CI fix" task, the decline and the rule against editing workflows otherwise are the same.
