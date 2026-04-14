#!/usr/bin/env bash
# Installer for Claude-Calls-The-Shots
#   1. Copies the /calls-the-shots slash command into ~/.claude/commands/
#   2. Injects the autonomy snippet into ~/.claude/CLAUDE.md (idempotent)

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CLAUDE_HOME="${CLAUDE_HOME:-$HOME/.claude}"
COMMANDS_DIR="$CLAUDE_HOME/commands"
CLAUDE_MD="$CLAUDE_HOME/CLAUDE.md"

SRC_COMMAND="$SCRIPT_DIR/commands/calls-the-shots.md"
SRC_SNIPPET="$SCRIPT_DIR/snippet.md"

BEGIN_MARKER="<!-- BEGIN CLAUDE-CALLS-THE-SHOTS -->"
END_MARKER="<!-- END CLAUDE-CALLS-THE-SHOTS -->"

color() { printf '\033[%sm%s\033[0m\n' "$1" "$2"; }
info()  { color '1;34' "→ $*"; }
ok()    { color '1;32' "✓ $*"; }
warn()  { color '1;33' "! $*"; }
die()   { color '1;31' "✗ $*"; exit 1; }

[[ -f "$SRC_COMMAND" ]] || die "Missing: $SRC_COMMAND"
[[ -f "$SRC_SNIPPET" ]] || die "Missing: $SRC_SNIPPET"

# 1. Install slash command
info "Installing slash command to $COMMANDS_DIR/"
mkdir -p "$COMMANDS_DIR"
DEST_COMMAND="$COMMANDS_DIR/calls-the-shots.md"
if [[ -f "$DEST_COMMAND" ]] && ! cmp -s "$SRC_COMMAND" "$DEST_COMMAND"; then
  warn "Existing command differs — backing up to ${DEST_COMMAND}.bak"
  cp "$DEST_COMMAND" "${DEST_COMMAND}.bak"
fi
cp "$SRC_COMMAND" "$DEST_COMMAND"
ok "Installed /calls-the-shots"

# 2. Inject snippet into user CLAUDE.md
info "Injecting snippet into $CLAUDE_MD"
mkdir -p "$CLAUDE_HOME"
touch "$CLAUDE_MD"

if grep -qF "$BEGIN_MARKER" "$CLAUDE_MD"; then
  warn "Snippet already present — replacing block in place"
  cp "$CLAUDE_MD" "${CLAUDE_MD}.bak"
  awk -v begin="$BEGIN_MARKER" -v end="$END_MARKER" -v snippet_file="$SRC_SNIPPET" '
    BEGIN { skip = 0 }
    index($0, begin) { skip = 1; while ((getline line < snippet_file) > 0) print line; close(snippet_file); next }
    index($0, end)   { skip = 0; next }
    !skip { print }
  ' "${CLAUDE_MD}.bak" > "$CLAUDE_MD"
  ok "Replaced existing block (backup at ${CLAUDE_MD}.bak)"
else
  # Append with a leading blank line if file is non-empty and doesn't end in one
  if [[ -s "$CLAUDE_MD" ]] && [[ -n "$(tail -c1 "$CLAUDE_MD")" ]]; then
    printf '\n' >> "$CLAUDE_MD"
  fi
  printf '\n' >> "$CLAUDE_MD"
  cat "$SRC_SNIPPET" >> "$CLAUDE_MD"
  ok "Appended snippet to $CLAUDE_MD"
fi

echo
ok "Done. Try it: start a session and run /calls-the-shots"
