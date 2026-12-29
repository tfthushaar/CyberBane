// Cyberbane - V in the crew's war
//
// Every order, and every move of theirs the crew hears of, has a place and a deadline. V reaching the place before it
// makes it a fight there and then: the gang's people placed through the street events' spawner, in waves while V holds
// the place, the crew called in, and a few of the squads' own people at V's side. A lieutenant is the Rival met where
// they were last seen, as any lead is. Won when their last wave breaks or their lieutenant falls, and what they had on
// them is V's.

// The kind name a war fight's street event had: no longer used, kept so an add-on can never take it (API/EventKinds.reds).
public func CBEvWarFight() -> CName = n"WarFight"

// One fight at a time, for the session: whose war, an order, their move, a rescue or a counterattack, the waves, and the
// squads' people who came. Each wave is one of their hit squads, sent the way the lane sends one (Spawn/HitSquad.reds,
// CBSendHitSquad), its apex squad with the last wave, and beaten when the hit squad is (Spawn/Queue.reds,
// CBOnCrewBeaten). The squads' people outlive the fight until they have walked off (CBWarSquadsLeave).
public class CBWarFightBook extends ScriptableSystem {
  public let gang: CName;
  public let isOrder: Bool;
  public let order: Int32;         // the order fought, kept for the spoils once the war has moved on
  public let rescue: Int32;        // the member being rescued, 0 for none
  public let counter: Bool;        // a counterattack on the crew's corners (Reactions/CrewLife.reds)
  public let raid: Bool;           // their raid on the crew's home: home ground stands open to them while it lasts
  public let on: Bool;
  public let cuttersUsed: Bool;
  public let wave: Int32;
  public let waves: Int32;
  public let size: Int32;
  public let apex: Int32;          // above 0: their apex squad comes with the last wave
  public let bestCame: Bool;       // and it did, with this wave
  public let at: Vector4;
  public let arrived: Bool;        // somebody of theirs has stood in the world this fight
  public let waveBeaten: Bool;     // this wave's hit squad is beaten (CBWarCrewBeaten)
  public let emptyLooks: Int32;    // looks in a row with nobody of theirs in the world or on the way
  public let downTotal: Int32;     // their people down this fight
  public let byVTotal: Int32;      // and how many of them by V's side
  public let nextTry: Int32;       // tick: a fight nobody could be sent to is tried again from here
  public let toldHeld: Float;      // the deadline of the fight V was told is holding off
  public let settled: Int32;       // settled by words while on (a deal, or V at their mercy): the outcome + 10, 0 for none
  public let squadIds: array<EntityID>;

  public static func Get(game: GameInstance) -> ref<CBWarFightBook> {
    let c = GameInstance.GetScriptableSystemsContainer(game);
    return IsDefined(c) ? c.Get(n"CBWarFightBook") as CBWarFightBook : null;
  }

  private func OnRestored(saveVersion: Int32, gameVersion: Int32) -> Void {
    this.Reset();
    this.nextTry = 0;
    ArrayClear(this.squadIds);
  }

  public func Reset() -> Void {
    this.gang = n"";
    this.isOrder = false;
    this.order = 0;
    this.rescue = 0;
    this.counter = false;
    this.raid = false;
    this.on = false;
    this.cuttersUsed = false;
    this.wave = 0;
    this.waves = 0;
    this.size = 0;
    this.apex = 0;
    this.bestCame = false;
    this.arrived = false;
    this.waveBeaten = false;
    this.emptyLooks = 0;
    this.downTotal = 0;
    this.byVTotal = 0;
    this.settled = 0;
  }
}

// What `vResult` says when V held the place and nobody of theirs came (CBWarResolveOrder): on screen values are the
// outcome + 10, off screen 0.
public func CBWarNoShow() -> Int32 = 1

// Is V at the place of the order (isOrder) or their move, and able to fight for it? A war settles nothing there as if V
// were somewhere else: V standing on the pin when the hour came was rolled off screen, "beaten" with nobody of theirs in
// sight, and one of the crew standing beside V "taken".
public func CBWarVHolds(game: GameInstance, f: ref<CBWarFront>, isOrder: Bool) -> Bool {
  let player = GetPlayer(game);
  if !IsDefined(f) || !IsDefined(player) || CBVDown(game) || !CBPlayerIsVHere(player) {
    return false;
  }
  let at = isOrder ? f.OrderPlace() : f.MovePlace();
  return CBWarSpotKnown(at) && CBWarDistTo(player, at) <= CBConfig.WarFightReach();
}

