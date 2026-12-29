// Cyberbane - Strongholds
//
// A hostile gang can put one of its top Rivals in a place V cleared on a gig, with lieutenants and a squad. Clearing it
// pays out, leaves the stash and costs the gang ground in that district.

public func CBMemStronghold() -> Int32 = 5

public func CBStrongholdsOn() -> Bool {
  let rt = CyberbaneRuntime.Get();
  return CBRivalsOn() && (!IsDefined(rt) || !rt.HasSettings() || rt.GetSettings().strongholds);
}

public class CBBaseBook extends ScriptableSystem {
  // Gigs under way: the quest, and where its objective was pinned.
  private persistent let m_wHash: array<Int32>;
  private persistent let m_wX: array<Float>;
  private persistent let m_wY: array<Float>;
  private persistent let m_wZ: array<Float>;
  // Cleared bases: the gig they were, where, the district, and how often they could not be used.
  private persistent let m_bHash: array<Int32>;
  private persistent let m_bX: array<Float>;
  private persistent let m_bY: array<Float>;
  private persistent let m_bZ: array<Float>;
  private persistent let m_bDistrict: array<CName>;
  private persistent let m_bFails: array<Int32>;
  // Strongholds: which base, whose Rival, which gang, until when.
  private persistent let m_sBase: array<Int32>;
  private persistent let m_sRival: array<Int32>;
  private persistent let m_sGang: array<CName>;
  private persistent let m_sUntil: array<Float>;
  private persistent let m_rollDay: Int32;
  // Session: the stronghold whose garrison is in the world now (its base's hash), 0 for none.
  public let placedBase: Int32;
  // The tick the garrison may next be tried, after a try every spot of which was in V's sight.
  public let nextTryTick: Int32;
  // Session: the Rival whose stronghold V last breached from inside (Reactions/Netrunning.reds); it pays once.
  public let breachedRival: Int32;

  public static func Get(game: GameInstance) -> ref<CBBaseBook> {
    let c = GameInstance.GetScriptableSystemsContainer(game);
    return IsDefined(c) ? c.Get(n"CBBaseBook") as CBBaseBook : null;
  }

  private func OnRestored(saveVersion: Int32, gameVersion: Int32) -> Void {
    this.placedBase = 0;
    this.nextTryTick = 0;
    this.breachedRival = 0;
  }

  public func WatchCount() -> Int32 {
    return Min(Min(ArraySize(this.m_wHash), ArraySize(this.m_wX)), Min(ArraySize(this.m_wY), ArraySize(this.m_wZ)));
  }

  public func Watching(hash: Int32) -> Bool { return ArrayContains(this.m_wHash, hash); }

  public func Watch(hash: Int32, at: Vector4) -> Void {
    if this.Watching(hash) || this.BaseIndex(hash) >= 0 {
      return;
    }
    ArrayPush(this.m_wHash, hash);
    ArrayPush(this.m_wX, at.X);
    ArrayPush(this.m_wY, at.Y);
    ArrayPush(this.m_wZ, at.Z);
    while this.WatchCount() > 30 {
      this.Unwatch(0);
    }
  }

  public func WatchHashAt(i: Int32) -> Int32 { return this.m_wHash[i]; }
  public func WatchAt(i: Int32) -> Vector4 { return new Vector4(this.m_wX[i], this.m_wY[i], this.m_wZ[i], 1.0); }

  public func Unwatch(i: Int32) -> Void {
    if i >= 0 && i < this.WatchCount() {
      ArrayErase(this.m_wHash, i);
      ArrayErase(this.m_wX, i);
      ArrayErase(this.m_wY, i);
      ArrayErase(this.m_wZ, i);
    }
  }

  public func BaseCount() -> Int32 {
    return Min(Min(Min(ArraySize(this.m_bHash), ArraySize(this.m_bX)), Min(ArraySize(this.m_bY), ArraySize(this.m_bZ))),
               Min(ArraySize(this.m_bDistrict), ArraySize(this.m_bFails)));
  }

  public func BaseIndex(hash: Int32) -> Int32 {
    let i = 0;
    while i < this.BaseCount() {
      if this.m_bHash[i] == hash {
        return i;
      }
      i += 1;
    }
    return -1;
  }

  // An add-on's place (API/Level6.reds): where it says, whatever stands near, and moved when its Rival gets another.
  public func PutBase(hash: Int32, at: Vector4, district: CName) -> Void {
    let old = this.BaseIndex(hash);
    if old >= 0 {
      this.DropBase(old);
    }
    ArrayPush(this.m_bHash, hash);
    ArrayPush(this.m_bX, at.X);
    ArrayPush(this.m_bY, at.Y);
    ArrayPush(this.m_bZ, at.Z);
    ArrayPush(this.m_bDistrict, district);
    ArrayPush(this.m_bFails, 0);
  }

  public func AddBase(hash: Int32, at: Vector4, district: CName) -> Void {
    if this.BaseIndex(hash) >= 0 {
      return;
    }
    // One place is one base: a gig played again (Much Better Contracts replays a gig as a quest of its own) is a new
    // journal entry at the same building, and two entries there let two gangs hold the one place.
    let k = 0;
    while k < this.BaseCount() {
      if Vector4.Distance(this.BaseAt(k), at) <= CBConfig.StrongholdSameSite() {
        return;
      }
      k += 1;
    }
    ArrayPush(this.m_bHash, hash);
    ArrayPush(this.m_bX, at.X);
    ArrayPush(this.m_bY, at.Y);
    ArrayPush(this.m_bZ, at.Z);
    ArrayPush(this.m_bDistrict, district);
    ArrayPush(this.m_bFails, 0);
    while this.BaseCount() > CBConfig.StrongholdBaseCap() {
      this.DropBase(0);
    }
  }

