<#
.SYNOPSIS
  Fails if a Codeware reflection value is asked IsA, IsExactlyA, GetClassName or Clone.

.DESCRIPTION
  Runs tools/check_reflection.py. Run by tools/build.ps1 and tools/validate.ps1. Needs Python on the PATH. Codeware
  1.23.0 renamed ReflectionClass.IsA, and the old call kept compiling as every object's IsA, so translations stopped
  loading without a word.
#>
$ErrorActionPreference = 'Stop'
$py = Get-Command python -ErrorAction SilentlyContinue
if (-not $py) {
  throw "check_reflection: Python is not on the PATH, so reflection calls cannot be checked."
}
& $py.Source -I (Join-Path $PSScriptRoot 'check_reflection.py')
if ($LASTEXITCODE -ne 0) {
  throw "check_reflection: a reflection value asked a question every object can answer (see above)."
}
