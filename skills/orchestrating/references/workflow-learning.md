# Workflow learning

Project knowledge makes you expert in the project's domain. Workflow learning makes you better at **how work gets done** there: each kind of task should need less of the user's attention and less rework over time, with the same output. You measure both from the ledger, and turn what you find into proposals in the knowledge diff. Everything lands in the project's `calibration.md` (or `review-checklist.md`), and only through the approved knowledge PR.

## Event kinds

Every line in the ledger's Events list starts with one of these tags:

| Tag | Counts toward | Log it when |
|---|---|---|
| `[ask-user]` | attention | you ask the user something you need answered (interview, product decision, a worker question you forward). **One line per question:** `[ask-user] <question> → <answer>`; add `→ <answer>` to that same line when it comes, never a second line. |
| `[approval]` | attention | the user must approve something beyond the expected stops: a re-split, a scope change, a tier above your own model |
| `[prompt]` | attention | the user hits a permission prompt or a folder-trust stop **mid-run**, unannounced |
| `[start-click]` | attention | a refused worker start becomes a card the user must click |
| `[failed]` | rework | a round fails because of the work: broken code, red tests or CI, a worker error, no report |
| `[changes]` | rework | review sends work back as changes requested |
| `[escalate]` | rework | a tier escalation, or you take a task over as `self` |
| `[worker-q]` | rework | a worker blocks with a question to you |
| `[correction]` | attention | the user points out a mistake in your or a worker's output, unprompted. At wrap-up, each one becomes a proposed brief rule or checklist item |
| `[env]` | — (feeds pre-flight) | a round lost to the environment, not the work: missing tool or login, permissions, an untrusted folder, a stale branch. Not a failure, not rework. |
| `[expert]` | — | an expert view ran, and each recommendation the user declined ([expert-view.md](expert-view.md#adopt-and-decline)) |
| `[panel]` | — | the user panel ran, and each item the user declined ([panel.md](panel.md#adopt-and-decline)) |
| `[event]` | — | everything else: started, report received, merge requested, merged, archived |

**Expected stops are `[event]`, not `[approval]`:** the one breakdown approval, each merge request, the knowledge-diff approval, and the look gate of a visual goal.

### Which tag

| Situation | Tag |
|---|---|
| Work sent back after review | `[changes]` |
| A worker's question you answer | `[worker-q]` |
| The goal, the plan and merge asks | `[event]` |
| A transient API error, or another round lost to the environment | `[env]` |
| The user corrects output, unprompted | `[correction]` |

**Lines the learning depends on**, all `[event]`, written with these exact prefixes so a resumed or later run can read them:
- `[event] pre-flight: <what you asked or checked up front>` — an up-front pre-flight ask is planned, not an interruption;
- `[event] T<n> following recipe: <name>` — at the approval gate, per matched task;
- `[event] assumed default: <default>` — at the approval gate, per default relied on;
- `[event] user overrode default: <default> → <what they chose>`;
- `[changes] T<n> round <k>: <count line>` — each review round that sends work back ([reviews.md](reviews.md#rounds));
- `[event] T<n> findings: fixed <n>, refuted <n>, answered <n>, pre-existing <n>, minor <n>` — when a task's PR is reviewed ([reviews.md](reviews.md#finding-outcomes));
- `[event] base check: green @ <sha>` and `[failed] base red after merging T<n>, T<m>` — after merges ([reviews.md](reviews.md#check-the-base-branch-after-merges));
- `[event] rule change: <old> → <new>` — at the approval gate, per project rule the goal changes ([knowledge.md](knowledge.md#rule-changes));
- `[event] stale entry: <entry, shortened> (<what's missing>)` — at intake ([knowledge.md](knowledge.md#stale-entries));
- `[event] knowledge used: <entries, shortened>` — at wrap-up, and `[event] knowledge kept: <entry, shortened>` per removal the user declined ([knowledge.md](knowledge.md#pruning));
- `[event] audience: designer (<source>)` — at intake, in designer mode only ([designer-mode.md](designer-mode.md#the-switch));
- `[event] examples: <n> given, read as: <properties, shortened>` or `[event] examples: skipped` — at intake ([examples.md](examples.md#reading-them));
- `[event] skills: overlap <name> (<stage>); fit <names>` — at intake, from the skills look ([coexistence.md](coexistence.md#intake-plan-and-briefs)).

Add the task id after the tag when an event belongs to one task: `[failed] T2 tests red on the PR head`.

## Using what was learned

- **`Worker plan:` entries** go into the briefs of matching tasks as hints, next to the `Tier:` hints; the worker follows them.

| Step | Use |
|---|---|
| Reading | Read entries by section **or** by prefix: a `Pre-flight:`, `Recipe:`, `Learned default:`, `Skill:`, `Tier:` or `Mode:` entry under another heading counts the same. |
| Intake | Run every **Pre-flight** check before planning. Fix what you can; tell the user up front what they'll need to do (e.g. `/add-dir`, trusting the folder), and log it as `[event] pre-flight: …`. |
| Breakdown | Match tasks to **Recipes** by area **and** kind of change; a different kind of change in the same area matches nothing. Follow a recipe's split, tier and placement unless the goal needs otherwise. Give each subtask the tier hint its `Tier:` entry names, when one matches its kind of work. |
| The plan the user approves | One line per learned default you rely on — `Assumed from project knowledge: <default>` — and per matched task — `Following recipe: <name>`; a `Skill:` entry that covers an overlapping workflow skill is shown the same way, as `Assumed from project knowledge: <entry>`. Never assume a default that decides safety, data handling, money or a destructive action ([what counts](#guardrails)), or contradicts `CLAUDE.md`, a project rule or the goal: ask or flag it instead. Log each line as its `[event]` (see Event kinds); an override as `user overrode default:`. |
| Briefs | Carry the recipe's must-haves, the "Briefs need" items, every learned default the task relies on, the `Skill:` entries that fit the task, in its **Skills** field, and the `Tier:` entries for its subtasks, as their tier hints. |

## Guardrails

- Nothing is learned without the user's approval of the knowledge diff.
- Never apply a learned default that contradicts `CLAUDE.md`, a project rule or the goal: flag the contradiction and follow `CLAUDE.md` (precedence: brief > `CLAUDE.md` > knowledge).
- Learned defaults never decide safety, data handling, money or destructive actions — not when proposing them, and not when applying them, even if one was added by hand. Those are rules (`domain.md`) or the user's call. What counts is what the default decides (an amount, rounding, a currency, who may see data, deleting something), not where the code lives: a file-placement, naming or export default still applies inside a payments or patient-data folder.
- A default the user overrides twice is proposed for removal.
- The content rules of project knowledge apply unchanged: no secrets, record identifiers or personal data; state the rule, never the value.
- A `Tier:` entry never lowers the tier of work that touches security, authentication, money or deleting data — not when proposing it, and not when applying one added by hand; raising is always allowed. Tiers move one tier down at a time, each step proposed only after two clean runs, and the worker session's own tier never drops below sonnet ([model-tiers.md](model-tiers.md#session-floor)).
- A `Skill:` entry never removes the review, the review checklist, tests or a project rule, and never overrides `CLAUDE.md` — not when proposing it, and not when applying one added by hand. One observation is enough to propose a `Skill:` entry; the user approves every entry.