  public func BaseHashAt(i: Int32) -> Int32 { return this.m_bHash[i]; }
  public func BaseAt(i: Int32) -> Vector4 { return new Vector4(this.m_bX[i], this.m_bY[i], this.m_bZ[i], 1.0); }
  public func BaseDistrictAt(i: Int32) -> CName { return this.m_bDistrict[i]; }

  public func SetBaseAt(i: Int32, at: Vector4) -> Void {
    if i >= 0 && i < this.BaseCount() {
      this.m_bX[i] = at.X;
      this.m_bY[i] = at.Y;
      this.m_bZ[i] = at.Z;
    }
  }

  // A base that could not be used twice is dropped.
  public func BaseFailed(i: Int32) -> Bool {
    if i < 0 || i >= this.BaseCount() {
      return false;
    }
    this.m_bFails[i] += 1;
    if this.m_bFails[i] >= 2 {
      this.DropBase(i);
      return true;
    }
    return false;
  }

  // A hold on the dropped base is ended by CBStrongholdTick (its base is gone), which also takes its pin off the map.
  public func DropBase(i: Int32) -> Void {
    if i >= 0 && i < this.BaseCount() {
      ArrayErase(this.m_bHash, i);
      ArrayErase(this.m_bX, i);
      ArrayErase(this.m_bY, i);
      ArrayErase(this.m_bZ, i);
      ArrayErase(this.m_bDistrict, i);
      ArrayErase(this.m_bFails, i);
    }
  }

  public func HoldCount() -> Int32 {
    return Min(Min(ArraySize(this.m_sBase), ArraySize(this.m_sRival)), Min(ArraySize(this.m_sGang), ArraySize(this.m_sUntil)));
  }

  public func HoldIndexOfBase(hash: Int32) -> Int32 {
    let i = 0;
    while i < this.HoldCount() {
      if this.m_sBase[i] == hash {
        return i;
      }
      i += 1;
    }
    return -1;
  }

  public func HoldIndexOfRival(id: Int32) -> Int32 {
    let i = 0;
    while i < this.HoldCount() {
      if this.m_sRival[i] == id {
        return i;
      }
      i += 1;
    }
    return -1;
  }

  public func HoldOfGang(gang: CName) -> Bool { return ArrayContains(this.m_sGang, gang); }
  public func HoldBaseAt(i: Int32) -> Int32 { return this.m_sBase[i]; }
  public func HoldRivalAt(i: Int32) -> Int32 { return this.m_sRival[i]; }
  public func HoldGangAt(i: Int32) -> CName { return this.m_sGang[i]; }
  public func HoldUntilAt(i: Int32) -> Float { return this.m_sUntil[i]; }

  public func AddHold(base: Int32, rival: Int32, gang: CName, until: Float) -> Void {
    ArrayPush(this.m_sBase, base);
    ArrayPush(this.m_sRival, rival);
    ArrayPush(this.m_sGang, gang);
    ArrayPush(this.m_sUntil, until);
  }

  // The placed base is kept when its hold ends: whoever is still standing there leaves with the rest, by the leave check in
  // CBStrongholdTick (V walks away, or the base is gone), and nothing new is placed until they have.
  // The hold moves to another base (CBStrongholdReroll): same Rival, same gang, a fresh clock.
  public func MoveHold(i: Int32, base: Int32, until: Float) -> Void {
    if i >= 0 && i < this.HoldCount() {
      this.m_sBase[i] = base;
      this.m_sUntil[i] = until;
    }
  }

  public func EndHold(i: Int32) -> Void {
    if i >= 0 && i < this.HoldCount() {
      ArrayErase(this.m_sBase, i);
      ArrayErase(this.m_sRival, i);
      ArrayErase(this.m_sGang, i);
      ArrayErase(this.m_sUntil, i);
    }
  }

  public func RollDay() -> Int32 { return this.m_rollDay; }
  public func SetRollDay(d: Int32) -> Void { this.m_rollDay = d; }

  public func Clear() -> Void {
    ArrayClear(this.m_wHash);
    ArrayClear(this.m_wX);
    ArrayClear(this.m_wY);
    ArrayClear(this.m_wZ);
    ArrayClear(this.m_bHash);
    ArrayClear(this.m_bX);
    ArrayClear(this.m_bY);
    ArrayClear(this.m_bZ);
    ArrayClear(this.m_bDistrict);
    ArrayClear(this.m_bFails);
    ArrayClear(this.m_sBase);
    ArrayClear(this.m_sRival);
    ArrayClear(this.m_sGang);
    ArrayClear(this.m_sUntil);
    this.m_rollDay = 0;
    this.placedBase = 0;
    this.breachedRival = 0;
  }
}

// The gig a base was, by the journal's own title for it.
public func CBBaseName(game: GameInstance, hash: Int32) -> String {
  let named = CBApiBaseName(game, hash);   // an add-on's place (API level 6)
  if StrLen(named) > 0 {
    return named;
  }
  let journal = GameInstance.GetJournalManager(game);
  let q = IsDefined(journal) ? journal.GetEntry(Cast<Uint32>(hash)) as JournalQuest : null;
  let title = IsDefined(q) ? GetLocalizedText(q.GetTitle(journal)) : "";
  return StrLen(title) > 0 ? title : CBT(n"Cyberbane-Strongholds-AnOldJob");
}