// The war fight with this gang ended in words, not a fight: a deal at a parley, or V at their mercy (Reactions/Mercy.reds).
// Called before their people are called off, which would read as their side gone.
public func CBWarFightSettle(game: GameInstance, gang: CName, outcome: Int32) -> Void {
  if CBWarFightCrew(game, gang) {
    CBWarFightBook.Get(game).settled = outcome + 10;
  }
}

func CBWarSpotKnown(at: Vector4) -> Bool {
  return AbsF(at.X) > 0.5 || AbsF(at.Y) > 0.5;
}

func CBWarDistTo(player: ref<PlayerPuppet>, at: Vector4) -> Float {
  let ppos = player.GetWorldPosition();
  return AbsF(ppos.Z - at.Z) <= CBConfig.EventSameLevel() ? Vector4.Distance2D(ppos, at) : Vector4.Distance(ppos, at);
}

// Is this war's order (isOrder) or move being fought on screen right now?
public func CBWarFightOnFor(game: GameInstance, gang: CName, isOrder: Bool) -> Bool {
  let wf = CBWarFightBook.Get(game);
  return IsDefined(wf) && wf.on && !wf.counter && wf.rescue == 0 && Equals(wf.gang, gang) && Equals(wf.isOrder, isOrder);
}

// The gang raiding the crew's home right now, n"" for none: home ground stands open to them while the fight lasts
// (Spawn/HomeGround.reds, CBHomeHolds and CBHomePointQuiet), and to nobody else.
public func CBHomeRaidGang(game: GameInstance) -> CName {
  let wf = CBWarFightBook.Get(game);
  return IsDefined(wf) && wf.on && wf.raid ? wf.gang : n"";
}

// Is a hit squad of this gang one of the war fight's waves?
public func CBWarFightCrew(game: GameInstance, gang: CName) -> Bool {
  let wf = CBWarFightBook.Get(game);
  return IsDefined(wf) && wf.on && IsNameValid(gang) && Equals(wf.gang, gang);
}

// Their hit squad is beaten (Spawn/Queue.reds, CBOnCrewBeaten): the wave is over, and the war tick sends the next or
// settles it. True when it was the war's.
public func CBWarCrewBeaten(game: GameInstance, gang: CName) -> Bool {
  if !CBWarFightCrew(game, gang) {
    return false;
  }
  CBWarFightBook.Get(game).waveBeaten = true;
  return true;
}

// One of the war fight's people down (Signals/CombatSignals.reds): counted for how it went, and whose hand it was.
public func CBWarCrewDown(game: GameInstance, puppet: ref<ScriptedPuppet>) -> Void {
  let wf = CBWarFightBook.Get(game);
  if !IsDefined(wf) || !wf.on || !IsDefined(puppet) {
    return;
  }
  wf.downTotal += 1;
  if CBTakenOutByVSide(game, puppet) {
    wf.byVTotal += 1;
  }
}

// Nothing of a war is fought while V cannot be: the story, a scene, a job, somewhere safe, the police, another mod's
// event; nor while another crew or apex squad is out or on its way, which the one hit squad at a time would mix with
// theirs; nor on home ground that holds them back, unless it is the home they are raiding.
func CBWarFightHeld(sys: ref<CyberbaneSystem>, game: GameInstance, gang: CName, raid: Bool) -> Bool {
  return !CBWorldStable(game) || CBArrivalsHeldBase(sys, game) || sys.IsInSafeZone()
      || CBLaneBusy(sys, game, CBLaneSquad()) || CBLaneBusy(sys, game, CBLaneApex())
      || (!raid && CBHomeHolds(sys, gang));
}

// One wave: a hit squad of theirs, its apex squad with the last when the war's best are coming and the gang can send
// them (the four chairs then come out of the wave's size). They come to the place V is holding, found already, as a
// crew whose car pulls up beside V is. False when nobody could be sent.
func CBWarSendWave(sys: ref<CyberbaneSystem>, game: GameInstance, wf: ref<CBWarFightBook>) -> Bool {
  let fs = sys.FindFaction(wf.gang);
  if !IsDefined(fs) || !TDBID.IsValid(fs.sampleRecord) || !CBFactionFieldsSquads(wf.gang) {
    return false;
  }
  let best = wf.wave >= wf.waves && wf.apex > 0 && CBCrewBringsApex(sys, fs);
  let crew = best ? Max(2, wf.size - CBConfig.ApexStrikeTeamSize()) : wf.size;
  if !CBSendHitSquad(sys, game, fs, crew, best, false, false, CBGameSeconds(game)) {
    return false;
  }
  wf.bestCame = best;
  wf.waveBeaten = false;
  CBHuntBegin(sys, game, wf.gang);
  CBHuntCrewPulledUp(sys, game);
  return true;
}

