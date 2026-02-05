#!/usr/bin/env bash
set -euo pipefail

base_dir="${HOME}/Pictures/ClaudeScreenshots"
current_session_file="${base_dir}/.current_session"

session_dir=""
if [[ -f "$current_session_file" ]]; then
  session_dir="$(cat "$current_session_file")"
fi

log_file="${base_dir}/_session_log.txt"
timestamp="$(python3 - <<'PY'
import datetime
print(datetime.datetime.now().strftime("%Y-%m-%d %H:%M:%S"))
PY
)"

if [[ -n "$session_dir" ]]; then
  session_name="$(basename "$session_dir")"
  screenshot_count=0
  if [[ -d "$session_dir" ]]; then
    screenshot_count=$(ls -1 "$session_dir"/*.png 2>/dev/null | wc -l | tr -d ' ')
  fi
  printf '[%s] Session ended: %s (Screenshots: %s)\n' "$timestamp" "$session_name" "$screenshot_count" >> "$log_file"
else
  printf '[%s] Session ended: (unknown session)\n' "$timestamp" >> "$log_file"
fi