// ---- Learning bases from finished gigs ---------------------------------------------------------------------------------

// A job whose place can become a base: a fixer's gig or an NCPD job. The game files gigs as StreetStory and NCPD jobs as
// Contract (questLog.script). Only Contract was watched, so no gig ever counted.
// A base a Rival of this gang could hold: not held, in a district their gang holds, not on V's home ground, not an
// add-on's; on the first pass a fixer's gig compound only, an NCPD job's corner on the second. The daily roll and the
// reroll ask the same question, so neither takes a base the other would refuse.
func CBStrongholdBaseFits(sys: ref<CyberbaneSystem>, game: GameInstance, book: ref<CBBaseBook>, homes: ref<CBHomeBook>,
                          r: ref<CBRival>, i: Int32, pass: Int32) -> Bool {
  let hash = book.BaseHashAt(i);
  let d = book.BaseDistrictAt(i);
  return book.HoldIndexOfBase(hash) < 0 && NotEquals(d, n"") && Equals(CBTurfHolder(sys, game, d), r.faction)
      && (pass == 1 || !CBBaseIsNcpd(game, hash)) && (!IsDefined(homes) || homes.HomeAt(book.BaseAt(i)) < 0)
      && !CBApiIsAddOnBase(game, hash);
}

// A base that was an NCPD job (Contract), by the journal.
func CBBaseIsNcpd(game: GameInstance, hash: Int32) -> Bool {
  let journal = GameInstance.GetJournalManager(game);
  let q = IsDefined(journal) ? journal.GetEntry(Cast<Uint32>(hash)) as JournalQuest : null;
  return IsDefined(q) && Equals(q.GetType(), gameJournalQuestType.Contract);
}

func CBBaseJobType(t: gameJournalQuestType) -> Bool {
  return Equals(t, gameJournalQuestType.StreetStory) || Equals(t, gameJournalQuestType.Contract);
}

func CBBaseLearnTick(sys: ref<CyberbaneSystem>, game: GameInstance, book: ref<CBBaseBook>) -> Void {
  let journal = GameInstance.GetJournalManager(game);
  let ms = GameInstance.GetMappinSystem(game);
  if !IsDefined(journal) || !IsDefined(ms) || !CBWorldStable(game) {
    return;
  }
  // Gigs under way, and where they are pinned.
  let ctx: JournalRequestContext;
  ctx.stateFilter.active = true;
  let quests: array<wref<JournalEntry>>;
  journal.GetQuests(ctx, quests);
  for q in quests {
    let quest = q as JournalQuest;
    if IsDefined(quest) && CBBaseJobType(quest.GetType()) {
      let hash = journal.GetEntryHash(q);
      if !book.Watching(hash) && book.BaseIndex(hash) < 0 {
        let found = false;
        let at: Vector4;
        let phases: array<wref<JournalEntry>>;
        journal.GetChildren(q, ctx.stateFilter, phases);
        for ph in phases {
          let objectives: array<wref<JournalEntry>>;
          journal.GetChildren(ph, ctx.stateFilter, objectives);
          for o in objectives {
            if !found && IsDefined(o as JournalQuestObjectiveBase) {
              let positions: array<Vector3>;
              if ms.GetQuestMappinPositionsByObjective(Cast<Uint32>(journal.GetEntryHash(o)), positions) && ArraySize(positions) > 0 {
                at = Vector4.Vector3To4(positions[0]);
                found = true;
              }
            }
          }
        }
        if found {
          book.Watch(hash, at);
        }
      }
    }
  }
  // Watched gigs that are over: done ones are bases, failed ones are forgotten.
  let i = book.WatchCount() - 1;
  while i >= 0 {
    let hash = book.WatchHashAt(i);
    let entry = journal.GetEntry(Cast<Uint32>(hash));
    let state = IsDefined(entry) ? journal.GetEntryState(entry) : gameJournalEntryState.Undefined;
    if Equals(state, gameJournalEntryState.Succeeded) {
      let at = book.WatchAt(i);
      book.AddBase(hash, at, CBDistrictAtPoint(sys, game, at));
      CBLog.Info(n"Rivals", "A finished gig's place is on record as a cleared base.");
      book.Unwatch(i);
    } else {
      if Equals(state, gameJournalEntryState.Failed) || Equals(state, gameJournalEntryState.Undefined) {
        book.Unwatch(i);
      }
    }
    i -= 1;
  }
}

// The district a point is in: V's own when V is near it, else the district of the fast travel point nearest it
// (CBDistrictNear). It used to be V's district wherever the point was, so a gig handed in across town filed its place
// under the wrong district, and an add-on asking about a far place was told the one V stood in.
func CBDistrictAtPoint(sys: ref<CyberbaneSystem>, game: GameInstance, at: Vector4) -> CName {
  let here = sys.GetCurrentDistrict();
  let player = GetPlayer(game);
  if IsNameValid(here) && IsDefined(player) && Vector4.Distance(player.GetWorldPosition(), at) <= CBConfig.DistrictOwnNear() {
    return here;
  }
  let near = CBDistrictNear(sys, game, at);
  return IsNameValid(near) ? near : here;
}

