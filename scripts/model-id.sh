#!/usr/bin/env bash
# Prints the full model id an alias stands for right now, e.g. for the desktop app's model field.
#   model-id.sh <opus|sonnet|haiku|fable>
# It asks Claude Code with one tiny call (no tools, no settings, no project context), so the answer
# follows Claude Code's own latest version and any ANTHROPIC_DEFAULT_*_MODEL pin in the environment.
# Exit: 1 no answer (nothing on stdout), 2 usage.
# Env: CLAUDE_BIN (default: claude).

case "${1:-}" in
  opus|sonnet|haiku|fable) family=$1 ;;
  *) echo "usage: model-id.sh <opus|sonnet|haiku|fable>" >&2; exit 2 ;;
esac

id=$("${CLAUDE_BIN:-claude}" -p "Reply ok" --model "$family" --effort low --tools "" \
  --strict-mcp-config --setting-sources "" --system-prompt "Reply ok" --output-format json \
  < /dev/null 2>/dev/null | grep -oE "\"claude-$family-[a-z0-9.-]+" | head -n 1 | tr -d '"')

[ -n "$id" ] || { echo "model-id: Claude Code gave no model id for $family" >&2; exit 1; }
echo "$id"
