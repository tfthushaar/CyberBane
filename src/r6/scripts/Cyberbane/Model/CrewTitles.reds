// Cyberbane - Titles for the crew and its wars
//
// What V's crew and its wars earn V: streets held, wars won, a gang of V's own, districts run by V's lieutenants, a
// friend betrayed, a crew that counts V as family or fears V, a home they all share. Registered with the rest
// (Data/Titles.reds); earned, explained and counted here, asked by the title engine (Model/TitleEngine.reds).

public func CBCrewTitleCondition(sys: ref<CyberbaneSystem>, id: CName) -> Bool {
  let game = sys.GetGameInstance();
  if Equals(id, n"T_KINGPIN") { return CBCrewTitleHeld(sys, game) >= 3; }
  if Equals(id, n"T_CONQUEROR") { return CBCrewTitleWarsWon(game) >= 3; }
  if Equals(id, n"T_FAMILY_HEAD") { return CBCrewTier(game) >= 2; }
  if Equals(id, n"T_KINGMAKER") { return CBCrewTitleRunners(sys, game) >= 3; }
  if Equals(id, n"T_TURNCOAT") { return CBLogCount(sys, n"Betrayal") >= 1; }
  if Equals(id, n"T_BLOOD_THICKER") { return CBCrewTitleFamily(game) >= 3; }
  if Equals(id, n"T_IRON_HAND") { return CBLogCount(sys, n"CrewHarsh") >= 10; }
  if Equals(id, n"T_ONE_ROOF") { return CBHQHome(game) >= 0 && CBCrewTitleRoster(game) >= 3; }
  return false;
}

// What it takes, with how far along V is.
public func CBCrewTitleHow(sys: ref<CyberbaneSystem>, id: CName) -> String {
  let game = sys.GetGameInstance();
  if Equals(id, n"T_KINGPIN") { return CBReqNum(CBT(n"Cyberbane-CrewTitles-HowKingpin"), CBCrewTitleHeld(sys, game), 3) + "."; }
  if Equals(id, n"T_CONQUEROR") { return CBReqNum(CBT(n"Cyberbane-CrewTitles-HowConqueror"), CBCrewTitleWarsWon(game), 3) + "."; }
  if Equals(id, n"T_FAMILY_HEAD") { return CBT(n"Cyberbane-CrewTitles-HowFamilyHead"); }
  if Equals(id, n"T_KINGMAKER") { return CBReqNum(CBT(n"Cyberbane-CrewTitles-HowKingmaker"), CBCrewTitleRunners(sys, game), 3) + "."; }
  if Equals(id, n"T_TURNCOAT") { return CBT(n"Cyberbane-CrewTitles-HowTurncoat"); }
  if Equals(id, n"T_BLOOD_THICKER") { return CBReqNum(CBT(n"Cyberbane-CrewTitles-HowBloodThicker"), CBCrewTitleFamily(game), 3) + "."; }
  if Equals(id, n"T_IRON_HAND") { return CBReqNum(CBT(n"Cyberbane-CrewTitles-HowIronHand"), CBLogCount(sys, n"CrewHarsh"), 10) + "."; }
  if Equals(id, n"T_ONE_ROOF") { return CBT(n"Cyberbane-CrewTitles-HowOneRoof"); }
  return "";
}

// The count shown on the Titles list, "" for one with no count.
public func CBCrewTitleProgress(sys: ref<CyberbaneSystem>, id: CName) -> String {
  let game = sys.GetGameInstance();
  let have = -1;
  let need = 0;
  if Equals(id, n"T_KINGPIN") { have = CBCrewTitleHeld(sys, game); need = 3; }
  if Equals(id, n"T_CONQUEROR") { have = CBCrewTitleWarsWon(game); need = 3; }
  if Equals(id, n"T_KINGMAKER") { have = CBCrewTitleRunners(sys, game); need = 3; }
  if Equals(id, n"T_BLOOD_THICKER") { have = CBCrewTitleFamily(game); need = 3; }
  if Equals(id, n"T_IRON_HAND") { have = CBLogCount(sys, n"CrewHarsh"); need = 10; }
  return have < 0 ? "" : s"\(Min(have, need))/\(need)";
}

func CBCrewTitleHeld(sys: ref<CyberbaneSystem>, game: GameInstance) -> Int32 {
  let held = CBCrewHeldDistricts(sys, game);
  return ArraySize(held);
}

func CBCrewTitleWarsWon(game: GameInstance) -> Int32 {
  let kb = CBCrewKitBook.Get(game);
  return IsDefined(kb) ? kb.WarsWon() : 0;
}

// Districts the crew holds that one of V's lieutenants runs.
func CBCrewTitleRunners(sys: ref<CyberbaneSystem>, game: GameInstance) -> Int32 {
  let gb = CBCrewGangBook.Get(game);
  let held = CBCrewHeldDistricts(sys, game);
  let n = 0;
  for d in held {
    if IsDefined(gb) && gb.Runner(d) > 0 {
      n += 1;
    }
  }
  return n;
}

// Crew members who count V as family (Reactions/CrewHeart.reds).
func CBCrewTitleFamily(game: GameInstance) -> Int32 {
  let book = CBCrewBook.Get(game);
  let hb = CBCrewHeartBook.Get(game);
  if !IsDefined(book) || !IsDefined(hb) {
    return 0;
  }
  let n = 0;
  let i = 0;
  while i < book.Count() {
    let m = book.At(i);
    if IsDefined(m) && hb.Warmth(m.id) >= 75 && hb.Grudge(m.id) < 30 {
      n += 1;
    }
    i += 1;
  }
  return n;
}

func CBCrewTitleRoster(game: GameInstance) -> Int32 {
  let book = CBCrewBook.Get(game);
  return IsDefined(book) ? book.Count() : 0;
}
