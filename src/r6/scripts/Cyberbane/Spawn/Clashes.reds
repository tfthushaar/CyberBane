// Cyberbane - Rival gangers clash on contested streets ([N1])
//
// The idea is Night City Alive's (gangs that fight gangs); the way of doing it is Cyberbane's own. That mod edits the
// game's attitude groups for good, so every member of two gangs fights every other, everywhere, quest scenes included.
// What each thought of the other before is read first and put back when it is over or V has gone.

public func CBStreetClashesOn() -> Bool {
  let rt = CyberbaneRuntime.Get();
  return CBTurfWarsOn() && (!IsDefined(rt) || !rt.HasSettings() || rt.GetSettings().streetClashes);
}

// The two gangs at war on the streets V is on, worked out every so often and kept on the book.
func CBClashPair(sys: ref<CyberbaneSystem>, game: GameInstance, book: ref<CBWarBook>) -> Void {
  book.clashA = n"";
  book.clashB = n"";
  let district = sys.GetCurrentDistrict();
  if Equals(district, n"") {
    return;
  }
  let now = CBGameSeconds(game);
  // A challenger for this district, against whoever holds it.
  let turf = CBTurfBook.Get(game);
  let i = CBDistrictIndex(district);
  if IsDefined(turf) && i >= 0 {
    let holder = turf.Holder(i);
    let challenger = turf.Challenger(i);
    if CBClashFit(game, book, holder, challenger, now) {
      book.clashA = holder;
      book.clashB = challenger;
      return;
    }
  }
  // Or two gangs at war, both on these streets: by the turf data, or seen here lately (F4). Where two districts meet
  // the next district's gang is out too, and V passing them is how that is known.
  let here = CBTurfGangsHere(sys);
  let seen = book.SeenSince(sys.GetTickCount() - CBConfig.ClashSeenTicks());
  for s in seen {
    if !ArrayContains(here, s) {
      ArrayPush(here, s);
    }
  }
  let content = sys.GetContent();
  for g in here {
    if Equals(book.clashA, n"") {
      let enemies = CBGangRivalsOf(content, g);
      for enemy in enemies {
        if Equals(book.clashA, n"") && ArrayContains(here, enemy) && CBClashFit(game, book, g, enemy, now) {
          book.clashA = g;
          book.clashB = enemy;
        }
      }
    }
  }
}

func CBClashFit(game: GameInstance, book: ref<CBWarBook>, a: CName, b: CName, now: Float) -> Bool {
  return NotEquals(a, n"") && NotEquals(b, n"") && NotEquals(a, b) && CBFactionFieldsSquads(a) && CBFactionFieldsSquads(b)
      && !CBIsCorpFaction(a) && !CBIsCorpFaction(b)
      && !Equals(book.TruceWith(a, now), b) && !Equals(book.TruceWith(b, now), a);
}

// From the Director's walk, for somebody who has passed the Safety Gate: one of the two sides, kept for a moment.
public func CBClashNote(sys: ref<CyberbaneSystem>, npc: wref<ScriptedPuppet>, faction: CName) -> Void {
  if Equals(faction, n"") || !IsDefined(npc) {
    return;
  }
  let book = CBWarBook.Get(sys.GetGameInstance());
  if !IsDefined(book) {
    return;
  }
  // Seen here: the clash pairing and the neighbourhood both learn who is really on these streets.
  if CBGangHoldsTurf(sys, faction) {
    book.NoteSeen(faction, sys.GetTickCount());
    CBHoodNoteSeen(sys, faction);
  }
  if Equals(book.clashA, n"") || ArraySize(book.fightA) > 0 {
    return;
  }
  let id = npc.GetEntityID();
  if Equals(faction, book.clashA) {
    book.KeepClashCandidate(true, id);
  } else {
    if Equals(faction, book.clashB) {
      book.KeepClashCandidate(false, id);
    }
  }
}

