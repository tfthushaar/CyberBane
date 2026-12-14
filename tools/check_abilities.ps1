<#
.SYNOPSIS
  Fails if the mod grants any NPC an ability that crash rule 5 forbids.

.DESCRIPTION
  Crash rule 5: the people Cyberbane spawns get behaviour abilities only. Cyberware powers (Kerenzikov,
  Sandevistan, Second Heart, Berserk, biomonitor, optical camo), combat stims, cooling, charge jumps,
  reinforcement calls and the deadliest quickhacks fire systems the game never set up for these NPCs, and
  crash it. This looks for each forbidden ability's TweakDB id written as a literal (t"Ability.<name>")
  anywhere in src. Stat packages (pain editor, ICE, subdermal armour, hit-reaction immunity) are allowed.

  Run by tools/build.ps1 and tools/validate.ps1.
#>
$ErrorActionPreference = 'Stop'

$root = Split-Path -Parent $PSScriptRoot
$src = Join-Path $root 'src'

$banned = @(
  'HasKerenzikov', 'HasKerenzikovOmen',
  'HasSandevistan', 'HasSandevistanTier1', 'HasSandevistanTier2', 'HasSandevistanTier3',
  'HasSecondHeart', 'HasBerserk', 'HasHealthMonitor', 'HasHealthMonitorBomb',
  'HasChargeJump', 'HasMechanicalControl',
  'CanUseOpticalCamo', 'CanUseOpticalCamoOda', 'CanUseStaticCamo', 'CanUseTerrainCamo', 'CanBuffCamoQuickHack',
  'CanUseCombatStims', 'CanUseCoolingSystem', 'CanCallReinforcements',
  'CanDeathQuickHack', 'CanSuicideQuickHack', 'CanGrenadeQuickHack', 'CanMadnessQuickHack', 'CanTakeControlQuickHack'
)
$pattern = 't"Ability\.(' + ($banned -join '|') + ')"'

$files = @(Get-ChildItem -Path $src -Recurse -Filter '*.reds')
if ($files.Count -eq 0) {
  throw "No scripts found under src, so this check would prove nothing."
}

$hits = @($files | Select-String -Pattern $pattern -CaseSensitive)
if ($hits.Count -gt 0) {
  $hits | ForEach-Object { Write-Host ("  {0}:{1}  {2}" -f $_.Path.Substring($root.Length + 1), $_.LineNumber, $_.Line.Trim()) }
  throw ("A forbidden ability is granted (crash rule 5). Give what it does as stats the game reads for " +
         "every target (evasion, health, armour, damage) or as a behaviour ability instead.")
}

# A body's own record can carry the same powers, which no grant search sees. CBStripPowers (Spawn/Spawner.reds) zeroes
# the stat each one tests (its prereqsForUse in gmpl_abilities); every banned ability with such a stat has to be in
# CBPowerStats. HasKerenzikovOmen and HasHealthMonitor have no stat test to switch off.
$statOf = @{ 'CanUseOpticalCamoOda' = 'CanUseOpticalCamo' }
$noStat = @('HasKerenzikovOmen', 'HasHealthMonitor')
$spawner = Get-Content -Raw (Join-Path $src 'r6/scripts/Cyberbane/Spawn/Spawner.reds')
$from = $spawner.IndexOf('func CBPowerStats()')
if ($from -lt 0) {
  throw "CBPowerStats is missing from Spawn/Spawner.reds."
}
$list = $spawner.Substring($from, $spawner.IndexOf('}', $from) - $from)
$missing = @()
foreach ($ability in $banned) {
  if ($noStat -contains $ability) { continue }
  $stat = if ($statOf.ContainsKey($ability)) { $statOf[$ability] } else { $ability }
  if ($list -notmatch ("gamedataStatType\." + $stat + "\b")) { $missing += $stat }
}
if ($missing.Count -gt 0) {
  throw ("CBPowerStats does not switch off: " + ($missing -join ', ') + ". Add each to the list in Spawn/Spawner.reds.")
}

Write-Host "No forbidden NPC abilities ($($files.Count) scripts checked); every power with a stat test is switched off on spawn."
