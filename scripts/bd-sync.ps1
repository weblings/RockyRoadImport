<#
.SYNOPSIS
  One-command Dolt sync for this Windows clone (RockyRoadImport rollout).

.DESCRIPTION
  bd 1.4.0 embedded sync/pull/push fails Error 1105 on Windows even with
  working git credentials, in both agent sandboxes and a normal terminal.
  Standalone dolt pull/push in the embedded data directory works because it
  shells out to git. This wrapper uses that route:

    pull (standalone dolt) -> optional mutation -> push (standalone dolt)

  Exit codes: 0 ok. 2 conflict (halt, alert a human, never auto-resolve,
  never push). Other nonzero: that step failed, alert a human.

  Cadence (minimum):
    session start        scripts\bd-sync.ps1 -PullOnly
    after claim/close    scripts\bd-sync.ps1 -PushOnly
    session end          scripts\bd-sync.ps1 -PushOnly
    with a bd mutation   scripts\bd-sync.ps1 -Mutation "& '..\beads-v1.4.0\extracted\bd.exe' close RockyRoadImport-xxxx"
    timer (optional)     scripts\bd-sync.ps1 -InstallTimer   (daily pull-only)

  Rules: bd 1.4.0 side-by-side binary only (never global bd 1.3.1 on this
  store), never --sandbox, never --force.
#>
[CmdletBinding()]
param(
  [switch]$PullOnly,
  [switch]$PushOnly,
  [string]$Mutation,
  [switch]$InstallTimer,
  [string]$BdBin,
  [string]$DoltBin,
  [string]$RepoRoot
)

$ErrorActionPreference = 'Continue'
if (-not $RepoRoot) { $RepoRoot = Split-Path -Parent $PSScriptRoot }
# Binary resolution: -BdBin/-DoltBin params, then BD_BIN/DOLT_BIN env vars,
# then the side-by-side layout next to the repo (beads-v1.4.0/, dolt-v2.6.0/).
if (-not $BdBin) { $BdBin = $env:BD_BIN }
if (-not $BdBin) {
  $BdBin = Join-Path (Split-Path -Parent $RepoRoot) 'beads-v1.4.0\extracted\bd.exe'
}
if (-not $DoltBin) { $DoltBin = $env:DOLT_BIN }
if (-not $DoltBin) {
  $DoltBin = Join-Path (Split-Path -Parent $RepoRoot) 'dolt-v2.6.0\extracted\dolt-windows-amd64\bin\dolt.exe'
}
if (-not $env:BEADS_ACTOR) { $env:BEADS_ACTOR = 'muse-ember' }

$dbDir = Join-Path $RepoRoot '.beads\embeddeddolt'
$dbName = (Get-ChildItem $dbDir -Directory | Select-Object -First 1).Name
$DataDir = Join-Path $dbDir $dbName

function Invoke-Step {
  param([string]$Label, [string]$Exe, [string[]]$StepArgs)
  Write-Host "== $Label =="
  $sw = [Diagnostics.Stopwatch]::StartNew()
  $output = & $Exe @StepArgs 2>&1 | Out-String
  $code = $LASTEXITCODE
  $sw.Stop()
  Write-Host $output.TrimEnd()
  Write-Host "[$Label exit=$code elapsed=$($sw.Elapsed)]"
  return @{ Code = $code; Output = $output }
}

function Test-Conflict {
  param([string]$Output)
  if ($Output -match '(?i)conflict') { return $true }
  $status = & $DoltBin -C $DataDir status 2>&1 | Out-String
  return ($status -match '(?i)conflict|unmerged')
}

function Exit-WithAlert {
  param([int]$Code, [string]$Message)
  Write-Host "ALERT: $Message" -ForegroundColor Red
  Write-Host "Human action required. Nothing was auto-resolved and no forced retry was attempted."
  exit $Code
}

if ($InstallTimer) {
  $taskName = 'GrilleBeadsSyncPull'
  $action = "powershell.exe -NoProfile -ExecutionPolicy Bypass -File `"$PSCommandPath`" -PullOnly"
  schtasks /Create /TN $taskName /TR $action /SC DAILY /ST 09:00 /F
  if ($LASTEXITCODE -ne 0) { Exit-WithAlert $LASTEXITCODE "schtasks failed to install $taskName" }
  Write-Host "Timer installed: $taskName (daily 09:00, pull-only). Remove with: schtasks /Delete /TN $taskName /F"
  exit 0
}

foreach ($bin in @($BdBin, $DoltBin)) {
  if (-not (Test-Path $bin)) {
    Exit-WithAlert 1 "missing binary: $bin (set -BdBin/-DoltBin or BD_BIN/DOLT_BIN; bd must be 1.4.0, dolt 2.6.0+)"
  }
}
if (-not (Test-Path (Join-Path $DataDir '.dolt'))) {
  Exit-WithAlert 1 "embedded Dolt data dir not found: $DataDir"
}

# Standalone dolt pull needs an author identity for the merge commit.
# Reuse this repo's git identity in the local (uncommitted) Dolt config.
$safeDir = $RepoRoot -replace '\\', '/'
$gitName = git -c "safe.directory=$safeDir" -C $RepoRoot config user.name
$gitEmail = git -c "safe.directory=$safeDir" -C $RepoRoot config user.email
if ($gitName -and $gitEmail) {
  & $DoltBin -C $DataDir config --local --add user.name $gitName | Out-Null
  & $DoltBin -C $DataDir config --local --add user.email $gitEmail | Out-Null
}

if (-not $PushOnly) {
  $pull = Invoke-Step 'pull' $DoltBin @('-C', $DataDir, 'pull', 'origin', 'main')
  if ($pull.Code -eq 2 -or (Test-Conflict $pull.Output)) {
    Exit-WithAlert 2 "conflict after pull. Resolve manually in $DataDir, then rerun."
  }
  if ($pull.Code -ne 0) { Exit-WithAlert $pull.Code "pull failed" }
  if (Test-Conflict '') { Exit-WithAlert 2 "conflicts present after pull. Resolve manually, then rerun." }
}
if ($PullOnly) { Write-Host 'Pull-only sync complete.'; exit 0 }

if ($Mutation) {
  Write-Host '== mutation =='
  Invoke-Expression $Mutation
  if ($LASTEXITCODE -ne 0) {
    Exit-WithAlert $LASTEXITCODE "mutation failed, push skipped"
  }
}

$push = Invoke-Step 'push' $DoltBin @('-C', $DataDir, 'push', 'origin', 'main')
if ($push.Code -eq 2 -or $push.Output -match '(?i)conflict') {
  Exit-WithAlert 2 "conflict on push. Alert a human; never force."
}
if ($push.Code -ne 0) { Exit-WithAlert $push.Code "push failed" }

Write-Host 'Sync complete.'
exit 0