// Is V there for the order (isOrder) or their move? True while a fight on screen is under way or waiting on the moment,
// so the war does not settle it off screen meanwhile. V reaching the place before the deadline starts it at once.
public func CBWarFightNear(sys: ref<CyberbaneSystem>, game: GameInstance, f: ref<CBWarFront>, isOrder: Bool, now: Float) -> Bool {
  let wf = CBWarFightBook.Get(game);
  let player = GetPlayer(game);
  if !IsDefined(wf) || !IsDefined(player) || !IsDefined(f) {
    return false;
  }
  if CBWarFightOnFor(game, f.gang, isOrder) {
    return CBWarFightWatch(sys, game, wf, f, now);
  }
  let at = isOrder ? f.OrderPlace() : f.MovePlace();
  let deadline = isOrder ? f.orderAt : f.moveAt;
  if wf.on || !CBWarSpotKnown(at) || deadline <= 0.0 {
    return false;
  }
  let dist = CBWarDistTo(player, at);
  // A lieutenant seen somewhere is the Rival at that place: the lead brings them, and the war waits on how that meeting
  // goes, past its hour too while they are out. One nobody has seen is fought for like any order, among their people.
  if isOrder && f.order == CBWarOrderLieutenant() && CBWarLieutenantSeen(sys, f) {
    return CBWarLieutenantWatch(sys, game, f, dist, now > deadline);
  }
  let raid = !isOrder && f.move == CBWarMoveRaid();
  // Off a busy corner before it starts, once for each place, as V comes into reach (CBQuietSpotNear). Never a raid on
  // the crew's own home.
  if !raid && !(isOrder ? f.orderQuiet : f.moveQuiet) && dist <= CBConfig.WarFightReach() && CBWorldStable(game)
     && CBNavmeshReady(game, at) {
    let quiet: Vector4;
    let moved = CBQuietSpotNear(sys, game, at, quiet);
    if moved {
      if isOrder { f.SetOrderPlace(quiet); } else { f.SetMovePlace(quiet); }
      at = quiet;
      dist = CBWarDistTo(player, at);
      CBLog.Info(n"War", s"The fight with \(NameToString(f.gang)) moved off a busy corner, away from the police or the crowd.");
    }
    if isOrder { f.orderQuiet = true; } else { f.moveQuiet = true; }
  }
  if now > deadline || dist > CBConfig.WarFightReach() {
    return false;
  }
  if CBWarFightHeld(sys, game, f.gang, raid) {
    CBWarSayHeld(sys, game, wf, f.gang, deadline, raid);
    return true;   // it waits for the moment, until its deadline
  }
  if sys.GetTickCount() < wf.nextTry {
    return false;
  }
  return CBWarFightStart(sys, game, wf, f, isOrder, at, raid);
}

// V is at the place and nobody comes: told why, once for each fight. Standing on the pin with no word read as broken.
func CBWarSayHeld(sys: ref<CyberbaneSystem>, game: GameInstance, wf: ref<CBWarFightBook>, gang: CName, deadline: Float, raid: Bool) -> Void {
  if wf.toldHeld == deadline || !CBMessagesOn() || !CBWorldStable(game) || sys.GetStoryHold() != CBStoryNone() || CBPlayerInScene(game) {
    return;
  }
  let why = sys.IsInSafeZone() ? CBT(n"Cyberbane-SafeAreas-YouAreSomewhereSafe") : "";
  if StrLen(why) == 0 && (CBArrivalsHeldBase(sys, game) || (!raid && CBHomeHolds(sys, gang))) {
    why = CBArrivalsHeldWhy(sys, game);
  }
  if StrLen(why) > 0 {
    wf.toldHeld = deadline;
    CBSystemNote(game, CBTf(n"Cyberbane-GangWar-FightHeld", [CBCapFirst(CBFactionLabel(gang)), why]), 7.0);
  }
}

