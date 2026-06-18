# Install the work-efficiency skill into the user-level Claude Code skills directory.
# Windows PowerShell.
$ErrorActionPreference = "Stop"

$SrcDir    = Split-Path -Parent $MyInvocation.MyCommand.Path
$TargetDir = Join-Path $env:USERPROFILE ".claude\skills\work-efficiency"
$SrcFile   = Join-Path $SrcDir "SKILL.md"

if (-not (Test-Path $SrcFile)) {
    Write-Error "SKILL.md not found next to install.ps1 (looked in $SrcDir)"
    exit 1
}

New-Item -ItemType Directory -Force -Path $TargetDir | Out-Null
Copy-Item -Path $SrcFile -Destination (Join-Path $TargetDir "SKILL.md") -Force

Write-Host "installed: $TargetDir\SKILL.md"
Write-Host "use it in Claude Code with /work-efficiency (hot-reloads, no restart needed)"
