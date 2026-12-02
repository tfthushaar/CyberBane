<#
.SYNOPSIS
  Fails if an array search or size is handed an array straight from a function call (crash rule 14).

.DESCRIPTION
  Runs tools/check_array_temps.py. Run by tools/build.ps1 and tools/validate.ps1. Needs Python on the PATH.
#>
$ErrorActionPreference = 'Stop'
$py = Get-Command python -ErrorAction SilentlyContinue
if (-not $py) {
  throw "check_array_temps: Python is not on the PATH, so array searches cannot be checked."
}
& $py.Source -I (Join-Path $PSScriptRoot 'check_array_temps.py')
if ($LASTEXITCODE -ne 0) {
  throw "check_array_temps: an array straight from a call (see above)."
}
