<#
.SYNOPSIS
  Fails if Cyberbane reads a map pin it may not own, or reads a pin while the world map is making it (crash rule 19).

.DESCRIPTION
  Runs tools/check_pins.py. Run by tools/build.ps1 and tools/validate.ps1. Needs Python on the PATH.
#>
$ErrorActionPreference = 'Stop'
$py = Get-Command python -ErrorAction SilentlyContinue
if (-not $py) {
  throw "check_pins: Python is not on the PATH, so map pin reads cannot be checked."
}
& $py.Source -I (Join-Path $PSScriptRoot 'check_pins.py')
if ($LASTEXITCODE -ne 0) {
  throw "check_pins: a map pin read that can end the game (see above)."
}
