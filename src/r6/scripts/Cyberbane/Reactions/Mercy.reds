// Cyberbane - At their mercy
//
// Beaten by people Cyberbane sent after V, or giving up to them, V is not simply dead: the ones who won decide. Those who
// hate V most let the killing blow land. The rest put V down, hold their fire and name their price, and V answers them
// the way V answers a crew's sergeant (Reactions/Allies.reds, the parley): eddies, one of V's cars, or V staying out of
// the district for a few days. A gang V has spared before, or that is warm to V, only makes its point and goes.
// What they take they keep until V beats them, and what they call V sticks until then too.
//
// Taken from the parley, the same hold, talk and calling off. V down is Chippin' In's (Reactions/ChippinIn.reds): the
// same test for the blow that would kill V (CBKillingBlowOnV) and the same way of putting V down (CBPutVDown).

public func CBMercyKindBeaten() -> Int32 = 1
public func CBMercyKindGaveUp() -> Int32 = 2
public func CBMercyKindRan() -> Int32 = 3

public func CBMercyHate() -> Int32 = 0
public func CBMercyTerms() -> Int32 = 1
public func CBMercyGloat() -> Int32 = 2

public func CBTalkActMercyCar() -> Int32 = 83
public func CBTalkActMercyLeave() -> Int32 = 84

public func CBTalkActIsMercy(act: Int32) -> Bool {
  return act == CBTalkActMercyCar() || act == CBTalkActMercyLeave();
}

// Session state on V (a load builds a new V, so all of it starts clear).
@addField(PlayerPuppet)
public let cbMercyDown: Bool;       // down, every hit caught, until they get up (CBMercyTick)

@addField(PlayerPuppet)
public let cbMercyDownAt: Float;    // sim seconds

@addField(PlayerPuppet)
public let cbMercyGang: CName;

@addField(PlayerPuppet)
public let cbMercyBy: EntityID;     // who landed it, or who V gave up to: the one who speaks

@addField(PlayerPuppet)
public let cbMercyKind: Int32;

@addField(PlayerPuppet)
public let cbMercyMood: Int32;

@addField(PlayerPuppet)
public let cbGiveUpAt: Float;       // sim seconds, for the gap between tries

// The one who speaks for the people holding V.
@addField(ScriptedPuppet)
public let cbMercyLead: Bool;

// ---- Settings ---------------------------------------------------------------------------------------------------

public func CBMercyOn() -> Bool {
  let rt = CyberbaneRuntime.Get();
  return IsDefined(rt) && rt.IsEnabled() && (!rt.HasSettings() || rt.GetSettings().atTheirMercy);
}

public func CBShameNamesTone() -> ECBShameNames {
  let rt = CyberbaneRuntime.Get();
  if !IsDefined(rt) || !rt.IsEnabled() {
    return ECBShameNames.Off;
  }
  return rt.HasSettings() ? rt.GetSettings().shameNames : ECBShameNames.Clean;
}

public func CBShameNamesOn() -> Bool {
  return NotEquals(CBShameNamesTone(), ECBShameNames.Off);
}

// ---- V down, shared with Chippin' In ----------------------------------------------------------------------------

// A blow that would kill V now and that the game would let land: no Second Heart ready to bring V back the game's way,
// no Fenix Rebirth (which has its own), V on foot and V here. The one test both catches go by.
public func CBKillingBlowOnV(pv: ref<PlayerPuppet>, hitEvent: ref<gameHitEvent>) -> Bool {
  if !IsDefined(pv) || !IsDefined(hitEvent) || !IsDefined(hitEvent.attackComputed) {
    return false;
  }
  let game = pv.GetGame();
  let pools = GameInstance.GetStatPoolsSystem(game);
  if !IsDefined(pools) {
    return false;
  }
  let hp = pools.GetStatPoolValue(Cast<StatsObjectID>(pv.GetEntityID()), gamedataStatPoolType.Health, false);
  let incoming = hitEvent.attackComputed.GetTotalAttackValue(gamedataStatPoolType.Health);
  if hp > 1.0 && incoming < hp - 1.0 {
    return false;   // not a killing blow
  }
  if RPGManager.HasStatFlag(pv, gamedataStatType.HasSecondHeart)
     && !StatusEffectSystem.ObjectHasStatusEffect(pv, t"BaseStatusEffect.SecondHeartCooldown") {
    return false;
  }
  return !CBFenixInstalled() && !CBVDown(game) && !VehicleComponent.IsMountedToVehicle(game, pv) && CBPlayerIsVHere(pv);
}

// V down where they fell: a sliver of health and the game's own knockdown. Every hit after is caught by whoever put V
// down, until V is up again.
public func CBPutVDown(pv: ref<PlayerPuppet>) -> Void {
  if !IsDefined(pv) {
    return;
  }
  let pools = GameInstance.GetStatPoolsSystem(pv.GetGame());
  if IsDefined(pools) {
    pools.RequestSettingStatPoolValue(Cast<StatsObjectID>(pv.GetEntityID()), gamedataStatPoolType.Health,
                                      CBConfig.ChipInDownHealth(), null, true);
  }
  StatusEffectHelper.ApplyStatusEffect(pv, t"BaseStatusEffect.VehicleKnockdown");
}

// ---- Who won, and what they want --------------------------------------------------------------------------------

// What the gang makes of V. Those in a vendetta with V, or who hate V outright, want V dead. Those V has spared more than
// once, or who are warm to V, have made their point. Everybody else wants paying.
public func CBMercyMoodOf(sys: ref<CyberbaneSystem>, gang: CName) -> Int32 {
  let fs = IsDefined(sys) ? sys.FindFaction(gang) : null;
  if !IsDefined(fs) {
    return CBMercyTerms();
  }
  if fs.vendettaSince > 0.0 || fs.standing <= CBConfig.MercyHateStanding() {
    return CBMercyHate();
  }
  if fs.spared >= CBConfig.MercySparedForGrace() || fs.standing >= CBConfig.MercyWarmStanding() {
    return CBMercyGloat();
  }
  return CBMercyTerms();
}

