#!/usr/bin/env bash
# Latest models (v0.19.1): the desktop app takes full model ids, so the plugin asks Claude Code
# what an alias means today instead of writing a version down, where it would go stale.
. "$(dirname "$0")/lib.sh"

MI="$PWD/scripts/model-id.sh"
tmp=$(make_tmp)
export STUB_LOG="$tmp/log"
cat > "$tmp/claude" <<'STUB'
#!/usr/bin/env bash
printf 'ARG=%s\n' "$@" > "$STUB_LOG"
printf '%s' "$STUB_JSON"
exit "${STUB_EXIT:-0}"
STUB
chmod +x "$tmp/claude"
export CLAUDE_BIN="$tmp/claude"

mi() { out=$(bash "$MI" "$@" 2>"$tmp/err" < /dev/null); code=$?; }

# prints the alias's id, whatever other models the call touched
export STUB_JSON='{"result":"ok","modelUsage":{"claude-haiku-9-1":{"inputTokens":2},"claude-sonnet-9-7":{"inputTokens":2}}}'
mi sonnet
assert_eq 0 "$code" "sonnet: exit 0"
assert_eq "claude-sonnet-9-7" "$out" "sonnet: prints the id"
assert_contains "$(cat "$STUB_LOG")" "ARG=sonnet" "asks for the alias"

# a context-window suffix is not part of the id
export STUB_JSON='{"modelUsage":{"claude-opus-9-7[1m]":{"inputTokens":2}}}'
mi opus
assert_eq "claude-opus-9-7" "$out" "opus: suffix dropped"

# no answer: fail and print nothing, never a guess
export STUB_JSON='{"is_error":true,"modelUsage":{}}'
mi sonnet
assert_eq 1 "$code" "no id: exit 1"
assert_eq "" "$out" "no id: empty stdout"
[ -s "$tmp/err" ] || fail "no id: says why on stderr"
export CLAUDE_BIN="$tmp/missing"
mi sonnet
assert_eq 1 "$code" "no claude: exit 1"

mi gpt
assert_eq 2 "$code" "unknown family: exit 2"
mi
assert_eq 2 "$code" "no family: exit 2"

# The skill uses it
desk=$(cat skills/orchestrating/references/backend-desktop.md)
tiers=$(cat skills/orchestrating/references/model-tiers.md skills/orchestrating/references/lite-mode.md)
assert_contains "$desk" 'scripts/model-id.sh <family>' "desktop: resolves the id with the script"
assert_contains "$desk" "never write one from memory" "desktop: no remembered ids"
assert_contains "$tiers" "[full model id](backend-desktop.md#model-ids)" "re-tier: same rule"

# No versioned model name anywhere users or orchestrators read
stale=$(grep -rnE 'claude-(opus|sonnet|haiku|fable)-[0-9]|(Opus|Sonnet|Haiku|Fable) [0-9]' skills agents commands hooks scripts settings README.md)
assert_eq "" "$stale" "no versioned model names"

finish