func CBWarFightStart(sys: ref<CyberbaneSystem>, game: GameInstance, wf: ref<CBWarFightBook>, f: ref<CBWarFront>, isOrder: Bool,
                     at: Vector4, raid: Bool) -> Bool {
  wf.Reset();
  wf.gang = f.gang;
  wf.isOrder = isOrder;
  wf.order = isOrder ? f.order : 0;
  wf.raid = raid;
  wf.wave = 1;
  wf.waves = CBWarWaves(f, isOrder);
  wf.size = CBWarFightSize(game, f, isOrder);
  // Their best come with the last wave, at their boss's always, otherwise unless the knives got to them first.
  wf.apex = (isOrder && f.order == CBWarOrderStorm()) || !CBSquadKindOn(game, CBSquadKnives()) ? 1 : 0;
  wf.at = at;
  wf.on = true;   // first: a raid's home ground opens for the wave (CBHomeRaidGang)
  if !CBWarSendWave(sys, game, wf) {
    wf.Reset();
    wf.nextTry = sys.GetTickCount() + CBConfig.WarFightRetryTicks();
    return false;
  }
  CBSkipTimeWithdraw(game, n"War");
  // The crew comes: everybody free, and the party on this war's streets; then the squads' own, then a friend gang's.
  if StrLen(CBCrewCallBlocked(sys, game, true)) == 0 {
    CBCrewCall(sys, game, true);
  }
  CBWarSquadsJoin(sys, game, wf, isOrder ? f.order : 0, f.gang, wf.size);
  if IsNameValid(f.ally) {
    CBWarAllyComes(sys, game, f.ally);
  }
  if CBMessagesOn() {
    let label = CBFactionLabel(f.gang);
    CBCrewText(sys, game, CBCrewSecond(game), wf.waves > 1 ? CBTf(n"Cyberbane-GangWar-FightHereWaves", [label]) : CBTf(n"Cyberbane-GangWar-FightHere", [label]), true, true);
  }
  CBLog.Info(n"War", s"V is there: the fight with \(NameToString(f.gang)) is on screen (\(wf.size) of theirs in the first of \(wf.waves) waves, order \(isOrder), raid \(raid), \(ArraySize(wf.squadIds)) of the squads with V).");
  return true;
}

// How many waves of theirs: two for their corners, a stash or a hit on the crew's own streets or home, three for their
// boss, one for anything else.
func CBWarWaves(f: ref<CBWarFront>, isOrder: Bool) -> Int32 {
  if isOrder {
    if f.order == CBWarOrderStorm() { return 3; }
    if f.order == CBWarOrderCorners() || f.order == CBWarOrderStash() { return 2; }
    return 1;
  }
  return f.move == CBWarMoveCorner() || f.move == CBWarMoveRaid() ? 2 : 1;
}

// How many of theirs in the first wave: by the order and their manpower, fewer when the fighters hit the flank first (S6).
func CBWarFightSize(game: GameInstance, f: ref<CBWarFront>, isOrder: Bool) -> Int32 {
  let base = CBConfig.WarFightSize();
  if isOrder && f.order == CBWarOrderStorm() {
    base = CBConfig.WarStormSize();
  }
  if isOrder && f.order == CBWarOrderStash() {
    base -= 1;
  }
  let wb = CBWarBook.Get(game);
  let men = IsDefined(wb) ? wb.Men(f.gang) : 100.0;
  let n = Cast<Float>(base) * (0.5 + 0.5 * ClampF(men / 100.0, 0.0, 1.0));
  if CBSquadKindOn(game, CBSquadGuns()) {
    n *= 0.75;
  }
  return Clamp(RoundF(n), 2, CBConfig.WarStormSize());
}

// Somebody of a hit squad down in the world near V, dead or knocked out.
func CBWarAnyLying(game: GameInstance) -> Bool {
  let des = GameInstance.GetDynamicEntitySystem();
  if !IsDefined(des) {
    return false;
  }
  let tags: array<CName> = [n"CB_Squad", n"CB_Apex"];
  for tag in tags {
    let ids = des.GetTaggedIDs(tag);
    for id in ids {
      let p = GameInstance.FindEntityByID(game, id) as ScriptedPuppet;
      if CBIsDown(p) {   // not one streaming out
        return true;
      }
    }
  }
  return false;
}

// Is any of this fight's wave still on the way: a car, its convoy, their apex squad walking in. Never anybody else's coming
// (CBHuntPending): a Rival close by waits for the fight to be over, so the fight waiting for the Rival never ended.
func CBWarWaveComing(sys: ref<CyberbaneSystem>, gang: CName) -> Bool {
  return sys.HasPendingArrival() || sys.HasConvoyLegs() || Equals(sys.GetApexMusterFaction(), gang);
}