// Somebody already has V's attention this way: V down for Chippin' In, a parley or mercy open, a Rival's facedown.
func CBMercyBusy(game: GameInstance, player: ref<PlayerPuppet>) -> Bool {
  if !IsDefined(player) || player.cbChipDown || player.cbMercyDown {
    return true;
  }
  let war = CBWarBook.Get(game);
  if IsDefined(war) && war.parleyOpen {
    return true;
  }
  let rb = CBRivalBook.Get(game);
  return IsDefined(rb) && rb.fdState != 0;
}

// One of the people Cyberbane sent after V, standing, of a gang: who can have V at their mercy.
func CBMercyVictor(sys: ref<CyberbaneSystem>, des: ref<DynamicEntitySystem>, p: wref<ScriptedPuppet>) -> Bool {
  return IsDefined(des) && CBNpcSafe(sys, p) && CBStillStanding(p) && CBSentAfterV(des, p)
      && NotEquals(CBClassifyFaction(p), n"");
}

// From the damage hook, for a hit on V (Spawn/FactionApex.reds). True when the hit is caught: the blow that would have
// killed V, landed by one of the people Cyberbane sent who do not want V dead, or anything at all while V is down.
public func CBMercyCatch(pv: ref<PlayerPuppet>, hitEvent: ref<gameHitEvent>) -> Bool {
  if !IsDefined(pv) {
    return false;
  }
  if pv.cbMercyDown {
    return true;
  }
  if !CBMercyOn() || !IsDefined(hitEvent) || !IsDefined(hitEvent.attackData) || !CBKillingBlowOnV(pv, hitEvent) {
    return false;
  }
  let game = pv.GetGame();
  let sys = CyberbaneSystem.Get(game);
  let by = hitEvent.attackData.GetInstigator() as ScriptedPuppet;
  if !CBMercyVictor(sys, GameInstance.GetDynamicEntitySystem(), by) || CBMercyBusy(game, pv) {
    return false;
  }
  let gang = CBClassifyFaction(by);
  let mood = CBMercyMoodOf(sys, gang);
  if mood == CBMercyHate() {
    CBLog.Info(n"Mercy", s"Beaten by \(NameToString(gang)), who want V dead: the blow lands.");
    return false;
  }
  pv.cbMercyDown = true;
  pv.cbMercyDownAt = CBSimNow(game);
  pv.cbMercyGang = gang;
  pv.cbMercyBy = by.GetEntityID();
  pv.cbMercyKind = CBMercyKindBeaten();
  pv.cbMercyMood = mood;
  CBPutVDown(pv);
  // Nothing of the world from inside the damage hook: they gather round V on the next frame.
  let ds = GameInstance.GetDelaySystem(game);
  if IsDefined(ds) {
    ds.DelayCallbackNextFrame(new CBMercyOpenCallback());
  }
  return true;
}

// The frame after V went down, or gave up: the people who won hold their fire round V.
public class CBMercyOpenCallback extends DelayCallback {
  public func Call() -> Void {
    let game = GetGameInstance();
    let player = GetPlayer(game);
    let sys = CyberbaneSystem.Get(game);
    if !IsDefined(player) || !IsDefined(sys) || Equals(player.cbMercyGang, n"") {
      return;
    }
    if !CBMercyOpen(sys, game, player) {
      // Nobody of theirs left near enough to hold: V gets up as from any fall (CBMercyTick), and the fight is as it was.
      CBLog.Info(n"Mercy", "Nobody was close enough to stand over V: V gets up and it goes on.");
      player.cbMercyGang = n"";
    }
  }
}

// Everybody of the winning gang round V holds, as a crew holds for its sergeant: the one who landed it, or the nearest,
// speaks for them.
func CBMercyOpen(sys: ref<CyberbaneSystem>, game: GameInstance, player: ref<PlayerPuppet>) -> Bool {
  let war = CBWarBook.Get(game);
  let des = GameInstance.GetDynamicEntitySystem();
  if !IsDefined(war) || !IsDefined(des) || war.parleyOpen {
    return false;
  }
  let gang = player.cbMercyGang;
  let ppos = player.GetWorldPosition();
  let crew: array<EntityID>;
  let lead: ref<ScriptedPuppet>;
  let nearest: ref<ScriptedPuppet>;
  let nearestDist = 0.0;
  let tags: array<CName> = [n"CB_Squad", n"CB_Apex", n"CB_Rival", n"CB_Escort", n"CB_Lair", n"CB_Bounty", n"CB_Scout"];
  for tag in tags {
    let ids = des.GetTaggedIDs(tag);
    for id in ids {
      let p = GameInstance.FindEntityByID(game, id) as ScriptedPuppet;
      // Nobody in a car seat is held or ordered (crash rule 4).
      if !ArrayContains(crew, id) && CBMercyVictor(sys, des, p) && Equals(CBClassifyFaction(p), gang)
         && !VehicleComponent.IsMountedToVehicle(game, id) && Vector4.Distance(p.GetWorldPosition(), ppos) <= CBConfig.MercyReach() {
        ArrayPush(crew, id);
        CBFacedownCalm(game, p);
        CBForgetDetection(p, player);
        let d = Vector4.Distance(p.GetWorldPosition(), ppos);
        if Equals(id, player.cbMercyBy) {
          lead = p;
        }
        if !IsDefined(nearest) || d < nearestDist {
          nearest = p;
          nearestDist = d;
        }
      }
    }
  }
  if !IsDefined(lead) {
    lead = nearest;
  }
  if !IsDefined(lead) {
    return false;
  }
  war.parleyCrew = crew;
  war.parleyOpen = true;
  war.parleyMercy = player.cbMercyKind;
  war.parleyBody = lead.GetEntityID();
  war.parleyGang = gang;
  war.parleyTick = sys.GetTickCount();
  war.parleyDoneTick = sys.GetTickCount();
  lead.cbFacedownOpen = true;
  lead.cbMercyLead = true;
  player.cbMercyBy = lead.GetEntityID();
  // The rest of theirs walking up hold too (Reactions/TalkTruce.reds).
  sys.GetTruce().Begin(sys, game, CBTruceParley(), gang, lead);
  let speaker = CBCapFirst(CBFactionLabel(gang));
  let line: String;
  if player.cbMercyMood == CBMercyGloat() {
    line = CBLineOf([CBT(n"Cyberbane-Mercy-GloatStayDown"), CBT(n"Cyberbane-Mercy-GloatKnowYourPlace"),
                     CBT(n"Cyberbane-Mercy-GloatNotWorthIt")]);
  } else {
    line = player.cbMercyKind == CBMercyKindGaveUp()
         ? CBT(n"Cyberbane-Mercy-TermsGaveUp")
         : CBPick2(CBT(n"Cyberbane-Mercy-TermsStayDown"), CBT(n"Cyberbane-Mercy-TermsNowWeTalk"));
  }
  CBIntelSay(game, 3, speaker, line, 4.0);
  CBLog.Info(n"Mercy", s"V is at the mercy of \(NameToString(gang)) (\(ArraySize(crew)) holding; mood \(player.cbMercyMood)).");
  // Given up, V is standing: whatever they want, they say now. With nothing wanted, they have made their point already.
  if player.cbMercyKind == CBMercyKindGaveUp() {
    if player.cbMercyMood == CBMercyGloat() {
      CBMercyClose(sys, game, war, player, n"Gloat");
    } else {
      CBMercyTermsStart(sys, game, war, player);
    }
  }
  return true;
}

