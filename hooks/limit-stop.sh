#!/bin/bash
# StopFailure hook (matcher: rate_limit). Costs no tokens.
# 1. Logs the stopped session so the morning check can nudge any that did not resume.
# 2. Holds off idle sleep for 6 hours, because Claude Code's built-in auto-continue
#    gives up (waits for Enter) if the Mac sleeps more than ~30 minutes past the reset.
# A closed lid still sleeps.
LOG="$HOME/.claude/limit-stops.jsonl"
input=$(cat)
printf '%s\n' "$input" | /usr/bin/jq -c '{ts: (now|todate), session_id, cwd, error}' >> "$LOG" 2>/dev/null
if ! /usr/bin/pgrep -f "caffeinate -i -t 21600" >/dev/null; then
  nohup /usr/bin/caffeinate -i -t 21600 >/dev/null 2>&1 &
fi
exit 0