// Every few ticks, from the fast tick.
public func CBClashTick(sys: ref<CyberbaneSystem>, game: GameInstance) -> Void {
  let book = CBWarBook.Get(game);
  let player = GetPlayer(game);
  if !IsDefined(sys) || !IsDefined(book) || !IsDefined(player) {
    return;
  }
  let tick = sys.GetTickCount();
  // A clash going on stops only for a moment the street must not fight in (CBArrivalsHeldFirm). A new one also waits
  // while V talks, has only just come out of a menu, or is in a fight V took a side in (CBArrivalsHeld).
  let busy = !CBStreetClashesOn() || !CBWorldStable(game) || sys.IsInSafeZone() || sys.IsInSanctuary()
          || CBArrivalsHeldFirm(sys, game) || CBHomeKeepsOut(sys) || CBVDown(game);
  if ArraySize(book.fightA) > 0 {
    CBClashWatch(sys, game, book, player, busy, tick);
    return;
  }
  if busy || CBArrivalsHeld(sys, game) {
    ArrayClear(book.candA);
    ArrayClear(book.candB);
    return;
  }
  if tick - book.clashPairTick >= CBConfig.ClashPairTicks() || book.clashPairTick == 0 {
    book.clashPairTick = Max(tick, 1);
    let wasA = book.clashA;
    let wasB = book.clashB;
    CBClashPair(sys, game, book);
    if NotEquals(wasA, book.clashA) || NotEquals(wasB, book.clashB) {
      ArrayClear(book.candA);
      ArrayClear(book.candB);
    }
  }
  if tick >= book.clashNextTick && !player.IsInCombat() {
    if Equals(book.clashA, n"") {
      CBStreetWhyNot(game, "street clash", s"no two gangs at war on these streets (\(NameToString(sys.GetCurrentDistrict())))",
                     CBClashSharesWord(sys, game, book));
    } else {
      if ArraySize(book.candA) == 0 || ArraySize(book.candB) == 0 {
        CBStreetWhyNot(game, "street clash", s"not enough of \(NameToString(book.clashA)) and \(NameToString(book.clashB)) out near V");
      }
    }
  }
  if Equals(book.clashA, n"") || tick < book.clashNextTick || player.IsInCombat()
     || ArraySize(book.candA) == 0 || ArraySize(book.candB) == 0 {
    return;
  }
  // Tried for at most once a gap, whether or not anybody was found: a street is not searched every tick.
  book.clashNextTick = tick + CBConfig.ClashRollTicks();
  if RandF() >= CBConfig.ClashChance() {
    return;
  }
  CBClashStart(sys, game, book, player, tick);
}

// A pair or two who are close enough to each other, and not too close to V or too far.
func CBClashStart(sys: ref<CyberbaneSystem>, game: GameInstance, book: ref<CBWarBook>, player: ref<PlayerPuppet>, tick: Int32) -> Void {
  let ppos = player.GetWorldPosition();
  let usedB: array<EntityID>;
  for ida in book.candA {
    if ArraySize(book.fightA) < CBConfig.ClashMaxPairs() {
      let a = GameInstance.FindEntityByID(game, ida) as ScriptedPuppet;
      if CBClashCandidate(sys, a, ppos) {
        let found = false;
        for idb in book.candB {
          if !found && !ArrayContains(usedB, idb) {
            let b = GameInstance.FindEntityByID(game, idb) as ScriptedPuppet;
            if CBClashCandidate(sys, b, ppos)
               && Vector4.Distance(a.GetWorldPosition(), b.GetWorldPosition()) <= CBConfig.ClashPairDistance() {
              let was = CBClashAttitudeOf(a, b);
              if was >= 0 && CBSetPairAttitude(sys, a, b, EAIAttitude.AIA_Hostile) {
                ArrayPush(book.fightA, ida);
                ArrayPush(book.fightB, idb);
                ArrayPush(book.fightWas, was);
                ArrayPush(usedB, idb);
                found = true;
              }
            }
          }
        }
      }
    }
  }
  ArrayClear(book.candA);
  ArrayClear(book.candB);
  if ArraySize(book.fightA) == 0 {
    return;
  }
  book.fightGangA = book.clashA;
  book.fightGangB = book.clashB;
  book.fightTick = Max(tick, 1);
  let first = GameInstance.FindEntityByID(game, book.fightA[0]) as ScriptedPuppet;
  book.fightAt = IsDefined(first) ? first.GetWorldPosition() : ppos;
  book.clashNextTick = tick + CBConfig.ClashGapTicks();
  CBLog.Info(n"Street", s"A street clash: \(ArraySize(book.fightA)) of \(NameToString(book.fightGangA)) against as many of \(NameToString(book.fightGangB)).");
}