// Their terms are put to V: V has a while to go and answer the one who speaks for them (CBMercyParleyTick). With street
// talk switched off there is nobody to answer, and they help themselves.
func CBMercyTermsStart(sys: ref<CyberbaneSystem>, game: GameInstance, war: ref<CBWarBook>, player: ref<PlayerPuppet>) -> Void {
  if !CBStreetTalkOn() {
    CBMercyRob(sys, game, war, player);
    return;
  }
  war.parleyTick = sys.GetTickCount();
  CBSystemNote(game, CBTf(n"Cyberbane-Mercy-TalkHint", [CBCapFirst(CBFactionLabel(war.parleyGang))]), 5.0);
}

// ---- Every tick, beside Chippin' In ------------------------------------------------------------------------------

public func CBMercyTick(sys: ref<CyberbaneSystem>, game: GameInstance) -> Void {
  let player = GetPlayer(game);
  if !IsDefined(sys) || !IsDefined(player) {
    return;
  }
  let book = CBMercyBook.Get(game);
  if player.cbMercyDown {
    let since = CBSimNow(game) - player.cbMercyDownAt;
    if since >= 0.0 && since < CBConfig.MercyDownSeconds() {
      return;
    }
    // Up again: a little more than nothing, and whatever they decided.
    player.cbMercyDown = false;
    let pools = GameInstance.GetStatPoolsSystem(game);
    if IsDefined(pools) {
      pools.RequestSettingStatPoolValue(Cast<StatsObjectID>(player.GetEntityID()), gamedataStatPoolType.Health,
                                        CBConfig.ChipInAloneHealth(), null, true);
    }
    let war = CBWarBook.Get(game);
    if IsDefined(war) && war.parleyOpen && war.parleyMercy > 0 {
      if player.cbMercyMood == CBMercyGloat() {
        CBMercyClose(sys, game, war, player, n"Gloat");
      } else {
        CBMercyTermsStart(sys, game, war, player);
      }
    }
    return;
  }
  if !IsDefined(book) || sys.GetTickCount() % 25 != 0 {
    return;
  }
  // Switched off: whatever they were holding comes back, so nothing of V's stays lost to a setting, and no promise is
  // held against V.
  if !CBMercyOn() {
    if book.HoldsCars() {
      book.GiveBackAll(game);
    }
    return;
  }
  CBMercyBarTick(sys, game, book);
}

// ---- The talk with the one standing over V (from the parley, Reactions/Allies.reds) ------------------------------

// Every other tick while mercy is open: V hitting any of them ends it, and V saying nothing for too long is an answer.
func CBMercyParleyTick(sys: ref<CyberbaneSystem>, game: GameInstance, war: ref<CBWarBook>, player: ref<PlayerPuppet>) -> Void {
  let tick = sys.GetTickCount();
  let s = GameInstance.FindEntityByID(game, war.parleyBody) as ScriptedPuppet;
  // Hurt by V since it began (cbLastDirectHitAt, Signals/CombatSignals.reds): every one of them was in the fight before,
  // so "ever hurt by V" says nothing here.
  let since = player.cbMercyDownAt;
  let crewHit = false;
  for id in war.parleyCrew {
    let p = GameInstance.FindEntityByID(game, id) as ScriptedPuppet;
    if IsDefined(p) && p.cbLastDirectHitAt > since {
      crewHit = true;
    }
  }
  if player.cbMercyDown || (CBNpcSafe(sys, s) && CBTalkEngaged(sys, s)) {
    war.parleyTick = tick;
  }
  if !CBNpcSafe(sys, s) || !CBStillStanding(s) || s.cbLastDirectHitAt > since || crewHit || sys.GetTruce().Broken() {
    CBLog.Info(n"Mercy", "V fought back while they stood over V: the fight is on again.");
    CBParleyFight(sys, game, war);
    return;
  }
  if tick - war.parleyTick > CBConfig.MercyAnswerTicks() {
    CBMercyRob(sys, game, war, player);
  }
}

// What they want, as a price: a parley's call-off and then some.
public func CBMercyPrice(sys: ref<CyberbaneSystem>, game: GameInstance, gang: CName) -> Int32 {
  let base = Cast<Float>(CBParleyPrice(sys, game, gang)) * CBConfig.MercyPriceMult();
  return Max(RoundF(base / 50.0) * 50, 100);
}

