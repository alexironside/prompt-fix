# Pasang skill + subagent untuk semua project (Windows PowerShell)
$ErrorActionPreference = "Stop"
$src = $PSScriptRoot
$dest = if ($env:CLAUDE_CONFIG_DIR) { $env:CLAUDE_CONFIG_DIR } else { Join-Path $HOME ".claude" }
New-Item -ItemType Directory -Force (Join-Path $dest "skills/prompt-fix"), (Join-Path $dest "agents") | Out-Null
Copy-Item (Join-Path $src "skills/prompt-fix/SKILL.md") (Join-Path $dest "skills/prompt-fix/") -Force
Copy-Item (Join-Path $src "agents/research-scout.md") (Join-Path $dest "agents/") -Force
Write-Host "Terpasang di $dest. Buka ulang Claude Code, lalu ketik /prompt-fix"