// ---- Taking one ------------------------------------------------------------------------------------------------------

// Holding a stronghold, a Rival sits there and waits for V: the Rival lane does not send them (Spawn/Queue.reds).
public func CBRivalHoldsBase(game: GameInstance, id: Int32) -> Bool {
  let book = CBBaseBook.Get(game);
  return CBStrongholdsOn() && IsDefined(book) && book.HoldIndexOfRival(id) >= 0;
}

// Their garrison is in the world right now, with them in it: a hideout (Rivals/Whereabouts.reds) does not place them twice.
public func CBRivalHoldPlaced(game: GameInstance, id: Int32) -> Bool {
  let book = CBBaseBook.Get(game);
  if !IsDefined(book) || book.placedBase == 0 {
    return false;
  }
  let h = book.HoldIndexOfBase(book.placedBase);
  return h >= 0 && book.HoldRivalAt(h) == id;
}

func CBStrongholdRivalFree(sys: ref<CyberbaneSystem>, game: GameInstance, r: ref<CBRival>) -> Bool {
  if !IsDefined(r) || r.rank < CBConfig.StrongholdMinRank() {
    return false;
  }
  if r.state != EnumInt(ECBRivalState.Active) && r.state != EnumInt(ECBRivalState.Dormant)
     && r.state != EnumInt(ECBRivalState.Hunting) {
    return false;
  }
  let jb = CBCrewJobBook.Get(game);
  return r.id != sys.GetActiveRivalId() && !(sys.IsLairActive() && r.id == sys.GetLairRivalId()) && !sys.RivalKeptByCrew(r.id)
      && (!IsDefined(jb) || !jb.RivalTargeted(r.id));
}

func CBStrongholdRoll(sys: ref<CyberbaneSystem>, game: GameInstance, book: ref<CBBaseBook>, now: Float) -> Void {
  // Cyberbane's own holds only: an add-on's (API level 6) never keeps Cyberbane's from coming.
  let own = 0;
  let h = 0;
  while h < book.HoldCount() {
    if !CBApiIsAddOnBase(game, book.HoldBaseAt(h)) {
      own += 1;
    }
    h += 1;
  }
  if own >= CBConfig.StrongholdMax() || book.BaseCount() == 0 {
    return;
  }
  let score = sys.GetScore();
  let homes = CBHomeBook.Get(game);
  let taken = false;
  for r in sys.GetRivals() {
    if !taken && CBStrongholdRivalFree(sys, game, r) && !book.HoldOfGang(r.faction) && CBFactionOn(r.faction) {
      let posture = IsDefined(score) ? score.GetPosture(r.faction) : ECBPosture.Neutral;
      if (Equals(posture, ECBPosture.Hostile) || Equals(posture, ECBPosture.Vendetta)) && RandF() < CBConfig.StrongholdChancePerDay() {
        // A base in a district this gang holds, not one already taken, not round V's homes. A fixer's gig compound first,
        // an NCPD job's corner only when there is none: the places the street remembers.
        let pass = 0;
        while pass < 2 && !taken {
        let i = 0;
        while i < book.BaseCount() && !taken {
          let hash = book.BaseHashAt(i);
          let at = book.BaseAt(i);
          let d = book.BaseDistrictAt(i);
          if CBStrongholdBaseFits(sys, game, book, homes, r, i, pass) {
            taken = true;
            book.AddHold(hash, r.id, r.faction, now + CBConfig.StrongholdDays() * CBConfig.SecondsPerDay());
            CBStrongholdPin(sys, game, hash, at, r);
            if CBMessagesOn() {
              CBHearsayFromStreet(game, CBTf(n"Cyberbane-Strongholds-TookOver",
                                             [CBRivalDisplayName(sys.GetContent(), r), CBBaseName(game, hash), CBDistrictLabel(d)]), n"");
            }
            CBLog.Info(n"Rivals", s"Rival \(r.id) took a cleared base as a stronghold.");
          }
          i += 1;
        }
        pass += 1;
        }
      }
    }
  }
}

// The base a hold stood on has no way in (CBStrongholdPlace): the Rival takes another, by the daily
// roll's rules (a base not already held, on streets their gang holds, not round V's homes), on a fresh clock, with the
// pin moved and word sent. With nowhere else, the stronghold ends and the street says so.
func CBStrongholdReroll(sys: ref<CyberbaneSystem>, game: GameInstance, book: ref<CBBaseBook>, h: Int32, r: ref<CBRival>,
                        oldPlace: String) -> Void {
  if !IsDefined(book) || !IsDefined(r) || h < 0 || h >= book.HoldCount() {
    return;
  }
  let homes = CBHomeBook.Get(game);
  let now = CBGameSeconds(game);
  CBStrongholdUnpin(game, r.id);
  let pass = 0;
  while pass < 2 {
  let i = 0;
  while i < book.BaseCount() {
    let hash = book.BaseHashAt(i);
    let at = book.BaseAt(i);
    let d = book.BaseDistrictAt(i);
    if CBStrongholdBaseFits(sys, game, book, homes, r, i, pass) {
      book.MoveHold(h, hash, now + CBConfig.StrongholdDays() * CBConfig.SecondsPerDay());
      CBStrongholdPin(sys, game, hash, at, r);
      if CBMessagesOn() {
        CBHearsayFromStreet(game, CBTf(n"Cyberbane-Strongholds-Relocated",
                                       [CBRivalDisplayName(sys.GetContent(), r), oldPlace, CBBaseName(game, hash), CBDistrictLabel(d)]), n"");
      }
      CBLog.Info(n"Rivals", s"Rival \(r.id) moved their stronghold: no way in to the last one.");
      return;
    }
    i += 1;
  }
  pass += 1;
  }
  book.EndHold(h);
  if CBMessagesOn() {
    CBHearsayFromStreet(game, CBTf(n"Cyberbane-Strongholds-NoWayIn", [CBRivalDisplayName(sys.GetContent(), r), oldPlace]), n"");
  }
  CBLog.Info(n"Rivals", s"Rival \(r.id) gave up their stronghold: no way in, and no other base on their streets.");
}