public func CBMercyLines(sys: ref<CyberbaneSystem>, game: GameInstance, t: ref<CBTalkTarget>) -> array<ref<CBTalkLine>> {
  let out: array<ref<CBTalkLine>>;
  let war = CBWarBook.Get(game);
  let gang = IsDefined(war) ? war.parleyGang : n"";
  let price = CBMercyPrice(sys, game, gang);
  let pay = CBTalkMakeLine(CBTf(n"Cyberbane-Mercy-PayLine", [s"\(price)"]), CBTalkActParleyPay(), t"ChoiceCaptionParts.PayIcon");
  pay.inactive = CBTalkMoney(game) < price;
  ArrayPush(out, pay);
  let car: PlayerVehicle;
  if CBMercyCarToTake(game, car) {
    ArrayPush(out, CBTalkMakeLine(CBTf(n"Cyberbane-Mercy-CarLine", [CBMercyCarName(car)]), CBTalkActMercyCar(), TDBID.None()));
  }
  let district = sys.GetCurrentDistrict();
  if NotEquals(district, n"") {
    ArrayPush(out, CBTalkMakeLine(CBTf(n"Cyberbane-Mercy-LeaveLine", [CBDistrictLabel(district), s"\(RoundF(CBConfig.MercyBarHours() / 24.0))"]),
                                  CBTalkActMercyLeave(), TDBID.None()));
  }
  ArrayPush(out, CBTalkMakeLine(CBT(n"Cyberbane-Mercy-RefuseLine"), CBTalkActParleyDraw(), TDBID.None()));
  return out;
}

public func CBMercyAnswer(sys: ref<CyberbaneSystem>, game: GameInstance, player: ref<PlayerPuppet>, t: ref<CBTalkTarget>,
                          choice: Int32) -> ref<CBTalkAnswer> {
  let war = CBWarBook.Get(game);
  if !IsDefined(war) || !war.parleyOpen || war.parleyMercy <= 0 {
    return CBTalkSay("...", n"");
  }
  let gang = war.parleyGang;
  if IsDefined(t.npc) {
    CBTalkMarkSent(game, t.npc);
  }
  if choice == CBTalkActParleyPay() {
    if CBTalkTakeMoney(game, player, CBMercyPrice(sys, game, gang)) {
      CBMercyClose(sys, game, war, player, n"Paid");
      return CBTalkSay(CBPick2(CBT(n"Cyberbane-Mercy-PaidSmart"), CBT(n"Cyberbane-Mercy-PaidPleasure")), n"");
    }
    CBParleyFight(sys, game, war);
    return CBTalkSay(CBT(n"Cyberbane-Mercy-CantPay"), n"");
  }
  if choice == CBTalkActMercyCar() {
    let car: PlayerVehicle;
    let key: CName;
    let book = CBMercyBook.Get(game);
    if IsDefined(book) && CBMercyCarToTake(game, car) && CBMercyTakeCar(game, car, key) {
      book.HoldCar(gang, car.recordID, key);
      CBLog.Info(n"Mercy", s"\(NameToString(gang)) took one of V's cars (\(NameToString(key))).");
      CBMercyClose(sys, game, war, player, n"Car");
      return CBTalkSay(CBTf(n"Cyberbane-Mercy-CarTaken", [CBMercyCarName(car)]), n"");
    }
    // The garage would not give it up: eddies, then, or nothing.
    if CBTalkTakeMoney(game, player, CBMercyPrice(sys, game, gang)) {
      CBMercyClose(sys, game, war, player, n"Paid");
      return CBTalkSay(CBT(n"Cyberbane-Mercy-CarNoGoodCash"), n"");
    }
    CBParleyFight(sys, game, war);
    return CBTalkSay(CBT(n"Cyberbane-Mercy-CantPay"), n"");
  }
  if choice == CBTalkActMercyLeave() {
    let district = sys.GetCurrentDistrict();
    let book = CBMercyBook.Get(game);
    if IsDefined(book) && NotEquals(district, n"") {
      book.Bar(gang, district, CBGameSeconds(game) + CBConfig.MercyBarHours() * 3600.0);
      CBMercyClose(sys, game, war, player, n"Left");
      return CBTalkSay(CBTf(n"Cyberbane-Mercy-LeaveDone", [CBDistrictLabel(district)]), n"");
    }
  }
  CBParleyFight(sys, game, war);
  return CBTalkSay(CBPick2(CBT(n"Cyberbane-Mercy-WrongAnswer"), CBT(n"Cyberbane-Mercy-YourFuneral")), n"");
}

// V said nothing: they go through V's pockets and leave.
func CBMercyRob(sys: ref<CyberbaneSystem>, game: GameInstance, war: ref<CBWarBook>, player: ref<PlayerPuppet>) -> Void {
  let gang = war.parleyGang;
  let take = Min(CBMercyPrice(sys, game, gang), RoundF(Cast<Float>(CBTalkMoney(game)) * CBConfig.MercyRobShare()));
  if take > 0 && CBTalkTakeMoney(game, player, take) {
    CBPhoneFromGang(game, gang, CBTf(n"Cyberbane-Mercy-RobbedText", [s"\(take)"]));
  }
  CBMercyClose(sys, game, war, player, n"Robbed");
}

// It is over: they call it off and leave V alone for a while, and V carries the loss.
func CBMercyClose(sys: ref<CyberbaneSystem>, game: GameInstance, war: ref<CBWarBook>, player: ref<PlayerPuppet>, how: CName) -> Void {
  let gang = war.parleyGang;
  let kind = war.parleyMercy;
  let s = GameInstance.FindEntityByID(game, war.parleyBody) as ScriptedPuppet;
  if IsDefined(s) {
    s.cbFacedownOpen = false;
    s.cbMercyLead = false;
  }
  war.parleyOpen = false;
  war.parleyMercy = 0;
  ArrayClear(war.parleyCrew);
  CBWarFightSettle(game, gang, CBWarOutcomeLost());   // a war fight V lost, at their mercy
  CBCallOffGang(sys, game, gang);
  sys.AddToll(gang, CBGameSeconds(game) + CBConfig.MercyTollHours() * 3600.0);
  sys.GetTruce().End(sys, game, CBTruceParley());
  if IsDefined(player) {
    player.cbMercyGang = n"";
  }
  CBMercyLost(sys, game, gang, kind);
  CBLog.Info(n"Mercy", s"\(NameToString(gang)) are done with V (\(NameToString(how))).");
}