// How a wave of a war fight stands: 0 still on, 1 beaten, 2 lost (V down, or gone after somebody of theirs came),
// 3 let go (nobody of theirs ever came before V left), 4 nobody of theirs ever came while V held the place.
func CBWarWaveState(sys: ref<CyberbaneSystem>, game: GameInstance, wf: ref<CBWarFightBook>) -> Int32 {
  let player = GetPlayer(game);
  if !IsDefined(player) {
    return 0;
  }
  if !wf.arrived && (CBLiveTaggedPresent(game, n"CB_Squad") || CBLiveTaggedPresent(game, n"CB_Apex")) {
    wf.arrived = true;
  }
  let far = CBWarDistTo(player, wf.at) > CBConfig.WarFightLeave();
  // Lost when V fell for good. Down for a moment (Second Heart brings V back up), the fight waits: it read as lost on
  // the war tick that caught V's three seconds on the ground, and a fight V got up and won came back "thrown back".
  if wf.arrived && CBVFellForGood(game) {
    return 2;
  }
  if CBVDown(game) {
    return 0;
  }
  if wf.waveBeaten {
    return 1;
  }
  if wf.arrived && far {
    return 2;
  }
  // Nobody of theirs in the world or on the way for a while: a car and the walk-in after it both came to nothing, or the
  // story took them out of the world. Their hit squad can stay on the books then, and the fight with it.
  let anyone = CBLiveTaggedPresent(game, n"CB_Squad") || CBLiveTaggedPresent(game, n"CB_Apex") || CBWarWaveComing(sys, wf.gang)
            || sys.GetTopUpWanted() > 0;
  wf.emptyLooks = anyone ? 0 : wf.emptyLooks + 1;
  // Nobody left standing and some of them lying here: beaten. The last one knocked out, not killed, tells nobody.
  // Not while any of them is only out of the world, V a street away.
  if wf.arrived && wf.emptyLooks >= 2 && CBWarAnyLying(game)
     && !CBHuntersLeftBehind(sys, game, GameInstance.GetDynamicEntitySystem()) {
    sys.SetActiveSquadFaction(n"");
    return 1;
  }
  if far || !Equals(sys.GetActiveSquadFaction(), wf.gang) || wf.emptyLooks > CBConfig.WarWaveEmptyLooks() {
    if far {
      return 3;
    }
    // V still holds the place. Their people came and none of them stands here now: the wave is beaten, whatever cleared
    // their hit squad off the books. It was let go and rolled off screen, so a fight V won came back "thrown back".
    if wf.arrived {
      if CBLiveTaggedPresent(game, n"CB_Squad") || CBLiveTaggedPresent(game, n"CB_Apex") {
        return 0;   // some of them still standing: V puts them down, or leaves the place to them
      }
      if Equals(sys.GetActiveSquadFaction(), wf.gang) {
        sys.SetActiveSquadFaction(n"");
      }
      return 1;
    }
    return 4;
  }
  return 0;
}

// While the fight is on: a wave beaten brings the next, the last beaten is a win; V down or gone is a loss.
func CBWarFightWatch(sys: ref<CyberbaneSystem>, game: GameInstance, wf: ref<CBWarFightBook>, f: ref<CBWarFront>, now: Float) -> Bool {
  // Settled in words while it was on (CBWarFightSettle): as it was settled.
  if wf.settled > 0 {
    let agreed = wf.settled - 10;
    let wasOrderS = wf.isOrder;
    CBWarFightOver(sys, game, wf);
    if wasOrderS {
      CBWarResolveOrder(sys, game, f, agreed + 10);
    } else {
      CBWarResolveMove(sys, game, f, agreed >= CBWarOutcomeStalemate());
    }
    CBLog.Info(n"War", s"The fight with \(NameToString(f.gang)) was settled in words (outcome \(agreed)).");
    return true;
  }
  let state = CBWarWaveState(sys, game, wf);
  if state == 0 {
    return true;
  }
  if state == 3 || state == 4 {
    // Nobody of theirs came. V gone first: settled off screen, as its deadline would. V still holding the place: they
    // never showed, and it is the crew's. Only resetting the fight left the order standing with V still at its place,
    // so the same fight started again a moment later, squads, crew call and all.
    let wasOrder = wf.isOrder;
    CBWarFightOver(sys, game, wf);
    if wasOrder {
      CBWarResolveOrder(sys, game, f, state == 4 ? CBWarNoShow() : 0);
    } else {
      CBWarResolveMove(sys, game, f, state == 4);
    }
    CBLog.Info(n"War", state == 4 ? s"Nobody of \(NameToString(f.gang)) came while V held the place."
                                  : s"The fight with \(NameToString(f.gang)) came to nothing on screen; settled off screen.");
    return true;
  }
  let lost = state == 2;
  if !lost && wf.wave < wf.waves && CBWarNextWave(sys, game, wf) {
    return true;
  }
  let down = wf.downTotal;
  let mine = wf.byVTotal;
  let outcome = lost ? CBWarOutcomeLost() : (mine * 2 >= down ? CBWarOutcomeDecisive() : CBWarOutcomeWon());
  let isOrder = wf.isOrder;
  let order = wf.order;
  CBWarFightOver(sys, game, wf);
  if isOrder {
    CBWarResolveOrder(sys, game, f, outcome + 10);
  } else {
    CBWarResolveMove(sys, game, f, !lost);
    if !lost && CBSquadKindOn(game, CBSquadWatch()) {
      f.heldBehind = true;   // the guards hold the place after
    }
  }
  if !lost {
    CBWarFightSpoils(sys, game, isOrder, order);
    CBCrewOweParty(game, CBPartyWar(), f.gang);
  }
  CBLog.Info(n"War", s"The fight with \(NameToString(f.gang)) is over: \(lost ? "V lost it" : "their side broke") (\(down) of theirs down, \(mine) by V).");
  return true;
}

