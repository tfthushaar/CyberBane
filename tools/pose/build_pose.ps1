<#
  Builds src/archive/pc/mod/Cyberbane.archive from the readable source beside this script.

  It holds one file, cyberbane\poses\hands_up.ent: an empty game object with one workspot, the game's own
  base\workspots\common\ground\generic__stand_ground__hands_up__03.workspot. Somebody who gives up to V is played into it
  (Spawn/LivingStreet.reds, Surrenders), so they stand with their hands up.

  Needs WolvenKit.CLI 9.1 and the .NET 10 runtime:
    -Cli   path to WolvenKit.CLI.exe       (default: $env:USERPROFILE\Tools\WolvenKit.Console-9.1.0\WolvenKit.CLI.exe)
    -DotNet folder holding dotnet 10       (default: $env:USERPROFILE\Tools\dotnet10; leave empty for a machine install)
#>
param(
  [string]$Cli = (Join-Path $env:USERPROFILE 'Tools\WolvenKit.Console-9.1.0\WolvenKit.CLI.exe'),
  [string]$DotNet = (Join-Path $env:USERPROFILE 'Tools\dotnet10')
)
$ErrorActionPreference = 'Stop'
$here = Split-Path -Parent $MyInvocation.MyCommand.Path
$root = Split-Path -Parent (Split-Path -Parent $here)
if (-not (Test-Path $Cli)) { throw "WolvenKit.CLI not found at $Cli" }
if ($DotNet -and (Test-Path $DotNet)) { $env:DOTNET_ROOT = $DotNet }

$work = Join-Path ([System.IO.Path]::GetTempPath()) ('cb_pose_' + [guid]::NewGuid().ToString('N'))
$pack = Join-Path $work 'Cyberbane'
New-Item -ItemType Directory -Force $pack | Out-Null
try {
  # Every .json under the source folder becomes its CR2W file at the same depot path.
  $src = Join-Path $here 'Cyberbane'
  Get-ChildItem $src -Recurse -Filter *.json | ForEach-Object {
    $rel = $_.FullName.Substring($src.Length + 1)
    $outDir = Join-Path $pack (Split-Path -Parent $rel)
    New-Item -ItemType Directory -Force $outDir | Out-Null
    & $Cli convert deserialize $_.FullName -o $outDir -v Minimal
    if ($LASTEXITCODE -ne 0) { throw "deserialize failed: $rel" }
  }
  $dest = Join-Path $root 'src\archive\pc\mod'
  New-Item -ItemType Directory -Force $dest | Out-Null
  & $Cli pack $pack -o $dest -v Minimal
  if ($LASTEXITCODE -ne 0) { throw 'pack failed' }
  $made = Join-Path $dest 'Cyberbane.archive'
  if (-not (Test-Path $made)) { throw "no archive at $made" }
  & $Cli archive $made -l -v Minimal
  Write-Host "OK: $made"
} finally {
  Remove-Item -Recurse -Force $work -ErrorAction SilentlyContinue
}