func CBStrongholdPin(sys: ref<CyberbaneSystem>, game: GameInstance, hash: Int32, at: Vector4, r: ref<CBRival>) -> Void {
  let map = CBMapBook.Get(game);
  if IsDefined(map) {
    map.Add(CBMemStronghold(), at, CBGameSeconds(game), r.id, r.faction, n"", n"", sys.GetCurrentDistrict(), false);
    // The memory carries the base in its `at` slot's place: kept by the subject (the Rival) and looked up from the book.
  }
}

func CBStrongholdUnpin(game: GameInstance, rival: Int32) -> Void {
  let map = CBMapBook.Get(game);
  if !IsDefined(map) {
    return;
  }
  let k = map.Count() - 1;
  while k >= 0 {
    let m = map.At(k);
    if IsDefined(m) && m.kind == CBMemStronghold() && m.subject == rival {
      map.Forget(m);
    }
    k -= 1;
  }
}

// Shown while it is held.
public func CBStrongholdShown(game: GameInstance, rival: Int32) -> Bool {
  let book = CBBaseBook.Get(game);
  return CBStrongholdsOn() && CBMapMarkersOn() && IsDefined(book) && book.HoldIndexOfRival(rival) >= 0;
}

public func CBStrongholdPinTitle(sys: ref<CyberbaneSystem>, m: ref<CBMapMemory>) -> String {
  let r = sys.FindRivalById(m.subject);
  return CBTf(n"Cyberbane-Strongholds-PinTitle", [IsDefined(r) ? CBRivalDisplayName(sys.GetContent(), r) : CBT(n"Cyberbane-MapPins-ARival")]);
}

public func CBStrongholdPinDesc(sys: ref<CyberbaneSystem>, m: ref<CBMapMemory>) -> String {
  let book = CBBaseBook.Get(sys.GetGameInstance());
  let i = IsDefined(book) ? book.HoldIndexOfRival(m.subject) : -1;
  let place = i >= 0 ? CBBaseName(sys.GetGameInstance(), book.HoldBaseAt(i)) : "";
  return CBTf(n"Cyberbane-Strongholds-PinDesc", [place, CBCapFirst(CBFactionLabel(m.a))]);
}

// ---- The tick ----------------------------------------------------------------------------------------------------------

