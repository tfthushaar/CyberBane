<#
.SYNOPSIS
  Turns V's recorded takes into the OGGs Cyberbane ships for AudioXL.

.DESCRIPTION
  Each line of the list is "name|female .wem depot path|male .wem depot path" (from vlines.json, see README.md).
  The takes are pulled out of the game's English voice archives with WolvenKit CLI, decoded with vgmstream and
  encoded with ffmpeg the way the shipped ones are: Vorbis, mono, 48 kHz, about 96 kbps. Each comes out as
  cyberbane_v_<name>_f.ogg and _m.ogg, and the script prints how long the longer of the two runs, for
  Reactions/TalkVoice.reds.

.EXAMPLE
  ./tools/voice/make_takes.ps1 -List takes.txt -Work C:\temp\takes -Out src\red4ext\plugins\AudioXL\sounds\Cyberbane
#>
param(
  [Parameter(Mandatory = $true)][string]$List,
  [Parameter(Mandatory = $true)][string]$Work,
  [Parameter(Mandatory = $true)][string]$Out,
  [string]$GameDir = 'D:\SteamLibrary\steamapps\common\Cyberpunk 2077',
  [string]$WolvenKit = 'C:\Users\Admin\Tools\WolvenKit.Console-9.1.0\WolvenKit.CLI.exe',
  [string]$DotnetRoot = 'C:\Users\Admin\Tools\dotnet10',
  [string]$Vgmstream = 'C:\Users\Admin\Tools\vgmstream\vgmstream-cli.exe',
  [string]$Ffmpeg = 'ffmpeg',
  [string]$Ffprobe = 'ffprobe'
)
$ErrorActionPreference = 'Stop'
$env:DOTNET_ROOT = $DotnetRoot

$rows = @()
foreach ($line in Get-Content -LiteralPath $List) {
  if ($line.Trim().Length -eq 0 -or $line.StartsWith('#')) { continue }
  $p = $line.Split('|')
  if ($p.Count -ne 3) { throw "Not name|female|male: $line" }
  $rows += [pscustomobject]@{ Name = $p[0].Trim(); F = $p[1].Trim(); M = $p[2].Trim() }
}

# One extraction for every take, from both the base game's and Phantom Liberty's voice archive.
New-Item -ItemType Directory -Force -Path $Work, $Out | Out-Null
$files = $rows | ForEach-Object { [IO.Path]::GetFileName($_.F); [IO.Path]::GetFileName($_.M) } | Sort-Object -Unique
$rx = '(' + (($files | ForEach-Object { [regex]::Escape($_) }) -join '|') + ')$'
foreach ($a in @('content\lang_en_voice.archive', 'ep1\lang_en_voice.archive')) {
  $arc = Join-Path $GameDir "archive\pc\$a"
  if (Test-Path -LiteralPath $arc) {
    & $WolvenKit extract $arc -o $Work -r $rx | Out-Null
  }
}

foreach ($r in $rows) {
  $longest = 0.0
  $shortest = 999.0
  foreach ($v in @(@('f', $r.F), @('m', $r.M))) {
    $wem = Join-Path $Work $v[1]
    if (-not (Test-Path -LiteralPath $wem)) { throw "Not extracted: $($v[1])" }
    $wav = [IO.Path]::ChangeExtension($wem, '.wav')
    & $Vgmstream -o $wav $wem | Out-Null
    $ogg = Join-Path $Out "cyberbane_v_$($r.Name)_$($v[0]).ogg"
    & $Ffmpeg -v error -y -i $wav -ac 1 -ar 48000 -c:a libvorbis -b:a 96k $ogg
    $secs = [double](& $Ffprobe -v error -show_entries format=duration -of csv=p=0 $ogg)
    if ($secs -gt $longest) { $longest = $secs }
    if ($secs -lt $shortest) { $shortest = $secs }
  }
  Write-Host ("{0,-20} {1:0.0} s" -f $r.Name, $longest)
  # A few of the game's files hold more than their line (a whole scene's worth of readings): listen before shipping.
  if ($longest -gt 2.0 * $shortest) { Write-Warning "$($r.Name): one voice runs $shortest s, the other $longest s. Pick another line." }
}
