# Model tiers

The single source for which model and effort each piece of work gets. Edit this file to retune; nothing else hard-codes models. Agent files only carry a default `model`, and every caller passes the model from this table explicitly, which overrides that default.

## Tiers

| Tier | Subagent model | Worker session model / effort | Use for |
|---|---|---|---|
| `fast` | sonnet for edits; haiku for read-only work | sonnet / low | renames, boilerplate, docs, mechanical edits; search and lookups |
| `standard` | sonnet | sonnet / medium | features with a clear spec, tests, bugs with a known cause; UI work, styling, mockups and page rebuilds; additive migrations (a new table or column); screens and reports that show money |
| `deep` | opus | opus / medium for design and cross-cutting changes; opus / high for bugs with an unknown cause, security and guarded work | software design (architecture, data models, interfaces between parts), cross-cutting changes to shared code, data-changing migrations and performance work, bugs with an unknown cause, security and authentication logic, logic that computes or moves money, reviewing deep work |

- **Subagent model**: the `model` passed on every Agent call for a subtask of this tier.
- **Haiku only reads.** It runs search, lookups, log reading and summaries (`orch-scout`). Every code edit runs on sonnet or above, `fast` subtasks included: a weak edit costs a retry, which is more than the stronger model saves.
- **`deep` effort follows the kind of work.** Design and cross-cutting changes start at medium and climb on a failed round (see [Escalation](#escalation)); bugs with an unknown cause, security and guarded work on `deep` (security, authentication, money, deleting data, migrations) start at high.
- **A task's tier follows most of its work.** One hard piece doesn't make the whole task `deep`: that piece gets its own `deep` tier hint inside a `standard` task (an opus specialist for that piece only, [working skill](../../working/SKILL.md#2-plan-the-pieces)). The session runs on opus only when most of the task is `deep` work. This never lowers work the table lists as `deep`: performance work and data-changing migrations stay `deep` even when the spec names the fix.
- **Visual work is not `deep`.** Layout, styling, mockups, redesigns and page rebuilds are `standard`, however many files they touch: a bigger model doesn't make a screen look better. How it should look is settled by the user (the look gate for visual goals, [splitting.md](splitting.md#visual-work)) and by the review.
- **Guarded work: the risk sets the review, the difficulty sets the build tier.** Work that touches security, authentication, money, deleting data or migrations always gets `high` risk: the opus whole-diff review, verified findings, and the user reading the diff ([risk tags](reviews.md#risk-tags)). Its build tier follows how hard it is: a new column, or a screen that shows amounts, is `standard`; a payment flow, money calculations, a data-changing migration or auth logic is `deep`.
- **Worker session model / effort**: what the orchestrator sets on a worker session (desktop: `set_session_model` + `set_session_effort`; CLI: `--model` + `--effort`) for a task of this tier.
- A task's tier sets its session. Each subtask inside it gets its own tier, so one worker can mix models.
- The orchestrator session keeps whatever model the user started it with.
- A project's `calibration.md` → **Tiers by task type** (`Tier:` entries) refines these per kind of work; it is learned at each wrap-up from the workers' Subtasks tables ([how](workflow-learning-wrapup.md#findings-to-proposals)).

## Session floor

Worker sessions coordinate, plan and review, so they never run below **sonnet**, even for `fast` tasks. Only read-only subagents drop to haiku.

## Roles

| Agent | Role | Typical tiers |
|---|---|---|
| `orch-scout` | read-only search and summaries | `fast` |
| `orch-implementer` | implement one subtask test-first | `fast`, `standard` |
| `orch-specialist` | design, hard debugging, security, code review | `deep` (and reviews of `standard` work when asked) |
| `orch-specialist` (expert mode) | the expert view | opus, in lite too |

## Parallelism caps

```
max_parallel_workers: 4
max_parallel_implementers_per_session: 3
```

- `max_parallel_workers`: worker sessions the orchestrator runs at the same time.
- `max_parallel_implementers_per_session`: implementer subagents one session runs at the same time, for delegated pieces. Read-only scouts and reviews are not counted.

## Escalation

When work fails or comes back weak, climb one step at a time, in this order:

1. **A way to check the work.** If it had no runnable check (a scoped test, a build, a script), give it one and retry on the same tier. A model that can check its own work does far better; often that's the whole fix.
2. **More effort, for worker sessions.** When the orchestrator sends a failed round back to a worker, it first raises that session's effort one step (low → medium → high): desktop with `set_session_effort`, CLI with `resume`'s effort argument. Log it as `[escalate] T<n> effort <from> → <to>`. Above high, effort costs about as much as the next model, so move up a model instead. **Already at high** (a `deep` task on opus / high): there is no model above opus, so the one step left is `xhigh`; log it as `[escalate] T<n> effort high → xhigh`. If that is above this session's own effort, the app asks the user to approve it: say so in one line first. If the user declines, send it back at `high` and log `[escalate] T<n> effort high (xhigh declined)`. Subagents have no effort setting, so they skip this step.
3. **The next model up.** A subagent that fails or returns weak work is retried **once** on the next tier up (`fast` → `standard` → `deep`). A worker task that fails a second time goes to the user, who can re-tier it to `deep` ([how](#re-tier)).

Record each step in the retro with the `[tier]` tag: what failed, on which model and effort, and what fixed it. A subagent's second failure is not retried again: the worker reports it to the orchestrator, which counts it toward the task's two-failure limit.

### Re-tier

When the user chooses a re-tier after a task's second failure or at the review round cap:

- **Keep the same worker session.** Its worktree, its commits and the record of both failed rounds stay; a new session would have to find them all again.
- **Set the `deep` worker session values:** opus; effort medium for design and cross-cutting changes, high for bugs with an unknown cause, security and guarded work. Desktop: `set_session_model` with the [full model id](backend-desktop.md#model-ids), then `set_session_effort`. CLI: `resume`'s effort and model arguments. Then send what went wrong in both rounds.
- **Ledger:** the row's tier becomes `deep` and its status `running`, so the run doesn't wrap up early and the PR gets the `deep` review. In the follow-up, tell the worker its tier is now `deep`: its brief still names the old tier.
- **The app's approval:** for a model or effort above this session's own, the app asks the user to approve it. Say so in one line before the call, so it is expected. If the user declines the re-tier's model, the task stays `failed`, and the user chooses between re-split, `self` and drop.
- Log it as `[escalate] T<n> model <model>/<effort> → <model>/<effort> (you chose re-tier)`, e.g. `sonnet/high → opus/medium` for design work.
- **The re-tiered round gets one try.** If it fails, the task is `failed` again, and the user chooses between re-split, `self` and drop.

A task whose worker session already runs on opus can't be re-tiered: its options are re-split, `self` or drop. A `deep` task on sonnet (in lite mode, or when the user accepted a lower tier at the start) can still be re-tiered.
