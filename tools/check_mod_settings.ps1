<#
.SYNOPSIS
  Fails if Mod Settings is called outside its bridge, or asked about a mod without the guard.

.DESCRIPTION
  Mod Settings 0.2.24 and older crash when GetCategories is asked about a mod they have no page for, and 0.2.21 is the
  last build for game 2.31. 3.0.6 asked about Street Allegiance on games without it, and every 2.31 player crashed.

  So every call into Mod Settings stays in Settings/ModSettingsBridge.reds, and GetCategories is called only inside
  CBModSettingsCategories, which first checks that the mod is on Mod Settings' own list. A compile cannot catch this:
  the call is valid, it is what Mod Settings does with it that crashes.

  Run by tools/build.ps1 and tools/validate.ps1.
#>
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$src = Join-Path $root 'src/r6/scripts/Cyberbane'
$bridge = Join-Path $src 'Settings/ModSettingsBridge.reds'
$bad = @()
$calls = 0
foreach ($file in Get-ChildItem -Path $src -Recurse -Filter *.reds) {
  $rel = $file.FullName.Substring($src.Length + 1)
  $n = 0
  foreach ($line in [System.IO.File]::ReadAllLines($file.FullName)) {
    $n++
    $code = ($line -split '//')[0]
    if ($code -match '\bModSettings\.\w+\s*\(') {
      $calls++
      if ($file.FullName -ne (Resolve-Path $bridge).Path) {
        $bad += "${rel}:${n}: a call into Mod Settings outside its bridge: $($code.Trim())"
      }
    }
  }
}
# GetCategories only inside the guarded function, from its declaration to the closing brace at the start of a line.
$text = [System.IO.File]::ReadAllText($bridge)
$guard = [regex]::Match($text, '\bfunc\s+CBModSettingsCategories\s*\(')
$guardEnd = if ($guard.Success) { $text.IndexOf("`n}", $guard.Index) } else { -1 }
if (-not $guard.Success -or $guardEnd -lt 0) {
  $bad += "Settings/ModSettingsBridge.reds: CBModSettingsCategories, the guarded call, is missing"
}
foreach ($m in [regex]::Matches($text, '\bModSettings\.GetCategories\s*\(')) {
  $lineStart = $text.LastIndexOf("`n", [Math]::Max($m.Index - 1, 0)) + 1
  $lineText = $text.Substring($lineStart, $m.Index - $lineStart)
  if ($lineText -match '//') { continue }
  if (-not $guard.Success -or $m.Index -lt $guard.Index -or $m.Index -gt $guardEnd) {
    $lineNo = ($text.Substring(0, $m.Index) -split "`n").Count
    $bad += "Settings/ModSettingsBridge.reds:${lineNo}: GetCategories outside CBModSettingsCategories (it crashes Mod Settings 0.2.24 and older for a mod it lacks)"
  }
}
if ($bad.Count -gt 0) {
  Write-Host "Mod Settings is called where it is not guarded:" -ForegroundColor Red
  $bad | ForEach-Object { Write-Host "  $_" -ForegroundColor Red }
  throw "check_mod_settings failed"
}
Write-Host "Mod Settings calls: $calls, all in the bridge, GetCategories only behind the guard."