// V lost to them: they fear V less, it is on record for anybody listening, and they have a name for V.
public func CBMercyLost(sys: ref<CyberbaneSystem>, game: GameInstance, gang: CName, kind: Int32) -> Void {
  if Equals(gang, n"") {
    return;
  }
  let fs = sys.FindFaction(gang);
  if IsDefined(fs) && !CBReputationFrozen() {
    fs.renown = ClampF(fs.renown - CBConfig.MercyRenownLoss(), 0.0, 100.0);
  }
  CBFileLog(sys, kind == CBMercyKindGaveUp() ? n"GaveUp" : n"Beaten", CBGameSeconds(game), CBEventDistrict(sys, game), gang, 0.0);
  // Another mod can take it from here (a debt, a cell): Cyberbane/VBeaten, the gang, and 1 beaten or 2 gave up.
  CBEmit(n"Cyberbane/VBeaten", gang, Cast<Float>(kind));
  CBMercyNameV(game, gang, kind);
}

// ---- Giving up ---------------------------------------------------------------------------------------------------

// From the key callback (Core/CyberbaneSystem.reds): V gives up to whoever of Cyberbane's is fighting V.
public func CBGiveUpKeyInput(game: GameInstance, evt: ref<KeyInputEvent>) -> Void {
  if !IsDefined(evt) || NotEquals(evt.GetAction(), EInputAction.IACT_Release) {
    return;
  }
  let rt = CyberbaneRuntime.Get();
  if !IsDefined(rt) || !rt.HasSettings() || !CBMercyOn() {
    return;
  }
  let key = rt.GetSettings().giveUpKey;
  if Equals(key, EInputKey.IK_None) || NotEquals(evt.GetKey(), key) {
    return;
  }
  let bbs = GameInstance.GetBlackboardSystem(game);
  let ui = IsDefined(bbs) ? bbs.Get(GetAllBlackboardDefs().UI_System) : null;
  if !IsDefined(ui) || ui.GetBool(GetAllBlackboardDefs().UI_System.IsInMenu) {
    return;
  }
  let player = GetPlayer(game);
  let sys = CyberbaneSystem.Get(game);
  if !IsDefined(player) || !IsDefined(sys) || CBMercyBusy(game, player) || CBVDown(game) || !CBPlayerIsVHere(player) {
    return;
  }
  let now = CBSimNow(game);
  if player.cbGiveUpAt > 0.0 && now >= player.cbGiveUpAt && now - player.cbGiveUpAt < CBConfig.MercyGiveUpGap() {
    return;
  }
  player.cbGiveUpAt = now;
  let to = CBGiveUpTo(sys, game, player);
  if !IsDefined(to) {
    CBSystemNote(game, CBT(n"Cyberbane-Mercy-NobodyToGiveUpTo"), 3.0);
    return;
  }
  let gang = CBClassifyFaction(to);
  let mood = CBMercyMoodOf(sys, gang);
  if mood == CBMercyHate() {
    CBIntelSay(game, 3, CBCapFirst(CBFactionLabel(gang)), CBPick2(CBT(n"Cyberbane-Mercy-TooLateToBeg"), CBT(n"Cyberbane-Mercy-NoSurrender")), 3.5);
    return;
  }
  player.cbMercyGang = gang;
  player.cbMercyBy = to.GetEntityID();
  player.cbMercyDownAt = now;   // what counts as hitting them after (CBMercyParleyTick)
  player.cbMercyKind = CBMercyKindGaveUp();
  player.cbMercyMood = mood;
  let ds = GameInstance.GetDelaySystem(game);
  if IsDefined(ds) {
    ds.DelayCallbackNextFrame(new CBMercyOpenCallback());
  }
}

// Who V gives up to: whoever hurt V last, if they are one of Cyberbane's and still close, or the nearest of them in a
// fight with V.
func CBGiveUpTo(sys: ref<CyberbaneSystem>, game: GameInstance, player: ref<PlayerPuppet>) -> ref<ScriptedPuppet> {
  let des = GameInstance.GetDynamicEntitySystem();
  let ppos = player.GetWorldPosition();
  let last = player.cbLastAttacker;
  if CBMercyVictor(sys, des, last) && Vector4.Distance(last.GetWorldPosition(), ppos) <= CBConfig.MercyReach() {
    return last;
  }
  if !IsDefined(des) {
    return null;
  }
  let best: ref<ScriptedPuppet>;
  let bestDist = 0.0;
  let tags: array<CName> = [n"CB_Squad", n"CB_Apex", n"CB_Rival", n"CB_Escort", n"CB_Lair", n"CB_Bounty"];
  for tag in tags {
    let ids = des.GetTaggedIDs(tag);
    for id in ids {
      let p = GameInstance.FindEntityByID(game, id) as ScriptedPuppet;
      if CBMercyVictor(sys, des, p) && CBNpcInCombat(p) {
        let d = Vector4.Distance(p.GetWorldPosition(), ppos);
        if d <= CBConfig.MercyReach() && (!IsDefined(best) || d < bestDist) {
          best = p;
          bestDist = d;
        }
      }
    }
  }
  return best;
}

// ---- V's cars ----------------------------------------------------------------------------------------------------