// Their wave beaten and more of them coming: the next, a little smaller, their best with the last. False when nobody
// more could be sent; then it is won as it stands.
func CBWarNextWave(sys: ref<CyberbaneSystem>, game: GameInstance, wf: ref<CBWarFightBook>) -> Bool {
  // V has left the place: it is won as it stands.
  let player = GetPlayer(game);
  if !IsDefined(player) || CBWarDistTo(player, wf.at) > CBConfig.WarFightLeave() {
    return false;
  }
  let was = wf.size;
  wf.wave += 1;
  wf.size = Max(2, RoundF(Cast<Float>(was) * CBConfig.WarWaveShare()));
  if !CBWarSendWave(sys, game, wf) {
    wf.wave -= 1;
    wf.size = was;
    return false;
  }
  wf.emptyLooks = 0;
  if CBMessagesOn() {
    let label = CBFactionLabel(wf.gang);
    CBCrewText(sys, game, CBCrewSecond(game), wf.bestCame ? CBTf(n"Cyberbane-GangWar-WaveLast", [label]) : CBTf(n"Cyberbane-GangWar-WaveMore", [label]), true, true);
  }
  CBLog.Info(n"War", s"Wave \(wf.wave) of \(wf.waves) from \(NameToString(wf.gang)): \(wf.size) more\(wf.bestCame ? ", their apex squad with them" : "").");
  return true;
}

// Every way a war fight ends comes here: the book cleared, and the squads' people sent home.
func CBWarFightOver(sys: ref<CyberbaneSystem>, game: GameInstance, wf: ref<CBWarFightBook>) -> Void {
  CBWarSquadsLeave(sys, game, wf);
  wf.Reset();
}

// A fight won on screen leaves what they had on them: a bag where V stands, as a stronghold's stash does, better for a
// bigger fight.
func CBWarFightSpoils(sys: ref<CyberbaneSystem>, game: GameInstance, isOrder: Bool, order: Int32) -> Void {
  let player = GetPlayer(game);
  if !IsDefined(player) {
    return;
  }
  let tiers: array<Int32>;
  if isOrder && order == CBWarOrderStorm() {
    ArrayPush(tiers, 3);
    ArrayPush(tiers, 4);
  } else {
    if isOrder && order == CBWarOrderStash() {
      ArrayPush(tiers, 2);
      ArrayPush(tiers, 3);
    } else {
      ArrayPush(tiers, 2);
    }
  }
  if CBLootBagAt(sys, game, player, player.GetWorldPosition(), tiers) > 0 && CBMessagesOn() {
    CBSystemNote(game, CBT(n"Cyberbane-GangWar-FightSpoils"), 5.0);
  }
}

func CBWarLieutenantSeen(sys: ref<CyberbaneSystem>, f: ref<CBWarFront>) -> Bool {
  let r = sys.FindRivalById(f.orderTarget);
  return IsDefined(r) && IsDefined(CBSightingFor(sys, r));
}

// A lieutenant on screen: V near the lead's place, and the Rival still out there. Their fall while the order is on, by
// whoever's hand, settles it as won. Past its hour (`late`) the war waits only while they are out with V: a meeting under
// way, never one not begun.
func CBWarLieutenantWatch(sys: ref<CyberbaneSystem>, game: GameInstance, f: ref<CBWarFront>, dist: Float, late: Bool) -> Bool {
  let r = sys.FindRivalById(f.orderTarget);
  if !IsDefined(r) {
    return false;
  }
  if r.state != EnumInt(ECBRivalState.Active) && r.state != EnumInt(ECBRivalState.Hunting) {
    f.ltGone = true;
    f.theirWeary = ClampF(f.theirWeary + 10.0, 0.0, 100.0);
    CBWarResolveOrder(sys, game, f, CBWarOutcomeWon() + 10);
    return true;
  }
  if late {
    return CBRivalBodyPresent(game, r);
  }
  return dist <= CBLairLeaveDistance();
}

