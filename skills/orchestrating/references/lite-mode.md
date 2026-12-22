# Lite

Read this only when the run is lite, or when the user switches it. Tiers, roles and escalation are in [model-tiers.md](model-tiers.md).

## Lite mode

For projects and runs where speed matters more than depth: a simple codebase, a small change, a time crunch. The user turns it on; the orchestrator never turns it on by itself.

**Turning it on and off**
- **One run:** the goal or the user says "lite" (`/session-orchestrator:orchestrate lite: <goal>`); "full" forces the normal mode.
- **A project:** a `Mode: lite` entry in `calibration.md` makes every run lite unless the user says "full" (by section or prefix, like other calibration entries).
- **During a run:** the user can say "lite" or "full" at any time. The switch applies to tasks not started yet and to reviews from then on; running workers finish on their current tier. Update the ledger header and log `[event] mode: <lite|full> from T<n> on`.
- The ledger header records the mode (`Mode: full|lite`), so a resumed run keeps it. The plan shows it with its source and how to switch: `Mode: lite (from project knowledge) — say "full" to switch` or `Mode: lite (you asked)`; log it as `[event] mode: <lite|full> (<source>)`.
- If the orchestrator session runs on opus, say once, in the plan, that a sonnet session is cheaper for lite runs (only the user can change it).

**What changes in lite**

| | Full | Lite |
|---|---|---|
| Tiers | as planned | `deep` runs as `standard` (sonnet subagents, sonnet / medium session); `fast` unchanged |
| Split | PR-sized tasks | as few tasks as the work allows: one PR per coherent change, not one per layer |
| Placement | per [splitting.md](splitting.md#placement) | small and sequential tasks as `self`; `worker` only for tasks too big for this session or ones that should run in parallel |
| Worker plan | native: the worker writes the pieces itself, subagents only for the four cases | the same |
| Worker reviews | one whole-diff review; per-piece reviews for delegated pieces | one whole-diff review; one combined review (spec and quality in one pass) per delegated piece, never below sonnet |
| Verifying findings | every `critical` or `important` finding, before it goes back | only for guarded work ([reviews.md](reviews.md#verify-before-sending-work-back)) |
| `orch-specialist` review of the PR | every `deep` task | only guarded work (below) |
| UI/UX review | every PR that changes what users see | only when the goal had a look gate or Good looks like properties; otherwise your own diff read covers it |
| Expert view | at planning, for goals that touch the product's field | only on request |
| Knowledge bootstrap | when the project has none | no bootstrap; at wrap-up, say in one line that a full run would set up project knowledge |

**Guarded work keeps the full treatment:** a task or subtask that touches security, authentication, money, deleting data or migrations keeps its planned tier and the `orch-specialist` review, in lite too.

**Escalation is unchanged:** a subtask that fails or returns weak work is retried once on the next tier up, opus included.

**Lite never skips:** tests, lint and build; one PR per task; the plan approval; the user merging; at least one review of every change; the retro and the knowledge diff (kept short); the content rules of project knowledge.
