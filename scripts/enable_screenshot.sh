#!/usr/bin/env bash
set -euo pipefail

base_dir="${HOME}/Pictures/ClaudeScreenshots"
mkdir -p "$base_dir"
printf 'enabled' > "${base_dir}/.screenshot_enabled"

printf 'Screenshot capture enabled.\n'
