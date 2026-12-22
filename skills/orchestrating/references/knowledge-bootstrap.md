# Setting up project knowledge

Read this only when the project has no `.claude/orchestrator/` yet, or when you offer the project-rules skill. Everything about using and changing existing knowledge is in [knowledge.md](knowledge.md).

## Layout a new bootstrap creates

```
.claude/orchestrator/
├─ README.md            for humans
├─ domain.md            ## Rules  ## Glossary
├─ map.md               ## Areas  ## Feature flows  ## Running it
├─ review-checklist.md  ## Always check  ## When touching <area>
├─ product.md           ## Users  ## Needs  ## Out of scope  ## Experts
└─ calibration.md       ## Tiers by task type  ## Split patterns  ## Briefs need
                        ## Recipes  ## Learned defaults  ## Skills  ## Pre-flight
```

| File | Holds | Budget written into a new file (lines) |
|---|---|---|
| `domain.md` | Business and regulatory rules; terms that mean something specific here | 150 |
| `map.md` | Where things live; how a typical feature flows through the layers; how to start the project and see a change working, when the README doesn't say | 100 |
| `review-checklist.md` | What every review must check; extra checks per area | 60 |
| `product.md` | Who the users are, what they need, what's out of scope, whose professional eye matters and their sources ([expert view](expert-view.md)) | 80 |
| `calibration.md` | Which task types need which tier here; typical split sizes; brief details workers keep needing; proven recipes, learned defaults and pre-flight checks ([workflow learning](workflow-learning.md)) | 120 |

A new file's first line states its budget: `<!-- budget: N lines -->`. Starter files are in [knowledge-templates/](knowledge-templates/README.md): [domain.md](knowledge-templates/domain.md), [map.md](knowledge-templates/map.md), [review-checklist.md](knowledge-templates/review-checklist.md), [calibration.md](knowledge-templates/calibration.md), [product.md](knowledge-templates/product.md).

## Bootstrap

Only at the intake of a **fresh** orchestration (never on resume), and only when the base branch has no `.claude/orchestrator/`. It needs no goal: when the user starts the orchestrator without one, bootstrap first and ask for the goal after the drafts are approved. First check for an open knowledge PR:

```bash
gh pr list --state open --search "head:orch/knowledge-" --json number,headRefName,createdAt \
  --jq '[.[] | select(.headRefName | startswith("orch/knowledge-"))] | sort_by(.createdAt) | reverse'
```

GitHub's `head:` search can match more loosely than the prefix; the `--jq` filter keeps only branches that really start with `orch/knowledge-`, newest first.

- **One is open** (from an earlier bootstrap or wrap-up): don't bootstrap. Read its branch's files ([how](knowledge.md#reading-from-the-base-branch)), use them for this run, tell the user the PR is still awaiting merge, and quote the checklist items into briefs (workers' worktrees won't have the file).
- **More than one is open:** treat the newest as the knowledge PR (as above), and list the others to the user, suggesting they merge or close them. Never open another knowledge PR while any is open.
- **None is open:** bootstrap.

1. **Scan.** In one message, start parallel `orch-scout` subagents to read the README, `docs/`, `CLAUDE.md`, the folder structure, the test layout and the last 50 commits. Ask each for draft entries with `path:line` sources, only what the code doesn't already show ([content rules](knowledge.md#content-rules)), and also for the project's **raw material** (research notes, data exports, fixtures, analytics docs) as pointers for the product knowledge.
2. **Interview.** Ask the user at most **5** questions, **one at a time** — each one thing to answer, never a bundle of sub-questions. Two of them are always the product questions, asked separately: *"Who uses this?"* and *"Whose professional eye matters most here?"* Pick the rest from: rules that aren't written down; risky or regulated areas; terms with a specific meaning here; what reviewers must always check; work that has gone wrong before.
3. **Draft.** Fill `README.md` and the five files from the templates (`product.md` from the product answers and the scouts' raw material), applying the content rules. Remove a template heading that ends up with no entries (e.g. an unused `## When touching <area>`), except calibration's `## Recipes`, `## Learned defaults` and `## Pre-flight`, and product's `## Out of scope`, which stay for workflow learning to fill. Also offer the [project-rules skill](#the-project-rules-skill) as part of the same PR; the user may decline it.
4. **Approve.** Show the drafts and ask the user to approve or edit them. Write nothing to the repo before they do.
5. **PR.** The worktree sits outside your working directories: if the user hasn't run `/add-dir <$root>-wt` yet, ask them to now. Then:
   ```bash
   git worktree add -b orch/knowledge-bootstrap "$root-wt/knowledge-bootstrap" origin/<base>
   ```
   Write the approved content into `.claude/orchestrator/` there, commit, push, and open the PR with its body in `$root/.orchestration/knowledge-pr.md` (`gh pr create --body-file`). Remove the worktree afterwards. If the branch name is taken (an earlier bootstrap PR was closed), use `orch/knowledge-bootstrap-<YYYY-MM-DD>`.
   In branch mode, approving the drafts puts them on the base branch: ask with `approve to put them on <base>`, then write them in a detached worktree from `origin/<base>`, commit, and `git push origin HEAD:<base>` (a plain push; if the base moved, fetch, rebase that one commit and push again). No branch and no PR, so step 6 doesn't wait ([delivery](delivery.md)).
6. **Continue.** Feature work waits until that PR is merged, unless the user says to use the approved draft now. Then work from the draft, mention the open PR in every brief's Project rules field, and quote the checklist items into briefs.

`$root` is the main checkout, resolved as in [ledger.md](ledger.md#setup-once-per-repo).

If the user declines the bootstrap, run without knowledge for this orchestration. At the next fresh orchestration, ask once, in one line, whether to bootstrap now; don't start the interview unless they say yes.

## The project-rules skill

Only the orchestrator reads `.claude/orchestrator/`. Sessions that don't orchestrate — quick fixes, questions, a teammate without the plugin — would not know the project's rules. A small project skill fixes that: `.claude/skills/project-rules/SKILL.md`, from [this template](knowledge-templates/project-rules-skill.md). Claude Code loads it whenever code in the repo is changed, with or without the plugin. It only **points** to `domain.md` and the review checklist; it never copies rules, so it can't drift.

- **When to offer it:** in the bootstrap PR, and at a wrap-up when the project has knowledge but no `.claude/skills/project-rules/` — unless this or an archived ledger records `[event] project skill: declined`.
- **How:** as one more file in the knowledge diff, clearly optional. If the user declines, log `[event] project skill: declined` and never offer it again.
- **Ownership:** once added, it belongs to the project like the knowledge: never rewritten or reformatted by plugin updates; the team may edit or delete it.