func CBClashCandidate(sys: ref<CyberbaneSystem>, p: ref<ScriptedPuppet>, ppos: Vector4) -> Bool {
  if !CBNpcSafe(sys, p) || !CBStillStanding(p) || CBIsCivilianBody(p) || CBNpcInCombat(p) || p.cbTalkPartner
     || p.cbHostileByCyberbane || CBHeldOutOfIt(p) || !CBSafetyGate.CanAffect(p) {
    return false;
  }
  let d = Vector4.Distance(p.GetWorldPosition(), ppos);
  return d >= CBConfig.ClashMinFromV() && d <= CBConfig.ClashMaxFromV();
}

// What a thinks of b now, as a number to put back later (0 friendly, 1 neutral, 2 hostile), or -1 if it cannot be read.
func CBClashAttitudeOf(a: ref<ScriptedPuppet>, b: ref<ScriptedPuppet>) -> Int32 {
  let aa = a.GetAttitudeAgent();
  let ba = b.GetAttitudeAgent();
  if !IsDefined(aa) || !IsDefined(ba) {
    return -1;
  }
  let att = aa.GetAttitudeTowards(ba);
  if Equals(att, EAIAttitude.AIA_Friendly) {
    return 0;
  }
  return Equals(att, EAIAttitude.AIA_Hostile) ? 2 : 1;
}

func CBClashAttitude(v: Int32) -> EAIAttitude {
  if v == 0 {
    return EAIAttitude.AIA_Friendly;
  }
  return v == 2 ? EAIAttitude.AIA_Hostile : EAIAttitude.AIA_Neutral;
}

// While it goes on: a side down, V gone, too long, or a moment the street must not fight in.
func CBClashWatch(sys: ref<CyberbaneSystem>, game: GameInstance, book: ref<CBWarBook>, player: ref<PlayerPuppet>,
                  busy: Bool, tick: Int32) -> Void {
  let n = Min(ArraySize(book.fightA), Min(ArraySize(book.fightB), ArraySize(book.fightWas)));
  let upA = 0;
  let upB = 0;
  let downA = 0;
  let downB = 0;
  let k = 0;
  while k < n {
    let a = GameInstance.FindEntityByID(game, book.fightA[k]) as ScriptedPuppet;
    let b = GameInstance.FindEntityByID(game, book.fightB[k]) as ScriptedPuppet;
    if CBStillStanding(a) {
      upA += 1;
    } else {
      if CBIsDown(a) {
        downA += 1;
      }
    }
    if CBStillStanding(b) {
      upB += 1;
    } else {
      if CBIsDown(b) {
        downB += 1;
      }
    }
    k += 1;
  }
  let far = Vector4.Distance(player.GetWorldPosition(), book.fightAt) > CBConfig.ClashLeaveDistance();
  let tooLong = tick - book.fightTick > CBConfig.ClashMaxTicks();
  if upA > 0 && upB == 0 && downB > 0 {
    CBClashEnd(sys, game, book, book.fightGangA, book.fightGangB);
    return;
  }
  if upB > 0 && upA == 0 && downA > 0 {
    CBClashEnd(sys, game, book, book.fightGangB, book.fightGangA);
    return;
  }
  if busy || far || tooLong || (upA == 0 && upB == 0) {
    CBClashEnd(sys, game, book, n"", n"");
  }
}

