#!/usr/bin/env bash
# Stronger checks (v0.20.0): a green suite proves little if the change loosened a test to get
# there, or if nobody used the result. Hard limits that can't be undone are offered as deny rules,
# because an instruction isn't enforcement.
. "$(dirname "$0")/lib.sh"

rev=$(cat skills/orchestrating/references/reviews.md)
work=$(cat skills/working/SKILL.md)
report=$(cat skills/working/report-format.md)
brief=$(cat skills/orchestrating/references/brief-template.md)
spec=$(cat agents/orch-specialist.md)
orch=$(cat skills/orchestrating/SKILL.md)
map=$(cat skills/orchestrating/references/knowledge-templates/map.md)
know=$(cat skills/orchestrating/references/knowledge.md skills/orchestrating/references/knowledge-bootstrap.md)
deny=$(cat skills/orchestrating/references/deny-rules.md 2>/dev/null)
readme=$(cat README.md)

# Weakened tests
assert_contains "$rev" "**A weakened test**" "reviews: weakened test rule"
assert_contains "$spec" "weakened" "specialist: looks for weakened tests"
assert_contains "$work" "never loosen it to get a pass" "worker: failing existing test"
assert_contains "$report" "- Existing tests changed:" "report: changed tests named"

# Using the change
assert_contains "$work" "**Use the change**" "worker: uses the running result"
assert_contains "$work" "one case that should fail" "worker: a should-fail case"
assert_contains "$report" "- Used it:" "report: what was seen"
assert_contains "$brief" 'run `<how to start it' "brief: run command"
assert_contains "$map" "## Running it" "map template: how to start the project"
assert_contains "$know" "## Running it" "knowledge layout: running it"

# Deny rules: offered once, added by the user
assert_contains "$orch" "**Deny rules**" "intake: deny rules bullet"
assert_contains "$orch" 'say "deny rules" to see a short block' "approval: offer line"
assert_contains "$deny" "[event] deny rules: declined" "a no is remembered"
assert_contains "$deny" "Never edit a settings file yourself" "the user adds them"
assert_contains "$deny" "git push *--force" "covers force pushes"
assert_contains "$deny" "PowerShell(" "covers the PowerShell tool"
assert_contains "$readme" "deny rules" "README: deny rules"
assert_not_contains "$readme" "Never a force push, never to your base branch" "README: base branch line is current"

finish