public func CBStrongholdTick(sys: ref<CyberbaneSystem>, game: GameInstance) -> Void {
  let book = CBBaseBook.Get(game);
  let player = GetPlayer(game);
  if !IsDefined(sys) || !IsDefined(book) || !IsDefined(player) {
    return;
  }
  let tick = sys.GetTickCount();
  if tick % 30 == 7 {
    CBBaseLearnTick(sys, game, book);
  }
  CBHoldStashTick(sys, game, player);
  // A breach V made since the last tick (Reactions/Netrunning.reds): counted only now, while it is fresh.
  let breached = player.cbBreachSeen;
  player.cbBreachSeen = false;
  if !CBStrongholdsOn() {
    if book.placedBase != 0 {
      CBStrongholdLeave(sys, game, book);
    }
    return;
  }
  let now = CBGameSeconds(game);
  // The daily roll.
  let day = CBGameDay(game) + 1;
  if book.RollDay() != day {
    let first = book.RollDay() == 0;
    book.SetRollDay(day);
    if !first {
      CBStrongholdRoll(sys, game, book, now);
    }
  }
  // Each stronghold: still held, cleared, given up, or run out.
  let score = sys.GetScore();
  let i = book.HoldCount() - 1;
  while i >= 0 {
    let rid = book.HoldRivalAt(i);
    let r = sys.FindRivalById(rid);
    let hash = book.HoldBaseAt(i);
    let gang = book.HoldGangAt(i);
    let bi = book.BaseIndex(hash);
    let place = CBBaseName(game, hash);
    if !IsDefined(r) || r.state == EnumInt(ECBRivalState.Slain) {
      // V's only when V's side put them down: the police, another gang, a fall or a Rival forgotten on the Hub paid V too.
      let byV = book.placedBase == hash && IsDefined(r) && r.slainByV;
      if byV {
        CBStrongholdCleared(sys, game, gang, place);
        CBHoldStashOwe(game, bi >= 0 ? book.BaseAt(bi) : player.GetWorldPosition(), hash);
      }
      CBStrongholdUnpin(game, rid);
      book.EndHold(i);
    } else {
      if r.state == EnumInt(ECBRivalState.Retired) || r.state == EnumInt(ECBRivalState.Debtor) {
        if CBMessagesOn() {
          CBHearsayFromStreet(game, CBTf(n"Cyberbane-Strongholds-Emptied", [CBCapFirst(CBFactionLabel(gang)), place]), n"");
        }
        CBStrongholdUnpin(game, rid);
        book.EndHold(i);
      } else {
        // A gang V has made peace with, or come round to, has no reason to sit in V's old job waiting for V. An add-on's
        // hold (API level 6) is its own to end: by its days, ReleaseHold, or its Rival gone; its reasons are its own.
        let posture = IsDefined(score) ? score.GetPosture(gang) : ECBPosture.Neutral;
        let stillAgainst = Equals(posture, ECBPosture.Hostile) || Equals(posture, ECBPosture.Vendetta)
                        || CBApiIsAddOnBase(game, hash);
        if (now > book.HoldUntilAt(i) || !stillAgainst) && book.placedBase != hash {
          if CBMessagesOn() {
            CBHearsayFromStreet(game, CBTf(n"Cyberbane-Strongholds-MovedOn", [CBRivalDisplayName(sys.GetContent(), r), place]), n"");
          }
          CBStrongholdUnpin(game, rid);
          book.EndHold(i);
        } else {
          if bi < 0 {
            CBStrongholdUnpin(game, rid);
            book.EndHold(i);
          }
        }
      }
    }
    i -= 1;
  }
  // The garrison: put in the world when V comes, taken away when V goes.
  let ppos = player.GetWorldPosition();
  if book.placedBase != 0 {
    let pb = book.BaseIndex(book.placedBase);
    if pb < 0 || Vector4.Distance(ppos, book.BaseAt(pb)) > CBConfig.StrongholdLeave() {
      CBStrongholdLeave(sys, game, book);
      return;
    }
    if breached {
      CBStrongholdBreached(sys, game, book, pb, player.cbBreachAt);
    }
    return;
  }
  if tick % 2 != 0 || tick < book.nextTryTick || !CBWorldStable(game) || sys.GetStoryHold() != CBStoryNone() || CBPlayerInScene(game) || sys.IsOnJob()
     || IsDefined(player.GetMountedVehicle()) || sys.GetActiveRivalId() > 0 || sys.IsLairActive()
     || CBSpawnRoom(game) - CBCrewRoomKept(game) < CBConfig.StrongholdMinRoom() {
    return;
  }
  let h = 0;
  while h < book.HoldCount() {
    let hb = book.BaseIndex(book.HoldBaseAt(h));
    if hb >= 0 && Vector4.Distance(ppos, book.BaseAt(hb)) <= CBConfig.StrongholdReach() {
      CBStrongholdPlace(sys, game, book, h, hb);
      return;
    }
    h += 1;
  }
}

// The garrison round the base, out of V's sight: the Rival first, then two lieutenants, then the squad.
func CBStrongholdPlace(sys: ref<CyberbaneSystem>, game: GameInstance, book: ref<CBBaseBook>, h: Int32, bi: Int32) -> Void {
  let r = sys.FindRivalById(book.HoldRivalAt(h));
  let des = GameInstance.GetDynamicEntitySystem();
  let player = GetPlayer(game);
  if !IsDefined(r) || !IsDefined(des) || !IsDefined(player) {
    return;
  }
  let base = book.BaseAt(bi);
  CBRivalTakeSignature(sys, game, r);
  // Onto walkable ground near the pin, the first time (a gig's pin can be on a desk or a rooftop).
  let ground: Vector4;
  let snapped: Vector4;
  // A job active at the place (a gig played again there) is a wait, not a broken place: counted as a failure, two tries
  // during it threw the base away.
  if sys.NearQuestPins(base, CBConfig.QuestSpawnClearance()) {
    book.nextTryTick = sys.GetTickCount() + 30;
    return;
  }
  if !CBNavSnap(game, base.X, base.Y, base.Z, snapped) || !CBSettleOnGround(game, snapped, ground)
     || !CBLairPointUsable(sys, game, ground) {
    if book.BaseFailed(bi) {
      CBStrongholdUnpin(game, r.id);
      CBLog.Info(n"Rivals", "A stronghold's base could not be used twice; dropped.");
    }
    return;
  }
  // A way in from where V is. A base is the pin of a gig V finished, and the game locks many a gig's building once it is
  // done, leaving the ground inside behind a door nobody can open. A locked door is no path for a person (the game
  // opens a door to somebody only when it is unlocked), so a walk from V to the base is the test. Far off, a long route
  // can fail for reasons of its own (not loaded, too long to search), so it only counts once V is near; twice there and
  // the base is dropped, and the Rival sets up at another one (CBStrongholdReroll).
  let vGround: Vector4;
  if !CBNavPointUnder(game, player.GetWorldPosition(), vGround) {
    book.nextTryTick = sys.GetTickCount() + 6;   // V is off the walkable ground (a car roof, a ledge): ask again shortly
    return;
  }
  if !CBPointReachable(game, vGround, ground) {
    if Vector4.Distance(player.GetWorldPosition(), ground) > CBConfig.StrongholdWayInCheck() {
      book.nextTryTick = sys.GetTickCount() + 10;
      return;
    }
    book.nextTryTick = sys.GetTickCount() + 30;
    CBLog.Info(n"Rivals", "No way in to a stronghold's base from where V stands.");
    if book.BaseFailed(bi) {
      // An add-on's hold ends and the add-on decides; only Cyberbane's own moves to another of its bases.
      if CBApiIsAddOnBase(game, book.HoldBaseAt(h)) {
        CBStrongholdUnpin(game, book.HoldRivalAt(h));
        book.EndHold(h);
        return;
      }
      CBStrongholdReroll(sys, game, book, h, r, CBBaseName(game, book.HoldBaseAt(h)));
    }
    return;
  }
  book.SetBaseAt(bi, ground);
  let body: EntityID;
  let apart: array<Vector4>;   // CBPlaceOneAt keeps each of them off the spot the one before was given
  if !CBPlaceOneAt(sys, game, r.recordID, r.appearance, ground, n"CB_Hold", body, apart) {
    // Every spot was in V's sight or too near V: the place is fine, so try again shortly rather than count it against it.
    book.nextTryTick = sys.GetTickCount() + 6;
    CBLog.Info(n"Rivals", "A stronghold's Rival could not be placed yet: every spot is in V's sight or too near V.");
    return;
  }
  r.spawnedEntityId = body;
  book.placedBase = book.HoldBaseAt(h);
  let want = Min(CBConfig.StrongholdSize() - 1, CBSpawnRoom(game) - CBCrewRoomKept(game));
  let placed = 0;
  let lt = 0;
  while lt < 2 && placed < want {
    let rec = CBApexRosterRecord(r.faction, lt);
    let ltBody: EntityID;
    if TDBID.IsValid(rec) && CBPlaceOneAt(sys, game, rec, n"", ground, n"CB_Hold", ltBody, apart) {
      des.AssignTag(ltBody, n"CB_HoldLt");
      placed += 1;
    }
    lt += 1;
  }
  let grunt = CBGangTemplate(sys, r.faction);
  if TDBID.IsValid(grunt) && placed < want {
    placed += CBPlaceAround(sys, game, grunt, ground, want - placed, n"CB_Hold");
  }
  CBLog.Info(n"Rivals", s"A stronghold's garrison is in place: Rival \(r.id) and \(placed) more.");
}