// Over: whoever is still standing is put back how they were towards the other, and the winner, if there was one, takes
// a little ground.
public func CBClashPutBack(sys: ref<CyberbaneSystem>, game: GameInstance, book: ref<CBWarBook>) -> Void {
  let n = Min(ArraySize(book.fightA), Min(ArraySize(book.fightB), ArraySize(book.fightWas)));
  let k = 0;
  while k < n {
    let a = GameInstance.FindEntityByID(game, book.fightA[k]) as ScriptedPuppet;
    let b = GameInstance.FindEntityByID(game, book.fightB[k]) as ScriptedPuppet;
    CBSetPairAttitude(sys, a, b, CBClashAttitude(book.fightWas[k]));
    k += 1;
  }
  ArrayClear(book.fightA);
  ArrayClear(book.fightB);
  ArrayClear(book.fightWas);
}

func CBClashEnd(sys: ref<CyberbaneSystem>, game: GameInstance, book: ref<CBWarBook>, winner: CName, loser: CName) -> Void {
  CBClashPutBack(sys, game, book);
  book.lastClashA = book.fightGangA;
  book.lastClashB = book.fightGangB;
  book.lastClashAt = CBGameSeconds(game);
  book.fightTick = 0;
  if Equals(winner, n"") {
    CBLog.Info(n"Street", "A street clash broke up with nobody winning.");
    return;
  }
  CBBolsterGang(sys, game, winner, CBConfig.ClashGain());
  CBWeakenGang(sys, game, loser, CBConfig.ClashGain());
  CBFileLog(sys, n"StreetClash", CBGameSeconds(game), CBEventDistrict(sys, game), winner, 0.0);
  CBLog.Info(n"Street", s"A street clash: \(NameToString(winner)) won over \(NameToString(loser)).");
  let w = CBCapFirst(CBFactionLabel(winner));
  let l = CBFactionLabel(loser);
  let here = CBHere(sys);
  CBEventSay(game, CBLineOf([CBTf(n"Cyberbane-Clashes-DidYouSeeThatAndWent", [s"\(w)", s"\(l)", s"\(here)", s"\(w)"]),
                             CBTf(n"Cyberbane-Clashes-LostACoupleOnTheCorner", [s"\(CBCapFirst(l))", s"\(w)", s"\(here)"]),
                             CBTf(n"Cyberbane-Clashes-GangTroubleInCameOutOf", [s"\(here)", s"\(CBWhenTail(game))", s"\(w)"]),
                             CBTf(n"Cyberbane-Clashes-ThatWasAndWhoeverHoldsNext", [s"\(w)", s"\(l)", s"\(here)"])]));
}

// Each gang's share of the streets here and who was seen lately, for the log when no pair is found.
func CBClashSharesWord(sys: ref<CyberbaneSystem>, game: GameInstance, book: ref<CBWarBook>) -> String {
  let ids: array<CName>;
  let shares: array<Float>;
  CBTurfShares(sys, game, sys.GetCurrentDistrict(), ids, shares);
  let out = "";
  let k = 0;
  while k < Min(ArraySize(ids), ArraySize(shares)) {
    out += (StrLen(out) > 0 ? ", " : "") + NameToString(ids[k]) + " " + IntToString(RoundF(shares[k] * 100.0)) + "%";
    k += 1;
  }
  let seen = book.SeenSince(sys.GetTickCount() - CBConfig.ClashSeenTicks());
  let s = "";
  for g in seen {
    s += (StrLen(s) > 0 ? ", " : "") + NameToString(g);
  }
  return out + "; seen lately: " + (StrLen(s) > 0 ? s : "nobody");
}

// For the Hub's web of gangs: a clash between these two lately.
public func CBRecentClash(game: GameInstance, a: CName, b: CName) -> Bool {
  let book = CBWarBook.Get(game);
  if !IsDefined(book) || book.lastClashAt <= 0.0
     || CBGameSeconds(game) - book.lastClashAt > CBConfig.SecondsPerDay() {
    return false;
  }
  return (Equals(book.lastClashA, a) && Equals(book.lastClashB, b)) || (Equals(book.lastClashA, b) && Equals(book.lastClashB, a));
}
