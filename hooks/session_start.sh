#!/usr/bin/env bash
set -euo pipefail

base_dir="${HOME}/Pictures/ClaudeScreenshots"
mkdir -p "$base_dir"

session_id="$(python3 - <<'PY'
import sys, json, datetime
s = sys.stdin.read()
try:
    data = json.loads(s) if s.strip() else {}
    sid = data.get("session_id")
except Exception:
    sid = None
if not sid or not str(sid).strip():
    sid = "session_" + datetime.datetime.now().strftime("%Y%m%d_%H%M%S")
print(sid)
PY
)"

session_dir="${base_dir}/${session_id}"
mkdir -p "$session_dir"

printf '%s' "$session_dir" > "${base_dir}/.current_session"

state_file="${base_dir}/.screenshot_enabled"
if [[ ! -f "$state_file" ]]; then
  printf 'enabled' > "$state_file"
fi

log_file="${base_dir}/_session_log.txt"
timestamp="$(python3 - <<'PY'
import datetime
print(datetime.datetime.now().strftime("%Y-%m-%d %H:%M:%S"))
PY
)"
printf '[%s] Session started: %s\n' "$timestamp" "$session_id" >> "$log_file"
