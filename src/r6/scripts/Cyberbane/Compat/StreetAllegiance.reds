// Cyberbane - Street Allegiance
//
// Street Allegiance (Choose Your Gang) keeps the gangs the player picks Neutral or Friendly to V: every quarter second it
// sets their people's attitude to V and stops the game's hostility helpers between them and V. It knows them by their
// record's gang, so it holds Cyberbane's own people of those gangs too: a crew sent after V, a Rival, a war party would
// arrive and stand there. So Cyberbane takes the player's choice as its own answer for those gangs: a chosen gang is
// Allied (its Friendly mode) or Neutral (its Neutral mode), in CBGangView, the one place a gang's stance is decided, over
// anything set by hand under How gangs see you. Nothing is sent at V in their name, no war is started with them, and a
// war already on ends there.
//
// Its choices are read from Mod Settings, where it keeps them, by their labels (Settings/ModSettingsBridge.reds): no
// reflection, nothing named of Street Allegiance's, nothing at all without it.

public func CBSaMod() -> CName = n"Street Allegiance"

// The gang each of its switches holds, by the switch's label; n"" for a label that is not a gang.
func CBSaGangOf(label: CName) -> CName {
  if Equals(label, n"Maelstrom") { return n"Maelstrom"; }
  if Equals(label, n"BARGHEST (Phantom Liberty)") || Equals(label, n"BARGHEST") { return n"Barghest"; }
  if Equals(label, n"The Mox") { return n"Mox"; }
  if Equals(label, n"Voodoo Boys") { return n"VoodooBoys"; }
  if Equals(label, n"Tyger Claws") { return n"TygerClaws"; }
  if Equals(label, n"Scavengers") { return n"Scavengers"; }
  if Equals(label, n"6th Street") { return n"SixthStreet"; }
  if Equals(label, n"Valentinos") { return n"Valentinos"; }
  if Equals(label, n"Animals") { return n"Animals"; }
  if Equals(label, n"Wraiths") { return n"Wraiths"; }
  if Equals(label, n"Aldecaldos") { return n"Aldecaldos"; }
  return n"";
}

// The view Street Allegiance holds a gang at, in CBGangView's terms (1 Allied, 3 Neutral), or 0 when it holds nothing
// of theirs. Read from the last look (CBStreetAllegianceTick), so it costs one search of a short list.
public func CBStreetAllegianceView(faction: CName) -> Int32 {
  let rt = CyberbaneRuntime.Get();
  if !IsDefined(rt) || ArraySize(rt.saGangs) == 0 {
    return 0;
  }
  return ArrayContains(rt.saGangs, faction) ? rt.saView : 0;
}

public func CBStreetAllegianceHolds(faction: CName) -> Bool {
  return CBStreetAllegianceView(faction) != 0;
}

// Looked at every few seconds: what the player has chosen in Street Allegiance, and a war on a gang they have chosen
// ends.
public func CBStreetAllegianceTick(sys: ref<CyberbaneSystem>, game: GameInstance) -> Void {
  let rt = CyberbaneRuntime.Get();
  if !IsDefined(rt) {
    return;
  }
  // Not installed: nothing asked at all once that is known. Mod Settings builds its list of mods as scripts load, so a mod
  // missing from it once the list is up stays missing until the game is started again.
  if rt.saAbsent {
    return;
  }
  let labels: array<CName>;
  let values: array<Int32>;
  if !CBModSettingsReadMod(CBSaMod(), labels, values) {
    ArrayClear(rt.saGangs);
    let mods = CBModSettingsMods();
    if !CBModSettingsPresent() || (ArraySize(mods) > 0 && !ArrayContains(mods, CBSaMod())) {
      rt.saAbsent = true;
    }
    return;
  }
  if !rt.saFound {
    rt.saFound = true;
    CBLog.Info(n"Compat", "Street Allegiance found: the gangs chosen there are held at peace with V by Cyberbane too.");
  }
  let on = true;
  let friendly = false;
  let gangs: array<CName>;
  let i = 0;
  let n = Min(ArraySize(labels), ArraySize(values));
  while i < n {
    let label = labels[i];
    if Equals(label, n"Enable Street Allegiance") {
      on = values[i] != 0;
    } else {
      if Equals(label, n"Gang relationship") {
        friendly = values[i] == 1;
      } else {
        let gang = CBSaGangOf(label);
        if IsNameValid(gang) && values[i] != 0 && !ArrayContains(gangs, gang) {
          ArrayPush(gangs, gang);
        }
      }
    }
    i += 1;
  }
  if !on {
    ArrayClear(gangs);
  }
  let changed = ArraySize(gangs) != ArraySize(rt.saGangs) || rt.saView != (friendly ? 1 : 3);
  for g in gangs {
    if !ArrayContains(rt.saGangs, g) {
      changed = true;
    }
  }
  rt.saGangs = gangs;
  rt.saView = friendly ? 1 : 3;
  if changed {
    CBLog.Info(n"Compat", s"Street Allegiance holds \(ArraySize(gangs)) gangs \(friendly ? "friendly" : "neutral") to V.");
  }
  // A war with a gang V now stands with ends: their people would stand in the field and never fight.
  if !IsDefined(sys) {
    return;
  }
  for g in gangs {
    let front = CBGangWarFront(game, g);
    if IsDefined(front) {
      CBWarEnd(sys, game, front, CBWarEndAllegiance(), CBGameSeconds(game));
    }
  }
}
