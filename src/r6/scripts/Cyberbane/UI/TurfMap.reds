// Cyberbane - Who runs a district, on the game's map
//
// The world map lists a district's gangs from a fixed record. This swaps in who actually holds it now: the row of the gang
// that lost it shows the holder, or, when that gang has no row there (it had taken the district from a gang listed), the
// first row does. V's crew is shown by a record of Cyberbane's own, "Your crew" (tweaks/Cyberbane/map.yaml, with
// TweakXL; without it the old row stays). It is all data: the game draws its own row for the record it is handed, and
// nothing is read but the hovered district's record, the row's record and Cyberbane's books (tools/check_pins.py).

@wrapMethod(WorldMapMenuGameController)
protected cb func OnGangListItemSpawned(gangWidget: ref<inkWidget>, userData: ref<IScriptable>) -> Bool {
  let moved = CBMapGangInstead(GetGameInstance(), this.m_currentHoveredDistrict, userData as Affiliation_Record);
  if IsDefined(moved) {
    wrappedMethod(gangWidget, moved);
    return true;
  }
  wrappedMethod(gangWidget, userData);
  return true;
}

func CBMapGangInstead(game: GameInstance, hovered: gamedataDistrict, listed: ref<Affiliation_Record>) -> ref<Affiliation_Record> {
  if !IsDefined(listed) || !CBTurfWarsOn() {
    return null;
  }
  let rt = CyberbaneRuntime.Get();
  if IsDefined(rt) && rt.HasSettings() && !rt.GetSettings().turfOnMap {
    return null;   // another mod has the map
  }
  let sys = CyberbaneSystem.Get(game);
  let book = CBTurfBook.Get(game);
  let record = MappinUtils.GetDistrictRecord(hovered);
  if !IsDefined(sys) || !IsDefined(book) || !IsDefined(record) {
    return null;
  }
  let content = sys.GetContent();
  let index = CBDistrictIndex(CBMapGameDistrict(record.EnumName()));
  if !IsDefined(content) || index < 0 {
    return null;
  }
  let from = book.From(index);
  let holder = book.Holder(index);
  if Equals(from, n"") || !CBMapRowOfLoser(content, record, listed, from) {
    return null;
  }
  if CBIsCrewTurf(holder) {
    return CBCrewTurfOn() ? TweakDBInterface.GetAffiliationRecord(t"Factions.CyberbaneCrew") : null;
  }
  let prof = content.GetFaction(holder);
  // Somebody already at home in the district, or listed there, has a row of their own.
  if !IsDefined(prof) || ArraySize(prof.affiliations) == 0 || ArrayContains(prof.turf, CBDistrictAt(index))
     || CBMapListsGang(content, record, holder) {
    return null;
  }
  return TweakDBInterface.GetAffiliationRecord(TDBID.Create("Factions." + NameToString(prof.affiliations[0])));
}

// Is this the row that stands for whoever lost the district: the loser's own, or the first when the loser has none here.
func CBMapRowOfLoser(content: ref<CyberbaneContent>, district: ref<District_Record>, listed: ref<Affiliation_Record>, from: CName) -> Bool {
  if Equals(content.FactionForAffiliation(listed.EnumName()), from) {
    return true;
  }
  if CBMapListsGang(content, district, from) {
    return false;   // the loser has a row of its own, and this is not it
  }
  let first = district.GetGangsCount() > 0 ? district.GetGangsItem(0) : null;
  return IsDefined(first) && first.GetID() == listed.GetID();
}

// Does the district's list have a row for this gang.
func CBMapListsGang(content: ref<CyberbaneContent>, district: ref<District_Record>, gang: CName) -> Bool {
  let n = district.GetGangsCount();
  let i = 0;
  while i < n {
    let row = district.GetGangsItem(i);
    if IsDefined(row) && Equals(content.FactionForAffiliation(row.EnumName()), gang) {
      return true;
    }
    i += 1;
  }
  return false;
}
