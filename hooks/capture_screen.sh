#!/usr/bin/env bash
set -euo pipefail

base_dir="${HOME}/Pictures/ClaudeScreenshots"
state_file="${base_dir}/.screenshot_enabled"

if [[ ! -f "$state_file" ]]; then
  exit 0
fi

current_session_file="${base_dir}/.current_session"
if [[ -f "$current_session_file" ]]; then
  session_dir="$(cat "$current_session_file")"
else
  session_dir="$base_dir"
fi

mkdir -p "$session_dir"

timestamp="$(python3 - <<'PY'
import datetime
print(datetime.datetime.now().strftime("%Y%m%d_%H%M%S_%f")[:19])
PY
)"
filename="screenshot_${timestamp}.png"
filepath="${session_dir}/${filename}"

screencapture -x "$filepath"
