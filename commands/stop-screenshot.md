---
allowed-tools: Bash(*)
description: Disable automatic screenshot capture
---

Run this command to disable screenshot capture:

**macOS/Linux:**
```bash
bash "${CLAUDE_PLUGIN_ROOT}/scripts/disable_screenshot.sh"
```

**Windows (PowerShell):**
```powershell
& "${env:CLAUDE_PLUGIN_ROOT}/scripts/stop-screenshot.ps1"
```

Detect OS and run the appropriate command. On macOS (Darwin) or Linux, use the bash script. On Windows, use PowerShell.

After running this command, no screenshots will be captured until you run `/start-screenshot` again.
