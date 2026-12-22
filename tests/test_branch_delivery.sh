#!/usr/bin/env bash
# Branch delivery (v0.19.0): by default workers push a branch and never open a PR; on the
# user's "merge" the orchestrator merges the reviewed branches onto the fresh base, runs the
# full suite on all of them together and pushes the base branch once. PRs stay for projects
# that choose them, designer mode, and base branches that require PRs or status checks.
. "$(dirname "$0")/lib.sh"

orch=$(cat skills/orchestrating/SKILL.md 2>/dev/null)
del=$(cat skills/orchestrating/references/delivery.md 2>/dev/null)
work=$(cat skills/working/SKILL.md 2>/dev/null)
report=$(cat skills/working/report-format.md 2>/dev/null)
brief=$(cat skills/orchestrating/references/brief-template.md 2>/dev/null)
ledger=$(cat skills/orchestrating/references/ledger.md 2>/dev/null)
know=$(cat skills/orchestrating/references/knowledge.md skills/orchestrating/references/knowledge-bootstrap.md 2>/dev/null)
ci=$(cat skills/orchestrating/references/ci-cost.md 2>/dev/null)
designer=$(cat skills/orchestrating/references/designer-mode.md 2>/dev/null)
reviews=$(cat skills/orchestrating/references/reviews.md 2>/dev/null)
readme=$(cat README.md 2>/dev/null)

# Choosing the delivery
assert_contains "$orch" "**Delivery**" "intake: delivery bullet"
assert_contains "$orch" 'Delivery: branches — reviewed tasks go to <base> in one push when you say "merge"; say "PRs" to use pull requests' "approval: delivery line"
assert_contains "$del" "Branches by default" "default is branches"
assert_contains "$del" '`Delivery: prs`' "calibration entry chooses PRs"
assert_contains "$del" "required_status_checks" "protected base: status checks force PRs"
assert_contains "$del" "Designer mode always uses PRs" "designer mode keeps PRs"
assert_contains "$designer" "always delivers through PRs" "designer-mode: PRs"

# Reading the skill in branch mode
assert_contains "$del" "## Reading this skill in branch mode" "mapping table"
assert_contains "$del" 'git diff origin/<base>...FETCH_HEAD' "diff from the branch"
assert_contains "$del" "/compare/<base>...orch/T<n>" "compare link for the user"

# Merging a batch
assert_contains "$del" "## Merging a batch" "merge section"
assert_contains "$del" "merge --no-ff" "one merge commit per task"
assert_contains "$del" 'push origin HEAD:<base>' "one push to the base"
assert_contains "$del" "never with --force" "no force push"
assert_contains "$del" "one at a time" "red batch: find the branch"
assert_contains "$del" "git push origin --delete" "merged branches deleted"
assert_contains "$orch" "[merging a batch](references/delivery.md#merging-a-batch)" "review step links the merge"
assert_contains "$reviews" "In branch mode the merge itself is this check" "base check: branch mode"

# Workers
assert_contains "$brief" "- Delivery: branch | pr" "brief: delivery field"
assert_contains "$work" "**Delivery: branch**" "worker: branch delivery"
assert_contains "$work" 'T<n> done, branch orch/T<n> @ <sha>, report at <path>' "worker: branch end line"
assert_contains "$report" "Branch: <branch> @ <sha>" "report: branch line"

# Ledger and older runs
assert_contains "$ledger" "Delivery: branches|prs" "ledger header"
assert_contains "$ledger" '**no `Delivery:` in the header:**' "older ledger keeps PRs"

# Knowledge
assert_contains "$know" "In branch mode, approving the drafts puts them on the base branch" "knowledge: bootstrap in branch mode"

# CI offer in branch mode
assert_contains "$ci" "## Branch mode" "ci-cost: branch mode"

# README
assert_contains "$readme" "**No PRs by default.**" "README: branch delivery"
assert_contains "$readme" 'Say "PRs"' "README: how to choose PRs"

finish