// A friend gang in the war sends a few of its people to the fight (W5), the way an allied gang lends a crew.
func CBWarAllyComes(sys: ref<CyberbaneSystem>, game: GameInstance, ally: CName) -> Void {
  let war = CBWarBook.Get(game);
  let base = CBGangTemplate(sys, ally);
  if !IsDefined(war) || !TDBID.IsValid(base) || ArraySize(war.crewIds) > 0 || CBSpawnRoom(game) < 4 {
    return;
  }
  let body: EntityID;
  let ring = 0;
  let k = 0;
  while k < CBConfig.WarAllyFighters() {
    if CBSpawnOnSide(game, base, n"", n"CB_Ally", CBConfig.CrewSpawnDistance(), body, ring, n"CB_Follower") > 0 {
      ArrayPush(war.crewIds, body);
    }
    k += 1;
  }
  if ArraySize(war.crewIds) > 0 {
    let now = CBGameSeconds(game);
    war.crewSentTick = sys.GetTickCount();
    war.crewGang = ally;
    war.crewUntil = now + 2.0 * CBConfig.SecondsPerHour();
    war.crewAway = 0;
    war.crewLeaving = false;
  }
}

// ---- The squads' own people in the fight -----------------------------------------------------------------------------

// A few of every squad's people come to V's fight: two from a squad on the order's own work (or the fighters and the
// guards when the crew's own streets are hit), one from any other. Followers of V, as a friend gang's lent people are,
// placed only in the room their wave leaves.
public func CBWarSquadsJoin(sys: ref<CyberbaneSystem>, game: GameInstance, wf: ref<CBWarFightBook>, order: Int32, enemy: CName, enemies: Int32) -> Void {
  let sb = CBSquadBook.Get(game);
  let book = CBCrewBook.Get(game);
  let des = GameInstance.GetDynamicEntitySystem();
  if !IsDefined(sb) || !IsDefined(book) || !IsDefined(des) || !CBMyCrewOn() {
    return;
  }
  let room = Min(CBConfig.WarSquadFightersMax(), CBSpawnRoom(game) - enemies - CBConfig.WarFightRoomKept());
  let sent = 0;
  let i = 0;
  while i < sb.Count() && sent < room {
    let s = sb.At(i);
    i += 1;
    if IsDefined(s) && s.heads >= 2 {
      let record = CBSquadFighterRecord(sys, game, book, s, enemy);
      let mainWork = order > 0 ? CBSquadOrderWork(s.kind, order) : (s.kind == CBSquadGuns() || s.kind == CBSquadWatch());
      let want = Min(mainWork ? 2 : 1, s.heads);
      let k = 0;
      while k < want && sent < room && TDBID.IsValid(record) {
        let body: EntityID;
        let ring = 0;
        if CBSpawnOnSide(game, record, n"", n"CB_Ally", CBConfig.CrewSpawnDistance(), body, ring, n"CB_Follower") > 0 {
          des.AssignTag(body, n"CB_WarSide");
          ArrayPush(wf.squadIds, body);
          sent += 1;
          k += 1;
        } else {
          k = want;   // nowhere to put them: nobody else from this squad either
        }
      }
    }
  }
  if sent > 0 {
    CBLog.Info(n"War", s"\(sent) of the squads' people came to V's fight.");
  } else {
    CBLog.Info(n"War", s"None of the squads' people came: room for \(room) beside \(enemies) of theirs (\(CBSpawnRoomNote(game))), \(sb.Count()) squads.");
  }
}

// What a squad's people look like: their leader's old gang's people, else another crew member's old gang's; never the
// gang being fought, so nobody on V's side wears the enemy's colours, and never a crew member's own body (a solo
// leader's squad came out as copies of that member, and read as V's crew turning on V once the fight was over).
// Nor a gang hostile to V: in its colours V's own side read as the enemy, and other mods and the game's own gang
// hostility took them for it. With none to go by, the Afterlife's solos when Phantom Liberty is there.
func CBSquadLookFits(sys: ref<CyberbaneSystem>, faction: CName, enemy: CName) -> Bool {
  if !IsNameValid(faction) || Equals(faction, enemy) {
    return false;
  }
  let score = sys.GetScore();
  let p = IsDefined(score) ? score.GetPosture(faction) : ECBPosture.Neutral;
  return !Equals(p, ECBPosture.Hostile) && !Equals(p, ECBPosture.Vendetta);
}

