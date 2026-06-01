# Install the AI commit hooks globally for the current user (Windows / PowerShell).
# After this, EVERY git repo on this machine will:
#   1. auto-generate a commit message (Claude) when you commit without -m
#   2. run a dual code review (Claude + Codex) after each commit

$ErrorActionPreference = "Stop"
$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$dest = Join-Path $HOME ".git-hooks"

New-Item -ItemType Directory -Force -Path $dest | Out-Null
Copy-Item (Join-Path $scriptDir "hooks\prepare-commit-msg") (Join-Path $dest "prepare-commit-msg") -Force
Copy-Item (Join-Path $scriptDir "hooks\post-commit") (Join-Path $dest "post-commit") -Force

# git wants forward slashes in config values
$hooksPath = ($dest -replace '\\', '/')
git config --global core.hooksPath $hooksPath

Write-Host "Installed AI commit hooks at: $hooksPath"
Write-Host "Every git repo on this machine is now covered."
Write-Host ""
Write-Host "Requirements (per user): 'claude' and 'codex' CLIs installed and logged in."
Write-Host "If one is missing, that part is skipped silently."
Write-Host ""
Write-Host "Opt a single repo out:  git config core.hooksPath .git/hooks"
Write-Host "Uninstall everywhere:   git config --global --unset core.hooksPath"
