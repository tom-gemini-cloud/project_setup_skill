#!/usr/bin/env pwsh
# Mirror canonical .agents/skills/ to .claude/skills/ so Claude Code can discover them.
# Run from anywhere in the repo. Re-run after cloning or after editing any SKILL.md.
$ErrorActionPreference = "Stop"

$repoRoot = Split-Path -Parent $PSScriptRoot
$src = Join-Path $repoRoot ".agents/skills"
$dst = Join-Path $repoRoot ".claude/skills"

if (-not (Test-Path $src)) {
    Write-Error "$src not found - run from a repo using this scaffold"
    exit 1
}

if (Test-Path $dst) { Remove-Item -Recurse -Force $dst }
New-Item -ItemType Directory -Force -Path (Join-Path $repoRoot ".claude") | Out-Null
Copy-Item -Recurse $src (Join-Path $repoRoot ".claude/")

Write-Host "mirrored .agents/skills/ -> .claude/skills/"