// One of V's cars they could take: never V's last, nor the car or bike V has out. The garage's last first.
func CBMercyCarToTake(game: GameInstance, out car: PlayerVehicle) -> Bool {
  let vs = GameInstance.GetVehicleSystem(game);
  if !IsDefined(vs) {
    return false;
  }
  let list: array<PlayerVehicle>;
  vs.GetPlayerUnlockedVehicles(list);
  let n = ArraySize(list);
  if n < 2 {
    return false;
  }
  let activeCar = vs.GetActivePlayerVehicle(gamedataVehicleType.Car);
  let activeBike = vs.GetActivePlayerVehicle(gamedataVehicleType.Bike);
  let i = n - 1;
  while i >= 0 {
    let v = list[i];
    if v.isUnlocked && TDBID.IsValid(v.recordID) && v.recordID != activeCar.recordID && v.recordID != activeBike.recordID {
      car = v;
      return true;
    }
    i -= 1;
  }
  return false;
}

public func CBMercyCarName(car: PlayerVehicle) -> String {
  let rec = TweakDBInterface.GetVehicleRecord(car.recordID);
  let name = IsDefined(rec) ? GetLocalizedText(LocKeyToString(rec.DisplayName())) : "";
  return StrLen(name) > 0 ? name : CBT(n"Cyberbane-Mercy-YourCar");
}

// Out of V's garage the game's way (VehicleSystem.EnablePlayerVehicle), by its record's name. Checked after: a name the
// garage does not know does nothing, and then nothing was taken. Never despawned: one standing in the street stays
// there, no longer V's to call.
func CBMercyTakeCar(game: GameInstance, car: PlayerVehicle, out key: CName) -> Bool {
  let vs = GameInstance.GetVehicleSystem(game);
  if !IsDefined(vs) {
    return false;
  }
  let tries: array<String>;
  if IsNameValid(car.name) {
    ArrayPush(tries, NameToString(car.name));
  }
  ArrayPush(tries, TDBID.ToStringDEBUG(car.recordID));
  for t in tries {
    if StrLen(t) > 0 && !StrBeginsWith(t, "<") {
      vs.EnablePlayerVehicle(t, false, false);
      if !vs.IsVehiclePlayerUnlocked(car.recordID) {
        key = StringToName(t);
        return true;
      }
    }
  }
  return false;
}

public func CBMercyGiveCarBack(game: GameInstance, key: CName) -> Bool {
  let vs = GameInstance.GetVehicleSystem(game);
  return IsDefined(vs) && IsNameValid(key) && vs.EnablePlayerVehicle(NameToString(key), true, false);
}

// ---- Staying out of a district ------------------------------------------------------------------------------------

// V back in a district V promised to stay out of: warned once, and still there a minute later the promise is broken,
// passage with them goes, and they take it as an insult.
func CBMercyBarTick(sys: ref<CyberbaneSystem>, game: GameInstance, book: ref<CBMercyBook>) -> Void {
  let district = sys.GetCurrentDistrict();
  if Equals(district, n"") {
    return;
  }
  // Out of it in time, the warning is spent: back another day, V is warned again first.
  book.ForgiveWarningsOutside(district);
  // Where the story takes V is not V breaking a promise.
  if sys.GetStoryHold() != CBStoryNone() {
    return;
  }
  let i = book.BarFor(district, CBGameSeconds(game));
  if i < 0 {
    return;
  }
  let gang = book.BarGang(i);
  let now = CBSimNow(game);
  let warned = book.BarWarnedAt(i);
  if warned <= 0.0 || now < warned {
    book.SetBarWarnedAt(i, now);
    CBPhoneFromGang(game, gang, CBTf(n"Cyberbane-Mercy-BarWarning", [CBDistrictLabel(district)]));
    return;
  }
  if now - warned < CBConfig.MercyBarGraceSeconds() {
    return;
  }
  book.EndBar(i);
  sys.DropToll(gang);
  let fs = sys.FindFaction(gang);
  if IsDefined(fs) && !CBReputationFrozen() {
    fs.standing = ClampF(fs.standing - CBConfig.MercyBarBrokenStanding(), -100.0, 100.0);
  }
  CBFileLog(sys, n"BarBroken", CBGameSeconds(game), district, gang, 0.0);
  CBPhoneFromGang(game, gang, CBTf(n"Cyberbane-Mercy-BarBroken", [CBDistrictLabel(district)]));
  CBLog.Info(n"Mercy", s"V broke their word to \(NameToString(gang)) about \(NameToString(district)).");
}

// ---- What they call V ---------------------------------------------------------------------------------------------

func CBMercyNameV(game: GameInstance, gang: CName, kind: Int32) -> Void {
  let book = CBMercyBook.Get(game);
  if !IsDefined(book) || !CBShameNamesOn() || !book.GiveName(gang, kind) {
    return;
  }
  CBPhoneFromGang(game, gang, CBTf(n"Cyberbane-Mercy-NameEarned", [CBCapFirst(CBFactionLabel(gang)), CBShameNameFor(game, gang)]));
}

// The name a gang has for V, or "" when they have none (or names are off).
public func CBShameNameFor(game: GameInstance, gang: CName) -> String {
  let book = CBMercyBook.Get(game);
  let tone = CBShameNamesTone();
  if !IsDefined(book) || Equals(tone, ECBShameNames.Off) {
    return "";
  }
  let i = book.NameIndex(gang);
  if i < 0 {
    return "";
  }
  let kind = book.NameKind(i);
  let pick = book.NameSeed(i) % 3;
  let crude = Equals(tone, ECBShameNames.Crude);
  let label = CBCapFirst(CBFactionLabel(gang));
  if kind == CBMercyKindGaveUp() {
    if crude {
      return pick == 0 ? CBTf(n"Cyberbane-Mercy-NameGaveUpCrude0", [label]) : (pick == 1 ? CBTf(n"Cyberbane-Mercy-NameGaveUpCrude1", [label]) : CBTf(n"Cyberbane-Mercy-NameGaveUpCrude2", [label]));
    }
    return pick == 0 ? CBTf(n"Cyberbane-Mercy-NameGaveUp0", [label]) : (pick == 1 ? CBTf(n"Cyberbane-Mercy-NameGaveUp1", [label]) : CBTf(n"Cyberbane-Mercy-NameGaveUp2", [label]));
  }
  if kind == CBMercyKindRan() {
    if crude {
      return pick == 0 ? CBTf(n"Cyberbane-Mercy-NameRanCrude0", [label]) : (pick == 1 ? CBTf(n"Cyberbane-Mercy-NameRanCrude1", [label]) : CBTf(n"Cyberbane-Mercy-NameRanCrude2", [label]));
    }
    return pick == 0 ? CBTf(n"Cyberbane-Mercy-NameRan0", [label]) : (pick == 1 ? CBTf(n"Cyberbane-Mercy-NameRan1", [label]) : CBTf(n"Cyberbane-Mercy-NameRan2", [label]));
  }
  if crude {
    return pick == 0 ? CBTf(n"Cyberbane-Mercy-NameBeatenCrude0", [label]) : (pick == 1 ? CBTf(n"Cyberbane-Mercy-NameBeatenCrude1", [label]) : CBTf(n"Cyberbane-Mercy-NameBeatenCrude2", [label]));
  }
  return pick == 0 ? CBTf(n"Cyberbane-Mercy-NameBeaten0", [label]) : (pick == 1 ? CBTf(n"Cyberbane-Mercy-NameBeaten1", [label]) : CBTf(n"Cyberbane-Mercy-NameBeaten2", [label]));
}