func CBSquadFighterRecord(sys: ref<CyberbaneSystem>, game: GameInstance, book: ref<CBCrewBook>, s: ref<CBSquad>, enemy: CName) -> TweakDBID {
  let m = book.Find(s.leader);
  if IsDefined(m) && CBSquadLookFits(sys, m.faction, enemy) {
    let t = CBGangTemplate(sys, m.faction);
    if TDBID.IsValid(t) {
      return t;
    }
  }
  // Somebody else on the roster from a gang that is not this one.
  let j = 0;
  while j < book.Count() {
    let o = book.At(j);
    j += 1;
    if IsDefined(o) && CBSquadLookFits(sys, o.faction, enemy) {
      let t2 = CBGangTemplate(sys, o.faction);
      if TDBID.IsValid(t2) {
        return t2;
      }
    }
  }
  if IsEP1() {
    let solo = CBHunterRecord(s.leader, n"");
    if TDBID.IsValid(solo) {
      return solo;
    }
  }
  return TDBID.None();
}

// The fight is over: the squads' people stop following V and walk off, and are taken out of the world once V can't see
// them (CBDeleteTaggedSafe hands anybody still in view to the orphan sweep). The fallen stay where they fell.
func CBWarSquadsLeave(sys: ref<CyberbaneSystem>, game: GameInstance, wf: ref<CBWarFightBook>) -> Void {
  if ArraySize(wf.squadIds) == 0 {
    return;
  }
  for id in wf.squadIds {
    let p = GameInstance.FindEntityByID(game, id) as ScriptedPuppet;
    CBOffVsSide(sys, game, p, true, true);
  }
  ArrayClear(wf.squadIds);
  // Handed to the orphan sweep, which takes them out once nobody sees them (CBSweepOrphans), as V's crew is when it
  // goes home. Deleted in this same pass, they went with their role change and their last order still queued on them.
  let des = GameInstance.GetDynamicEntitySystem();
  if IsDefined(des) {
    let side = des.GetTaggedIDs(n"CB_WarSide");
    for sid in side {
      CBOrphanOffLists(des, sid);
    }
  }
}

// The medics get one of the crew back up once in a war fight (S6): their first fall is a knock-down, not a death.
public func CBWarCuttersSaveOnce(game: GameInstance) -> Bool {
  let wf = CBWarFightBook.Get(game);
  if !IsDefined(wf) || !wf.on || wf.cuttersUsed || !CBSquadKindOn(game, CBSquadCutters()) {
    return false;
  }
  wf.cuttersUsed = true;
  return true;
}

// ---- A rescue (W6) ---------------------------------------------------------------------------------------------------

// V at the place where one of the crew is held, with the rescue on: their guards come as one of their hit squads, and
// beating it frees them. A rescue that came to nothing is tried again only after a rest.
public func CBWarRescueTick(sys: ref<CyberbaneSystem>, game: GameInstance) -> Void {
  let fb = CBWarFrontBook.Get(game);
  let wf = CBWarFightBook.Get(game);
  let player = GetPlayer(game);
  if !IsDefined(fb) || !IsDefined(wf) || !IsDefined(player) || fb.CaptiveCount() == 0 {
    return;
  }
  if wf.on && wf.rescue > 0 {
    let c = fb.FindCaptive(wf.rescue);
    let state = IsDefined(c) ? CBWarWaveState(sys, game, wf) : 3;
    if state == 0 {
      return;
    }
    CBWarFightOver(sys, game, wf);
    if state == 1 {
      CBWarFreeCaptive(sys, game, c, 3);
      CBWarFightSpoils(sys, game, false, 0);
      return;
    }
    wf.nextTry = sys.GetTickCount() + CBConfig.WarRescueRetryTicks();
    return;
  }
  if wf.on || player.IsInCombat() || sys.GetTickCount() < wf.nextTry {
    return;
  }
  let i = 0;
  while i < fb.CaptiveCount() {
    let c = fb.CaptiveAt(i);
    i += 1;
    if IsDefined(c) && c.rescue && CBWarSpotKnown(c.Place()) && CBWarDistTo(player, c.Place()) <= CBConfig.WarFightReach() {
      if CBWarFightHeld(sys, game, c.gang, false) {
        return;
      }
      wf.Reset();
      wf.gang = c.gang;
      wf.rescue = c.member;
      wf.wave = 1;
      wf.waves = 1;
      wf.size = CBConfig.WarRescueSize();
      wf.at = c.Place();
      wf.on = true;
      if !CBWarSendWave(sys, game, wf) {
        wf.Reset();
        wf.nextTry = sys.GetTickCount() + CBConfig.WarFightRetryTicks();
        return;
      }
      if StrLen(CBCrewCallBlocked(sys, game, true)) == 0 {
        CBCrewCall(sys, game, true);
      }
      CBWarSquadsJoin(sys, game, wf, CBWarOrderLieutenant(), c.gang, CBConfig.WarRescueSize());
      CBLog.Info(n"War", s"V came for member \(c.member), held by \(NameToString(c.gang)).");
      return;
    }
  }
}
