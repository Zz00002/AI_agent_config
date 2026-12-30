<#
.SYNOPSIS
Portable installer for Antigravity global GEMINI.md and core skills on Windows PowerShell.
Preserves host-specific skills and ~/.agents/hooks.json.
#>
param(
    [switch]$DryRun
)

$ErrorActionPreference = "Stop"
$RepoDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$GeminiDir = Join-Path $env:USERPROFILE ".gemini"
$SkillsDir = Join-Path $env:USERPROFILE ".agents\skills"
$TargetGemini = Join-Path $GeminiDir "GEMINI.md"
$SourceGemini = Join-Path $RepoDir "GEMINI.md"
$Ts = Get-Date -Format "yyyyMMdd_HHmmss"

if (-not $DryRun) {
    New-Item -ItemType Directory -Force -Path $GeminiDir | Out-Null
    New-Item -ItemType Directory -Force -Path $SkillsDir | Out-Null
}

if (Test-Path $TargetGemini) {
    $SrcHash = (Get-FileHash $SourceGemini -Algorithm SHA256).Hash
    $DstHash = (Get-FileHash $TargetGemini -Algorithm SHA256).Hash
    if ($SrcHash -ne $DstHash) {
        $Bak = "$TargetGemini.bak.$Ts"
        if ($DryRun) { Write-Host "[dry-run] Backup $TargetGemini -> $Bak" }
        else { Copy-Item $TargetGemini $Bak -Force; Write-Host "[backup] $Bak" }
    }
}

if ($DryRun) {
    Write-Host "[dry-run] Copy $SourceGemini -> $TargetGemini"
} else {
    Copy-Item $SourceGemini $TargetGemini -Force
    Write-Host "[installed] $TargetGemini"
}

Get-ChildItem -Path (Join-Path $RepoDir "skills") -Directory | ForEach-Object {
    $Dest = Join-Path $SkillsDir $_.Name
    if ($DryRun) {
        Write-Host "[dry-run] Copy $($_.FullName) -> $Dest"
    } else {
        if (Test-Path $Dest) { Remove-Item $Dest -Recurse -Force }
        Copy-Item $_.FullName $Dest -Recurse -Force
        Write-Host "[installed] $Dest"
    }
}

Write-Host "Done. Open a new Antigravity session to load the updated GEMINI.md and skills."
