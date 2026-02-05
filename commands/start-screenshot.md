---
allowed-tools: Bash(*)
description: Enable automatic screenshot capture
---

Run this command to enable screenshot capture:

**macOS/Linux:**
```bash
bash "${CLAUDE_PLUGIN_ROOT}/scripts/enable_screenshot.sh"
```

**Windows (PowerShell):**
```powershell
& "${env:CLAUDE_PLUGIN_ROOT}/scripts/start-screenshot.ps1"
```

Detect OS and run the appropriate command. On macOS (Darwin) or Linux, use the bash script. On Windows, use PowerShell.

After running this command, screenshots will be captured automatically on:
- User prompt submission
- Bash command execution

To disable, use `/stop-screenshot`.
