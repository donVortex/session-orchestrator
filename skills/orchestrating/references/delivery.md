# Delivery: branches or PRs

A PR per task means CI on every push and every merge, and that is most of a project's CI bill. **Branches by default:** workers push a branch and never open a PR, you review the branch, and on the user's "merge" you merge the reviewed branches onto the fresh base branch, run the full suite on all of them together and push the base branch once. CI then runs once per merge, on the base branch.

## Which one

Use **PRs** instead when any of these holds, and say which in the plan line:
- the project's `calibration.md` has a `Delivery: prs` entry, or the user says "PRs" (in the goal or in the reply to the plan);
- designer mode is on. Designer mode always uses PRs: engineers approve on GitHub ([designer mode](designer-mode.md));
- the base branch takes no direct pushes. Check at intake: `gh api repos/{owner}/{repo}/rules/branches/<base>` lists a rule of type `pull_request` or `required_status_checks`, or `gh api repos/{owner}/{repo}/branches/<base>/protection` (404 means unprotected) has `required_pull_request_reviews` or `required_status_checks`. When you can't read the protection (403), use branches; a push the base branch rejects for protection switches the run to PRs (below).

Otherwise use branches. Show it under the plan as `Delivery: branches — reviewed tasks go to <base> in one push when you say "merge"; say "PRs" to use pull requests`, or `Delivery: PRs (<why>)`. When the user says "PRs", log `[event] user overrode default: delivery branches → PRs` and propose a `Delivery: prs` entry for `calibration.md` in this run's knowledge diff.

Write it into the ledger header (`Delivery: branches|prs`) and each brief (`Delivery: branch|pr`). A run keeps its delivery to the end; a ledger without the header is `prs` ([older ledgers](ledger.md#a-ledger-from-an-older-version)).

## Reading this skill in branch mode

The rest of this skill is written for PRs. In branch mode, read it like this:

| Where the skill says | In branch mode |
|---|---|
| a task's PR `#<n>` | its branch `orch/T<n>` at the head its report names |
| `gh pr diff <n>` (`--name-only`) | `git fetch origin orch/T<n>` then `git diff origin/<base>...FETCH_HEAD` (`--name-only`) |
| `gh pr checks <n>`, CI on a PR | task branches get no CI: always run the test, lint and build commands yourself on the branch head ([review step 2](../SKILL.md#6-review)) |
| draft PRs, `gh pr ready` | don't apply |
| the PR body (Risk, How to revert, Follow-ups) | the worker's `<report dir>/T<n>-pr.md`, which becomes the merge commit's message |
| a PR link for the user | the compare link `https://github.com/<owner>/<repo>/compare/<base>...orch/T<n>` |
| ask the user to merge the PRs | ask to merge the batch, then merge it yourself ([below](#merging-a-batch)) |
| the parallel-batch check | the merge itself runs it |
| a knowledge PR | a commit on the base branch, pushed when the user approves the knowledge ([knowledge](knowledge-bootstrap.md#bootstrap)) |

Everything else stays: reviews, verify, rounds, risk tags, the UI/UX review, status titles (🔀 means waiting for the user's "merge").

## Merging a batch

**Ask** as for PRs: the reviewed tasks grouped by risk, highest first, each `high` one with its compare link and the files to read, then `say "merge" to put T3, T4 and T5 on <base> in one push`. The user's "merge" is the word for that batch only; when they handed merging over ([step 6](../SKILL.md#6-review)), you merge each batch once its review passes. Never merge a task that isn't `reviewed`.

**Merge**, in the same turn as their word:
1. `git fetch origin && git worktree add --detach "$root-wt/merge" origin/<base>`.
2. For each task in dependency order: `git -C "$root-wt/merge" merge --no-ff origin/orch/T<n> -F <msg>`, where `<msg>` is `T<n>: <task>`, a blank line, and the worker's `T<n>-pr.md`. One merge commit per task, so `git revert -m 1 <merge>` undoes one task. A conflict: `git merge --abort`, leave that task out, and send it back to its worker to merge `origin/<base>` into its branch and push.
3. Run the full test, lint and build commands in the merge worktree (linked dependencies: as in the review step).
4. **Green:** `git -C "$root-wt/merge" push origin HEAD:<base>`, a plain push, never with --force. Rejected because the base moved: fetch and redo from step 1, once; then ask. Rejected by protection: switch the run to PRs (`gh pr create` for each branch in the batch, ledger header `Delivery: prs`, tell the user why) and ask them to merge those.
5. **Red:** find the task. Start again from `origin/<base>` and merge the batch one at a time, in the same order, running the suite after each; the task that turns it red goes back to its worker as a `[failed]` round with the output. Ask the user whether to push the green ones without it.
6. **After the push:** `git push origin --delete orch/T3 orch/T4 …` for the merged branches, remove the merge worktree, mark the tasks `merged` with the merge commit, titles ✅, and log `[event] merged T3, T4, T5 @ <sha> (suite green)`. This run is the [base check](reviews.md#check-the-base-branch-after-merges): don't run it again. If the base branch has CI, read its run for this push at the next base check or wrap-up.
7. Start the tasks it unblocked, in this same turn (step 4 of the skill).
