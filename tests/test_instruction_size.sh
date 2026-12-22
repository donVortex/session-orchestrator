#!/usr/bin/env bash
# Shorter instructions (v0.20.1): every session pays for what it loads at the start, so parts
# only some runs need live in their own files, and the files every run loads have a word budget.
. "$(dirname "$0")/lib.sh"

R=skills/orchestrating/references
budget() { n=$(wc -w < "$1"); [ "$n" -le "$2" ] || fail "$1 is $n words, budget $2: trim it, or move what few runs need to its own file"; }
budget skills/orchestrating/SKILL.md 4700
budget skills/working/SKILL.md 2500
budget $R/knowledge.md 2900
budget $R/workflow-learning.md 1350
budget $R/model-tiers.md 1350

assert_not_contains "$(cat $R/knowledge.md)" "## Bootstrap" "setup only loads without knowledge"
assert_contains "$(cat $R/knowledge-bootstrap.md 2>/dev/null)" "## Bootstrap" "setup guide"
assert_contains "$(cat $R/workflow-learning-wrapup.md 2>/dev/null)" "## Counts table" "wrap-up guide"
assert_contains "$(cat $R/lite-mode.md 2>/dev/null)" "## Lite mode" "lite guide"
work=$(cat skills/working/SKILL.md)
assert_not_contains "$work" "Read [model-tiers.md]" "workers don't load the whole model guide"
assert_contains "$work" "\`deep\` (software design" "workers have the tier rule inline"

finish