// A gang that has a name for V is not scared of V: their people break and back down less easily (Reactions/Morale.reds).
public func CBShameNerve(game: GameInstance, gang: CName) -> Float {
  if !CBShameNamesOn() || Equals(gang, n"") {
    return 1.0;
  }
  let book = CBMercyBook.Get(game);
  return IsDefined(book) && book.NameIndex(gang) >= 0 ? CBConfig.MercyNameNerve() : 1.0;
}

// V shook one of theirs off. Often enough, from the same gang, and that is what they call V.
public func CBMercyRan(sys: ref<CyberbaneSystem>, game: GameInstance, gang: CName) -> Void {
  let book = CBMercyBook.Get(game);
  if !IsDefined(book) || Equals(gang, n"") {
    return;
  }
  if book.Ran(gang) >= CBConfig.MercyRunsForName() {
    CBMercyNameV(game, gang, CBMercyKindRan());
  }
}

// V beat them: a crew of theirs wiped out, or a Rival of theirs put down by V. What they took comes back, the name goes,
// and so does any promise to stay out of their streets.
public func CBMercyBeatThem(sys: ref<CyberbaneSystem>, game: GameInstance, gang: CName) -> Void {
  let book = CBMercyBook.Get(game);
  if !IsDefined(book) || Equals(gang, n"") {
    return;
  }
  let label = CBCapFirst(CBFactionLabel(gang));
  let name = CBShameNameFor(game, gang);
  if book.DropName(gang) && StrLen(name) > 0 {
    CBSystemNote(game, CBTf(n"Cyberbane-Mercy-NameGone", [label, name]), 6.0);
  }
  let back = book.ReturnCars(game, gang);
  if back > 0 {
    CBSystemNote(game, CBTf(n"Cyberbane-Mercy-CarsBack", [label]), 6.0);
  }
  book.EndBarsOf(gang);
  book.ForgetRuns(gang);
}

// ---- The book: what each gang holds over V -------------------------------------------------------------------------

public class CBMercyBook extends ScriptableSystem {
  // The name each gang has for V (kind: 1 beaten, 2 gave up, 3 ran), with a seed for which one.
  private persistent let m_nameGang: array<CName>;
  private persistent let m_nameKind: array<Int32>;
  private persistent let m_nameSeed: array<Int32>;
  // How often V shook off each gang's people since V last beat them.
  private persistent let m_runGang: array<CName>;
  private persistent let m_runCount: array<Int32>;
  // V's cars they hold: the gang, the record, and the name the garage took it back by.
  private persistent let m_carGang: array<CName>;
  private persistent let m_carRecord: array<TweakDBID>;
  private persistent let m_carKey: array<CName>;
  // Districts V promised to stay out of, until when (game seconds).
  private persistent let m_barGang: array<CName>;
  private persistent let m_barDistrict: array<CName>;
  private persistent let m_barUntil: array<Float>;
  // Session: when V was warned about each bar (sim seconds), padded to the bars.
  private let m_barWarned: array<Float>;

  public static func Get(game: GameInstance) -> ref<CBMercyBook> {
    let container = GameInstance.GetScriptableSystemsContainer(game);
    return IsDefined(container) ? container.Get(n"CBMercyBook") as CBMercyBook : null;
  }

  // Names --------------------------------------------------------------------------------------------------------------

  public func NameIndex(gang: CName) -> Int32 {
    let i = ArrayFindFirst(this.m_nameGang, gang);
    return i >= 0 && i < ArraySize(this.m_nameKind) && i < ArraySize(this.m_nameSeed) ? i : -1;
  }

  public func NameKind(i: Int32) -> Int32 {
    return i >= 0 && i < ArraySize(this.m_nameKind) ? this.m_nameKind[i] : 0;
  }

  public func NameSeed(i: Int32) -> Int32 {
    return i >= 0 && i < ArraySize(this.m_nameSeed) ? Max(this.m_nameSeed[i], 0) : 0;
  }

  // True when V has a new name with them: a first one, or a worse one (giving up is worse than losing, losing worse
  // than running).
  public func GiveName(gang: CName, kind: Int32) -> Bool {
    let i = this.NameIndex(gang);
    if i < 0 {
      ArrayPush(this.m_nameGang, gang);
      ArrayPush(this.m_nameKind, kind);
      ArrayPush(this.m_nameSeed, RandRange(0, 3000));
      return true;
    }
    if CBShameWeight(kind) > CBShameWeight(this.m_nameKind[i]) {
      this.m_nameKind[i] = kind;
      return true;
    }
    return false;
  }

  public func DropName(gang: CName) -> Bool {
    let i = this.NameIndex(gang);
    if i < 0 {
      return false;
    }
    ArrayErase(this.m_nameGang, i);
    ArrayErase(this.m_nameKind, i);
    ArrayErase(this.m_nameSeed, i);
    return true;
  }

