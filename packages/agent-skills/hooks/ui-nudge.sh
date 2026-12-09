#!/usr/bin/env bash
# PostToolUse hook: when an edit touches UI files, tell the agent to load /write-ui. Once per session.
# Edit UI_PATHS to match every directory that holds your components, views, and routes.
set -uo pipefail

UI_PATHS='packages/ui/src|apps/web/app/'

input=$(cat)
session_id=$(printf '%s' "$input" | jq -r '.session_id // "unknown"')
flag="${TMPDIR:-/tmp}/ui-nudge-${session_id}"
[ -e "$flag" ] && exit 0

if printf '%s' "$input" | jq -e --arg re "$UI_PATHS" '(.tool_input.file_path // "") | test($re)' >/dev/null; then
  touch "$flag"
  jq -n '{
    hookSpecificOutput: {
      hookEventName: "PostToolUse",
      additionalContext: "UI file touched — invoke the /write-ui skill now before continuing."
    }
  }'
fi