// V left: the garrison goes, out of sight. The stronghold stays.
func CBStrongholdLeave(sys: ref<CyberbaneSystem>, game: GameInstance, book: ref<CBBaseBook>) -> Void {
  let h = book.HoldIndexOfBase(book.placedBase);
  if h >= 0 {
    let r = sys.FindRivalById(book.HoldRivalAt(h));
    if IsDefined(r) {
      let none: EntityID;
      r.spawnedEntityId = none;
    }
  }
  CBUntrackTagged(game, n"CB_Hold");
  CBDeleteTaggedSafe(game, n"CB_Hold", true, true);
  book.placedBase = 0;
}

// Its Rival dead with V there: the gang loses the place and ground in the district, and it pays.
func CBStrongholdCleared(sys: ref<CyberbaneSystem>, game: GameInstance, gang: CName, place: String) -> Void {
  CBEmit(n"Cyberbane/StrongholdCleared", gang, 1.0);   // to add-ons (API level 6)
  CBWeakenGang(sys, game, gang, CBConfig.StrongholdGangLoss(), n"", true);
  CBTurfNoteLocalLoss(sys, game, gang, CBConfig.StrongholdTurfLoss(), n"", true);
  let pay = CBReward(CBConfig.StrongholdPay());
  CBStreetGiveMoney(game, pay);
  CBFileLog(sys, n"StrongholdCleared", CBGameSeconds(game), CBEventDistrict(sys, game), gang, Cast<Float>(pay));
  CBSystemNote(game, CBTf(n"Cyberbane-Strongholds-Cleared", [place, CBFactionLabel(gang), s"\(pay)"]), 8.0);
  CBLog.Info(n"Rivals", s"V cleared a stronghold of \(NameToString(gang)).");
}

// Set up as they come into the world (Spawn/Spawner.reds): hostile, waiting at the base, built by what they are.
public func CBSetUpHold(sys: ref<CyberbaneSystem>, game: GameInstance, puppet: ref<ScriptedPuppet>) -> Void {
  let des = GameInstance.GetDynamicEntitySystem();
  if !IsDefined(sys) || !IsDefined(des) || !IsDefined(puppet) || !CBStillStanding(puppet) {
    return;
  }
  let id = puppet.GetEntityID();
  CBSetUpStreet(sys, game, puppet, true);
  let r = CBFindRivalByBody(sys, id);
  if IsDefined(r) {
    CBMarkRivalBody(puppet, r);
    CBRivalNoteBody(game, r, puppet);
    CBKitApexMember(puppet);
    CBKitRivalTraits(puppet as NPCPuppet, r);
    CBApplyRivalApexBuff(sys, game, puppet, r, CBRoleLeader());
    CBShowBossBar(puppet);
    return;
  }
  if des.IsTagged(id, n"CB_HoldLt") {
    CBKitApexMember(puppet);
    CBApplyApexBuild(sys, game, puppet, CBConfig.StrongholdLtGrade(), CBApexStrengthFraction(), 1.0);
    return;
  }
  CBKitSquadMember(puppet);
  CBApplyCrewBuild(sys, game, puppet);
}

// ---- The stash ----------------------------------------------------------------------------------------------
//
// A cleared stronghold leaves what its Rival kept there on the floor, to go through: the game's drop bag, laid the way
// the game lays one when V drops things from the backpack (RPGManager.DropManyItems: the owner holds the items,
// LootManager.SpawnItemDropOfManyItems moves them to a bag at a spot).