  // Running ------------------------------------------------------------------------------------------------------------

  public func Ran(gang: CName) -> Int32 {
    let i = ArrayFindFirst(this.m_runGang, gang);
    if i >= 0 && i < ArraySize(this.m_runCount) {
      this.m_runCount[i] += 1;
      return this.m_runCount[i];
    }
    ArrayPush(this.m_runGang, gang);
    ArrayPush(this.m_runCount, 1);
    return 1;
  }

  public func ForgetRuns(gang: CName) -> Void {
    let i = ArrayFindFirst(this.m_runGang, gang);
    if i >= 0 && i < ArraySize(this.m_runCount) {
      ArrayErase(this.m_runGang, i);
      ArrayErase(this.m_runCount, i);
    }
  }

  // Cars ---------------------------------------------------------------------------------------------------------------

  public func HoldCar(gang: CName, rec: TweakDBID, key: CName) -> Void {
    ArrayPush(this.m_carGang, gang);
    ArrayPush(this.m_carRecord, rec);
    ArrayPush(this.m_carKey, key);
  }

  public func HoldsCars() -> Bool {
    return ArraySize(this.m_carGang) > 0;
  }

  // Every car of V's this gang holds, back in the garage. How many came back.
  public func ReturnCars(game: GameInstance, gang: CName) -> Int32 {
    let back = 0;
    let i = Min(ArraySize(this.m_carGang), Min(ArraySize(this.m_carRecord), ArraySize(this.m_carKey))) - 1;
    while i >= 0 {
      if Equals(this.m_carGang[i], gang) {
        if CBMercyGiveCarBack(game, this.m_carKey[i]) {
          back += 1;
        }
        ArrayErase(this.m_carGang, i);
        ArrayErase(this.m_carRecord, i);
        ArrayErase(this.m_carKey, i);
      }
      i -= 1;
    }
    return back;
  }

  // Everything back, whoever holds it: the feature switched off, or Start over.
  public func GiveBackAll(game: GameInstance) -> Void {
    let i = Min(ArraySize(this.m_carGang), ArraySize(this.m_carKey)) - 1;
    while i >= 0 {
      CBMercyGiveCarBack(game, this.m_carKey[i]);
      i -= 1;
    }
    ArrayClear(this.m_carGang);
    ArrayClear(this.m_carRecord);
    ArrayClear(this.m_carKey);
    CBLog.Info(n"Mercy", "Every car a gang held of V's is back in the garage.");
  }

  // Bars ---------------------------------------------------------------------------------------------------------------

  public func Bar(gang: CName, district: CName, until: Float) -> Void {
    ArrayPush(this.m_barGang, gang);
    ArrayPush(this.m_barDistrict, district);
    ArrayPush(this.m_barUntil, until);
  }

  // The bar on this district still running, or -1. Run out ones go as they are passed.
  public func BarFor(district: CName, now: Float) -> Int32 {
    let i = Min(ArraySize(this.m_barGang), Min(ArraySize(this.m_barDistrict), ArraySize(this.m_barUntil))) - 1;
    while i >= 0 {
      if now >= this.m_barUntil[i] {
        this.EndBar(i);
      } else {
        if Equals(this.m_barDistrict[i], district) {
          return i;
        }
      }
      i -= 1;
    }
    return -1;
  }

  public func BarGang(i: Int32) -> CName {
    return i >= 0 && i < ArraySize(this.m_barGang) ? this.m_barGang[i] : n"";
  }

  public func BarWarnedAt(i: Int32) -> Float {
    return i >= 0 && i < ArraySize(this.m_barWarned) ? this.m_barWarned[i] : 0.0;
  }

  public func SetBarWarnedAt(i: Int32, at: Float) -> Void {
    if i < 0 || i >= ArraySize(this.m_barGang) {
      return;
    }
    while ArraySize(this.m_barWarned) < ArraySize(this.m_barGang) {
      ArrayPush(this.m_barWarned, 0.0);
    }
    this.m_barWarned[i] = at;
  }

  public func ForgiveWarningsOutside(district: CName) -> Void {
    let n = Min(ArraySize(this.m_barWarned), ArraySize(this.m_barDistrict));
    let i = 0;
    while i < n {
      if NotEquals(this.m_barDistrict[i], district) {
        this.m_barWarned[i] = 0.0;
      }
      i += 1;
    }
  }

  public func EndBar(i: Int32) -> Void {
    if i < 0 || i >= Min(ArraySize(this.m_barGang), Min(ArraySize(this.m_barDistrict), ArraySize(this.m_barUntil))) {
      return;
    }
    ArrayErase(this.m_barGang, i);
    ArrayErase(this.m_barDistrict, i);
    ArrayErase(this.m_barUntil, i);
    if i < ArraySize(this.m_barWarned) {
      ArrayErase(this.m_barWarned, i);
    }
  }

  public func EndBarsOf(gang: CName) -> Void {
    let i = ArraySize(this.m_barGang) - 1;
    while i >= 0 {
      if Equals(this.m_barGang[i], gang) {
        this.EndBar(i);
      }
      i -= 1;
    }
  }

  // Start over: V's cars back first, then nothing held.
  public func Clear(game: GameInstance) -> Void {
    this.GiveBackAll(game);
    ArrayClear(this.m_nameGang);
    ArrayClear(this.m_nameKind);
    ArrayClear(this.m_nameSeed);
    ArrayClear(this.m_runGang);
    ArrayClear(this.m_runCount);
    ArrayClear(this.m_barGang);
    ArrayClear(this.m_barDistrict);
    ArrayClear(this.m_barUntil);
    ArrayClear(this.m_barWarned);
  }
}

// Which name outranks which: giving up is the worst of it, running the least.
public func CBShameWeight(kind: Int32) -> Int32 {
  if kind == CBMercyKindGaveUp() {
    return 3;
  }
  if kind == CBMercyKindBeaten() {
    return 2;
  }
  return kind == CBMercyKindRan() ? 1 : 0;
}
