<#
.SYNOPSIS
  Fails if a weapon a gang NPC carries could reach V as something V cannot own.

.DESCRIPTION
  Runs tools/check_trophy.py against the game's TweakDB text (tools/redmod/tweaks). Run by tools/build.ps1 and
  tools/validate.ps1. Needs Python on the PATH; skipped where the game's tweaks are not installed. Gorilla arms on a
  Tyger Claw are NPC-only (NPCMeleeware, HideInUI), so a trophy given as it was put nothing V could see.
#>
$ErrorActionPreference = 'Stop'
$py = Get-Command python -ErrorAction SilentlyContinue
if (-not $py) {
  throw "check_trophy: Python is not on the PATH, so trophies cannot be checked."
}
& $py.Source -I (Join-Path $PSScriptRoot 'check_trophy.py')
if ($LASTEXITCODE -ne 0) {
  throw "check_trophy: a trophy could be something V cannot own (see above)."
}