public class CBHoldStashBook extends ScriptableSystem {
  private persistent let m_owed: Bool;
  private persistent let m_x: Float;
  private persistent let m_y: Float;
  private persistent let m_z: Float;
  private persistent let m_hash: Int32;

  public static func Get(game: GameInstance) -> ref<CBHoldStashBook> {
    let c = GameInstance.GetScriptableSystemsContainer(game);
    return IsDefined(c) ? c.Get(n"CBHoldStashBook") as CBHoldStashBook : null;
  }

  public func Owed() -> Bool { return this.m_owed; }
  public func At() -> Vector4 { return new Vector4(this.m_x, this.m_y, this.m_z, 1.0); }
  public func Hash() -> Int32 { return this.m_hash; }

  public func Owe(at: Vector4, hash: Int32) -> Void {
    this.m_owed = true;
    this.m_x = at.X;
    this.m_y = at.Y;
    this.m_z = at.Z;
    this.m_hash = hash;
  }

  public func Clear() -> Void {
    this.m_owed = false;
    this.m_x = 0.0;
    this.m_y = 0.0;
    this.m_z = 0.0;
    this.m_hash = 0;
  }
}

public func CBHoldStashOwe(game: GameInstance, at: Vector4, hash: Int32) -> Void {
  let book = CBHoldStashBook.Get(game);
  if IsDefined(book) {
    book.Owe(at, hash);
    CBLog.Info(n"Rivals", "A cleared stronghold's stash is owed, to be laid once the fight is over.");
  }
}

func CBHoldStashTick(sys: ref<CyberbaneSystem>, game: GameInstance, player: ref<PlayerPuppet>) -> Void {
  let book = CBHoldStashBook.Get(game);
  if !IsDefined(book) || !book.Owed() || player.IsInCombat() || IsDefined(player.GetMountedVehicle()) || !CBWorldStable(game)
     || Vector4.Distance(player.GetWorldPosition(), book.At()) > CBConfig.StrongholdStashReach() {
    return;
  }
  // Owed until V has it: a look at which nothing could be given is tried again on the next.
  if CBHoldStashDrop(sys, game, player, book.At(), book.Hash()) {
    book.Clear();
  }
}

// The stash: two tiers of loot in the game's drop bag (CBLootBagAt), and a line saying where. True when V has it, in a bag or on them.
func CBHoldStashDrop(sys: ref<CyberbaneSystem>, game: GameInstance, player: ref<PlayerPuppet>, at: Vector4, hash: Int32) -> Bool {
  let tiers: array<Int32> = [CBLootTierApex(), CBLootTierApex() + 1];
  let laid = CBLootBagAt(sys, game, player, at, tiers);
  if laid == 0 {
    return false;
  }
  let place = CBBaseName(game, hash);
  if laid > 0 {
    CBLog.Info(n"Rivals", s"A cleared stronghold's stash was laid: \(laid) kinds of item in a bag.");
    if CBMessagesOn() {
      CBSystemNote(game, CBTf(n"Cyberbane-Strongholds-Stash", [place]), 7.0);
    }
  } else {
    CBLog.Info(n"Rivals", "The game would not lay a stronghold's stash; its things stay with V.");
    if CBMessagesOn() {
      CBSystemNote(game, CBTf(n"Cyberbane-Strongholds-StashKept", [place]), 7.0);
    }
  }
  return true;
}

// The game's bag takes items from its owner (LootManager.SpawnItemDropOfManyItems with V as owner, the way V's own
// dropped items go), so each is given to V first, and only general items and consumables go in the bag. How many kinds
// were laid; -1 when V has the things but there is no bag; 0 only when nothing was given, the one answer worth asking
// again after.
func CBLootBagAt(sys: ref<CyberbaneSystem>, game: GameInstance, player: ref<PlayerPuppet>, at: Vector4, tiers: array<Int32>) -> Int32 {
  let ts = GameInstance.GetTransactionSystem(game);
  let lm = GameInstance.GetLootManager(game);
  if !IsDefined(ts) || !IsDefined(lm) || !IsDefined(player) {
    return 0;
  }
  let ids: array<TweakDBID>;
  let counts: array<Int32>;
  for t in tiers {
    CBLootRoll(t, ids, counts);
  }
  let scale = CBLootLevelScale(game) * sys.WornPerk().lootMult;
  let bag: array<DropInstruction>;
  let given = false;
  let i = 0;
  while i < Min(ArraySize(ids), ArraySize(counts)) {
    let item = ItemID.FromTDBID(ids[i]);
    let n = Max(1, RoundF(Cast<Float>(counts[i]) * scale));
    if ts.GiveItem(player, item, n) {
      given = true;
      let cat = RPGManager.GetItemCategory(item);
      if Equals(cat, gamedataItemCategory.General) || Equals(cat, gamedataItemCategory.Consumable) {
        ArrayPush(bag, DropInstruction.Create(item, n));
      }
    }
    i += 1;
  }
  if ArraySize(bag) == 0 {
    return given ? -1 : 0;
  }
  let ground: Vector4;
  let snapped: Vector4;
  let spot = CBNavSnap(game, at.X, at.Y, at.Z, snapped) && CBSettleOnGround(game, snapped, ground) ? ground : at;
  return lm.SpawnItemDropOfManyItems(player, bag, n"playerDropBag", new Vector4(spot.X, spot.Y, spot.Z + 0.3, 1.0)) ? ArraySize(bag) : -1;
}
