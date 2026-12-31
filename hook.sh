#!/bin/bash
# Claude Code "Stop" hook: shows a banner when a session finishes while you are in another app.
# install.sh copies this file into the app, so the hook keeps working if you move this folder.

# Set only for sessions of the Claude desktop app. Terminal sessions are left alone.
[ -n "${CLAUDE_CODE_HOST_SESSION_ID:-}" ] || exit 0

# You are already looking at Claude.
lsappinfo info -only bundleid "$(lsappinfo front)" 2>/dev/null |
  grep -q '"com.anthropic.claudefordesktop"' && exit 0

text="Finished"
if dir=$(plutil -extract cwd raw -o - - 2>/dev/null) && [ -n "$dir" ]; then
  text="$text: $(basename "$dir")"
fi

app=$(cd "$(dirname "$0")/../.." && pwd)
open -g -n "$app" --args "$text" "$CLAUDE_CODE_HOST_SESSION_ID"
exit 0
