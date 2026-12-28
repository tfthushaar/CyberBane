// Cyberbane - The Approach: how a Rival comes for V
//
// A Rival whose patience runs out is picked by the Rival lane as before (Spawn/Queue.reds, CBLanePick). From there they
// come in stages instead of on one clock:
//   Word      someone is asking around about V (the broker's text, CBTrackingNotice). The lane's own count down runs,
//             with every hold, rest and settle it already honours.
//   Trail     they have a plan, and say it in their own words (CBRivalWarning). The count down runs again.
//   Close     they wait for their moment: V stepping out of a shop or a car, a job done, V on their gang's streets,
//             night in their own district. With no moment for three game hours, the next time V is out in the open.
//   Meeting   they know where V is: placed out of sight, nearer than a search would start, found where they are put
//             (as a crew whose car pulls up is), and from there the hunt as it always ran.
//   After     whatever the meeting came to, one note once V is out of the fight: what it changed for them.
// The approach belongs to the lane: the lane holds the Rival, and the approach ends whenever the lane lets them go.
// Only the day's meetings are saved (one a Rival a day). A load ends an approach, as it always ended the lane's turn.
// V's answers: slip them by car out of the district (once an approach, by the crews' own rules, Spawn/Slip.reds), or
// lie low, which brings more of their people (CBApproachExtraPeople).

public func CBApproachNone() -> Int32 = 0
public func CBApproachWord() -> Int32 = 1
public func CBApproachTrail() -> Int32 = 2
public func CBApproachClose() -> Int32 = 3

// How they mean to come (told at Trail, CBApproachPlanLine).
public func CBPlanWait() -> Int32 = 0
public func CBPlanCallOut() -> Int32 = 1
public func CBPlanBait() -> Int32 = 2
public func CBPlanPeopleFirst() -> Int32 = 3

// What made the moment, for the log.
public func CBBeatSafe() -> Int32 = 1
public func CBBeatCar() -> Int32 = 2
public func CBBeatJob() -> Int32 = 3
public func CBBeatTurf() -> Int32 = 4
public func CBBeatNight() -> Int32 = 5
public func CBBeatCard() -> Int32 = 6

// How a meeting ended, waiting to be told (CBApproachAfterTell). Session only: a load drops what was not told yet.
public class CBApproachAfter {
  public let rival: Int32;
  public let kind: Int32;    // the timeline's word for it (Rivals/RivalTimeline.reds)
  public let rank: Int32;    // before it changed them
  public let mask: Int32;    // their traits before
  public let name: String;
  public let byV: Bool;
  public let tick: Int32;
}

public class CBApproachBook extends ScriptableSystem {
  // Who met V on which game day: one meeting a Rival a day, and none on the day they put V down. A few rows only,
  // the old ones dropped as days go by (crash rule 11).
  private persistent let m_metRival: array<Int32>;
  private persistent let m_metDay: array<Int32>;
  // Session only, as the lane is.
  private let m_rival: Int32;
  private let m_stage: Int32;
  private let m_plan: Int32;
  private let m_closeFor: Float;     // game seconds in Close with nothing holding them
  private let m_hidFor: Float;       // game seconds V lay low (home ground, a night's quiet) while they came
  private let m_slipped: Bool;       // V has slipped them once on this approach
  private let m_closeTick: Int32;    // the tick Close began
  private let m_beatTick: Int32;
  private let m_beatKind: Int32;
  private let m_lastNow: Float;
  private let m_primed: Bool;
  private let m_wasSafe: Bool;
  private let m_wasMounted: Bool;
  private let m_wasJob: Bool;
  private let m_wasNight: Bool;
  private let m_district: CName;
  private let m_entered: Int32;      // the Rival whose entrance has been made, this meeting
  private let m_walkIn: Int32;       // the Rival placed for a meeting and still walking up to V
  private let m_after: array<ref<CBApproachAfter>>;
  private let m_afterShown: Int32;   // the tick the last of them was told

  public static func Get(game: GameInstance) -> ref<CBApproachBook> {
    let container = GameInstance.GetScriptableSystemsContainer(game);
    return IsDefined(container) ? container.Get(n"CBApproachBook") as CBApproachBook : null;
  }

  public func Rival() -> Int32 { return this.m_rival; }
  public func Stage() -> Int32 { return this.m_rival > 0 ? this.m_stage : CBApproachNone(); }
  public func Plan() -> Int32 { return this.m_plan; }
  public func CloseFor() -> Float { return this.m_closeFor; }
  public func HidFor() -> Float { return this.m_hidFor; }
  public func Entered() -> Int32 { return this.m_entered; }

  public func Begin(rival: Int32) -> Void {
    this.m_rival = rival;
    this.m_stage = CBApproachWord();
    this.m_plan = CBPlanWait();
    this.m_closeFor = 0.0;
    this.m_hidFor = 0.0;
    this.m_slipped = false;
    this.m_primed = false;
    this.m_beatTick = 0;
  }

  public func End() -> Void {
    this.m_rival = 0;
    this.m_stage = CBApproachNone();
    this.m_plan = CBPlanWait();
    this.m_closeFor = 0.0;
    this.m_hidFor = 0.0;
    this.m_slipped = false;
    this.m_primed = false;
    this.m_beatTick = 0;
  }

  // A Start over (CyberbaneSystem): Rival ids begin again at 1, so nothing kept against the old ones may stay.
  public func Clear() -> Void {
    this.End();
    ArrayClear(this.m_metRival);
    ArrayClear(this.m_metDay);
    ArrayClear(this.m_after);
    this.m_walkIn = 0;
    this.m_entered = 0;
  }

  public func SetStage(stage: Int32, tick: Int32) -> Void {
    this.m_stage = stage;
    if stage == CBApproachClose() {
      this.m_closeTick = tick;
      this.m_closeFor = 0.0;
    }
  }

  public func SetPlan(plan: Int32) -> Void { this.m_plan = plan; }
  public func AddClose(dt: Float) -> Void { this.m_closeFor += dt; }
  public func AddHid(dt: Float) -> Void { this.m_hidFor += dt; }
  public func SetEntered(rival: Int32) -> Void { this.m_entered = rival; }
  public func WalkIn() -> Int32 { return this.m_walkIn; }
  public func SetWalkIn(rival: Int32) -> Void { this.m_walkIn = rival; }

  // Game seconds since the last look, never more than one step: a time skip is not the Rival's to use.
  public func Step(now: Float) -> Float {
    let dt = this.m_lastNow > 0.0 ? ClampF(now - this.m_lastNow, 0.0, CBConfig.ApproachMaxStepSeconds()) : 0.0;
    this.m_lastNow = now;
    return dt;
  }

  public func Beat(kind: Int32, tick: Int32) -> Void {
    this.m_beatKind = kind;
    this.m_beatTick = Max(tick, 1);
  }

  public func BeatKind() -> Int32 { return this.m_beatKind; }

  // A moment in Close that has not gone stale.
  public func BeatFresh(tick: Int32) -> Bool {
    return this.m_beatTick > 0 && this.m_beatTick >= this.m_closeTick && tick - this.m_beatTick <= CBConfig.ApproachBeatTicks();
  }

  // V's state this tick, against last tick's: the edges are the beats.
  public func Edges(safe: Bool, mounted: Bool, job: Bool, night: Bool, district: CName, out wasSafe: Bool,
                    out wasMounted: Bool, out wasJob: Bool, out wasNight: Bool, out wasDistrict: CName) -> Bool {
    let primed = this.m_primed;
    wasSafe = this.m_wasSafe;
    wasMounted = this.m_wasMounted;
    wasJob = this.m_wasJob;
    wasNight = this.m_wasNight;
    wasDistrict = this.m_district;
    this.m_wasSafe = safe;
    this.m_wasMounted = mounted;
    this.m_wasJob = job;
    this.m_wasNight = night;
    this.m_district = district;
    this.m_primed = true;
    return primed;
  }

  public func Unprime() -> Void { this.m_primed = false; }

  public func Slipped() -> Bool { return this.m_slipped; }

  // V slipped them: back on V's trail, their moment gone.
  public func Slip() -> Void {
    this.m_slipped = true;
    this.m_stage = CBApproachTrail();
    this.m_beatTick = 0;
  }

  // One more ending to tell. The same Rival twice keeps how they were before the first, and tells the last.
  public func QueueAfter(a: ref<CBApproachAfter>) -> Void {
    for old in this.m_after {
      if IsDefined(old) && old.rival == a.rival {
        old.kind = a.kind;
        old.byV = a.byV;
        return;
      }
    }
    while ArraySize(this.m_after) >= CBConfig.ApproachAfterQueue() {
      ArrayErase(this.m_after, 0);
    }
    ArrayPush(this.m_after, a);
  }

  // The next ending to tell, once its own moment has had the screen and the last one told has too.
  public func TakeAfter(tick: Int32) -> ref<CBApproachAfter> {
    if ArraySize(this.m_after) == 0 {
      return null;
    }
    let a = this.m_after[0];
    let since = IsDefined(a) ? Max(a.tick, this.m_afterShown) : 0;
    if IsDefined(a) && tick - since < CBConfig.ApproachAfterDelayTicks() {
      return null;
    }
    ArrayErase(this.m_after, 0);
    this.m_afterShown = tick;
    return a;
  }

  public func NoteMet(rival: Int32, day: Int32) -> Void {
    let i = Min(ArraySize(this.m_metRival), ArraySize(this.m_metDay)) - 1;
    while i >= 0 {
      if this.m_metDay[i] < day - 1 || this.m_metRival[i] == rival {
        ArrayErase(this.m_metRival, i);
        ArrayErase(this.m_metDay, i);
      }
      i -= 1;
    }
    while ArraySize(this.m_metRival) >= CBConfig.ApproachLedgerRows() && ArraySize(this.m_metDay) > 0 {
      ArrayErase(this.m_metRival, 0);
      ArrayErase(this.m_metDay, 0);
    }
    ArrayPush(this.m_metRival, rival);
    ArrayPush(this.m_metDay, day);
  }

  public func MetOn(rival: Int32, day: Int32) -> Bool {
    let i = 0;
    let n = Min(ArraySize(this.m_metRival), ArraySize(this.m_metDay));
    while i < n {
      if this.m_metRival[i] == rival && this.m_metDay[i] == day {
        return true;
      }
      i += 1;
    }
    return false;
  }
}

// ---- Questions every path asks -------------------------------------------------------------------------------------

// Has this Rival already met V today, or put V down today? Then not again today (CBRivalQueueable asks it), unless V
// goes after them: a place of theirs is V's choice and does not come through the lane.
public func CBApproachMetToday(game: GameInstance, rivalId: Int32) -> Bool {
  let book = CBApproachBook.Get(game);
  return IsDefined(book) && rivalId > 0 && book.MetOn(rivalId, CBGameDay(game));
}

// A meeting with V, or V put down: counted for the day. From the arrival check, the endings (CBApproachAfterNote) and
// V's death (CBRivalKilledV).
public func CBApproachNoteMet(game: GameInstance, rivalId: Int32) -> Void {
  let book = CBApproachBook.Get(game);
  if IsDefined(book) && rivalId > 0 {
    book.NoteMet(rivalId, CBGameDay(game));
  }
}

// How this Rival means to come, CBPlanWait when they are not on an approach.
public func CBApproachPlanOf(game: GameInstance, rivalId: Int32) -> Int32 {
  let book = CBApproachBook.Get(game);
  return IsDefined(book) && rivalId > 0 && book.Rival() == rivalId ? book.Plan() : CBPlanWait();
}

// The stage this Rival's approach is at, CBApproachNone when they are not coming this way.
public func CBApproachStageOf(game: GameInstance, rivalId: Int32) -> Int32 {
  let book = CBApproachBook.Get(game);
  return IsDefined(book) && rivalId > 0 && book.Rival() == rivalId ? book.Stage() : CBApproachNone();
}

// The approach's stage in a few words, for the Hub's line and the Rival's card. "" when there is none.
public func CBApproachStageWords(game: GameInstance, rivalId: Int32) -> String {
  let stage = CBApproachStageOf(game, rivalId);
  if stage == CBApproachWord() {
    return CBT(n"Cyberbane-Approach-AskingAround");
  }
  if stage == CBApproachTrail() {
    return CBT(n"Cyberbane-Approach-OnYourTrail");
  }
  if stage == CBApproachClose() {
    return CBT(n"Cyberbane-Approach-Close");
  }
  return "";
}

// ---- The lane hands over -------------------------------------------------------------------------------------------

// Picked (CBLanePick): word gets round that they are asking about V.
public func CBApproachBegin(sys: ref<CyberbaneSystem>, game: GameInstance, r: ref<CBRival>) -> Void {
  let book = CBApproachBook.Get(game);
  if !IsDefined(book) || !IsDefined(r) {
    return;
  }
  book.Begin(r.id);
  CBLog.Info(n"Rivals", s"The approach: Rival \(r.id) is asking around about V.");
}

// The lane's count down reached zero for a Rival (CBLaneFire). True when the approach took the turn: a stage moved,
// or they are still waiting for their moment. False when it is time to meet V.
public func CBApproachFire(sys: ref<CyberbaneSystem>, game: GameInstance, r: ref<CBRival>) -> Bool {
  let book = CBApproachBook.Get(game);
  if !IsDefined(book) || !IsDefined(r) {
    return false;
  }
  if book.Rival() != r.id {
    book.Begin(r.id);
  }
  let tick = sys.GetTickCount();
  let stage = book.Stage();
  if stage == CBApproachWord() {
    let plan = CBApproachChoosePlan(sys, game, r);
    // Called out: they name a place and wait there for V (Rivals/RivalLife.reds). The lane lets them go on its next
    // look (CBRivalQueueable, WordSent), and the approach with it.
    if plan == CBPlanCallOut() && CBSendWord(sys, game, r, true) {
      return true;
    }
    if plan == CBPlanCallOut() {
      plan = CBPlanWait();
    }
    // Bait: something of theirs near V, and whoever goes to look meets them. The card's own text is their word; with
    // nowhere to leave it, they wait for their moment like anybody.
    if plan == CBPlanBait() && !CBApproachLeaveBait(sys, game, r) {
      plan = CBPlanWait();
    }
    book.SetPlan(plan);
    book.SetStage(CBApproachTrail(), tick);
    sys.SetRivalWarned(r.id);
    sys.SetLaneTicks(CBLaneRival(), CBApproachTrailTicks(sys, game, r));
    sys.SetHuntGrade(CBT(n"Cyberbane-Whereabouts-RIVAL"));
    if plan != CBPlanBait() {
      CBRivalWarning(sys, game, r);   // the plan, in their own words, or V's lookout
    }
    CBLog.Info(n"Rivals", s"The approach: Rival \(r.id) is on V's trail (plan \(plan)).");
    return true;
  }
  if stage == CBApproachTrail() {
    book.SetStage(CBApproachClose(), tick);
    CBLog.Info(n"Rivals", s"The approach: Rival \(r.id) is close, waiting for their moment.");
    return true;
  }
  // Close: the lane sits at zero, asked every tick nothing holds it. Their moment, or the fallback.
  if book.BeatFresh(tick) {
    CBLog.Info(n"Rivals", s"The approach: Rival \(r.id) takes their moment (beat \(book.BeatKind())).");
    return false;
  }
  if book.CloseFor() >= CBConfig.ApproachCloseFallbackHours() * CBConfig.SecondsPerHour() {
    CBLog.Info(n"Rivals", s"The approach: Rival \(r.id) waited long enough for a moment and comes anyway.");
    return false;
  }
  return true;
}

// A calling card left near V on purpose (Rivals/RivalTimeline.reds). True when it is there.
func CBApproachLeaveBait(sys: ref<CyberbaneSystem>, game: GameInstance, r: ref<CBRival>) -> Bool {
  CBRivalCallingCard(sys, game, r, true);
  let tl = CBRivalTimelineBook.Get(game);
  return IsDefined(tl) && tl.CardRival() == r.id;
}

// They are placed (CBSpawnRival returned true): the approach is over, and they walk in. Their meeting is counted for the
// day once they are really here (CBRivalHuntTick's arrival check) or it has ended (CBApproachAfterNote): one who never
// turned up tries again, as ever.
public func CBApproachMet(sys: ref<CyberbaneSystem>, game: GameInstance, r: ref<CBRival>) -> Void {
  let book = CBApproachBook.Get(game);
  if !IsDefined(book) || !IsDefined(r) {
    return;
  }
  book.SetEntered(0);
  book.SetWalkIn(r.id);
  book.End();
}

// How long the Trail lasts: by the frequency setting, then measured as their warning always was (CBRivalArrivalTicks):
// how far their own district is, how hard the game is set, and the time somebody V pays to keep watch buys.
public func CBApproachTrailTicks(sys: ref<CyberbaneSystem>, game: GameInstance, r: ref<CBRival>) -> Int32 {
  let base = CBConfig.ApproachTrailTicks();
  let freq = CBLaneFrequency();
  if freq > 0.01 {
    base = FloorF(Cast<Float>(base) / freq);
  }
  return Max(CBRivalArrivalTicks(sys, game, r, base), CBConfig.QueueMinTicks());
}

// Their people walk in with one more for every while V lay low on them, up to two.
public func CBApproachExtraPeople(game: GameInstance, rivalId: Int32) -> Int32 {
  let book = CBApproachBook.Get(game);
  if !IsDefined(book) || book.Rival() != rivalId {
    return 0;
  }
  return Min(2, FloorF(book.HidFor() / (CBConfig.ApproachLieLowHours() * CBConfig.SecondsPerHour())));
}

// ---- How they mean to come -----------------------------------------------------------------------------------------

// From who they are and what they have been through with V (Data/Traits.reds). Somebody with a name to defend calls V
// out: the Confident, the Humiliated, anybody V spared, at the call-out's own gate (CBRivalCanCallOut) with better odds.
// A Grudge-Bearer leaves V something to find, and says where: only a Rival who warns V first (CBRivalsWarnFirst, the
// surprise roll included) does. Somebody Shaken, or who runs people, sends their people first.
public func CBApproachChoosePlan(sys: ref<CyberbaneSystem>, game: GameInstance, r: ref<CBRival>) -> Int32 {
  let showy = CBRivalHasTrait(r, n"Confident") || CBRivalHasTrait(r, n"Humiliated") || r.sparedByV > 0;
  // Where V is when word of them first reaches V, and the hour.
  let night = CBMomentNight(game);
  let district = sys.GetCurrentDistrict();
  let theirStreets = NotEquals(district, n"") && NotEquals(r.faction, n"") && Equals(CBTurfHolder(sys, game, district), r.faction);
  let callOut = showy ? CBConfig.ApproachCallOutShowyChance() : CBConfig.CallOutChance();
  if theirStreets && !night {
    callOut *= CBConfig.ApproachHomeDayCallOutMult();
  }
  if night {
    callOut *= CBConfig.ApproachNightCallOutMult();
  }
  if CBRivalCanCallOut(r) && RandF() < MinF(callOut, CBConfig.ApproachPlanChanceCap()) {
    return CBPlanCallOut();
  }
  let book = CBRivalTimelineBook.Get(game);
  if CBRivalHasTrait(r, n"GrudgeBearer") && IsDefined(book) && book.CardRival() <= 0 && CBMessagesOn() && CBRivalsWarnFirst() {
    return CBPlanBait();
  }
  let peopleFirst = CBConfig.ApproachPeopleFirstChance() * (theirStreets ? CBConfig.ApproachHomePeopleFirstMult() : 1.0);
  if (CBRivalHasTrait(r, n"Shaken") || CBRivalEscortCount(sys, r) > 0) && RandF() < MinF(peopleFirst, CBConfig.ApproachPlanChanceCap()) {
    return CBPlanPeopleFirst();
  }
  return CBPlanWait();
}

// What they text V at Trail, by their plan, or "" for the words they have always used (CBRivalWarning). Bait has no
// line here: the card's own text is theirs.
public func CBApproachPlanLine(game: GameInstance, r: ref<CBRival>, where: String) -> String {
  let book = CBApproachBook.Get(game);
  if !IsDefined(book) || !IsDefined(r) || book.Rival() != r.id {
    return "";
  }
  if book.Plan() == CBPlanPeopleFirst() {
    return CBTf(n"Cyberbane-Approach-PlanPeopleFirst", [where]);
  }
  return "";
}

// ---- Every tick ----------------------------------------------------------------------------------------------------

// Keeps the approach with the lane, counts its clocks and watches for V's moments. From the queue's tick
// (CBEncounterQueueTick), before the lanes, on a settled tick. The approach goes wherever the lane's Rival goes: when
// the lane holds anybody else, or nobody, it is over.
public func CBApproachWatch(sys: ref<CyberbaneSystem>, game: GameInstance) -> Void {
  let book = CBApproachBook.Get(game);
  let player = GetPlayer(game);
  if !IsDefined(sys) || !IsDefined(book) || !IsDefined(player) {
    return;
  }
  let now = CBGameSeconds(game);
  let dt = book.Step(now);
  CBApproachEntranceWatch(sys, game, book, player);
  CBApproachAfterTell(sys, game, book, player);
  if book.Rival() <= 0 {
    return;
  }
  if sys.GetLaneRivalId(CBLaneRival()) != book.Rival() {
    book.End();
    return;
  }
  let r = sys.FindRivalById(book.Rival());
  // Lying low costs something: home ground under Quiet, or the quiet a night at home bought, while they come.
  if CBHomeHoldsAll(sys) || CBSleepPeace(game) {
    book.AddHid(dt);
  }
  if book.Stage() == CBApproachClose() && !CBArrivalsHeldNow(sys, game) {
    book.AddClose(dt);
  }
  // V's moments, as edges of V's own state.
  let safe = sys.IsInSafeZone() || sys.IsInSanctuary();
  let mounted = IsDefined(player.GetMountedVehicle());
  let job = sys.IsOnJob();
  let night = CBIsNight(game);
  let district = sys.GetCurrentDistrict();
  let wasSafe: Bool;
  let wasMounted: Bool;
  let wasJob: Bool;
  let wasNight: Bool;
  let wasDistrict: CName;
  if !book.Edges(safe, mounted, job, night, district, wasSafe, wasMounted, wasJob, wasNight, wasDistrict) || !IsDefined(r) {
    return;
  }
  let tick = sys.GetTickCount();
  // Slipped: out of the district in a car while they are on V's trail. Once an approach, and never when they would know
  // where V is anyway, by the crews' own rules (CBSlipExempt: a vendetta, a tracker on V, a fresh hurt, their streets).
  let stage = book.Stage();
  if (stage == CBApproachTrail() || stage == CBApproachClose()) && !book.Slipped() && mounted
     && NotEquals(district, wasDistrict) && NotEquals(district, n"") && NotEquals(wasDistrict, n"")
     && !CBSlipExempt(sys, game, r.faction) {
    book.Slip();
    sys.SetLaneTicks(CBLaneRival(), CBApproachTrailTicks(sys, game, r));
    if CBToastsOn() {
      CBSystemNote(game, CBTf(n"Cyberbane-Approach-Slipped", [CBRivalDisplayName(sys.GetContent(), r)]), 5.0);
    }
    CBLog.Info(n"Rivals", s"The approach: V slipped Rival \(r.id) by car; back on V's trail.");
    return;
  }
  if wasSafe && !safe {
    book.Beat(CBBeatSafe(), tick);
  }
  if wasMounted && !mounted {
    book.Beat(CBBeatCar(), tick);
  }
  if wasJob && !job {
    book.Beat(CBBeatJob(), tick);
  }
  if NotEquals(district, wasDistrict) && NotEquals(district, n"") && Equals(CBTurfHolder(sys, game, district), r.faction) {
    book.Beat(CBBeatTurf(), tick);
  }
  if night && !wasNight && NotEquals(r.origin, n"") && Equals(r.origin, district) {
    book.Beat(CBBeatNight(), tick);
  }
}

// V found what a Rival on their Trail left (Rivals/RivalTimeline.reds): their moment.
public func CBApproachCardFound(sys: ref<CyberbaneSystem>, game: GameInstance, rivalId: Int32) -> Void {
  let book = CBApproachBook.Get(game);
  if IsDefined(sys) && IsDefined(book) && book.Rival() == rivalId && book.Stage() >= CBApproachTrail() {
    // Straight to their moment: whoever goes to look meets them.
    if book.Stage() == CBApproachTrail() {
      book.SetStage(CBApproachClose(), sys.GetTickCount());
      sys.SetLaneTicks(CBLaneRival(), 0);
    }
    book.Beat(CBBeatCard(), sys.GetTickCount());
  }
}

// ---- They know where V is ------------------------------------------------------------------------------------------

// Placed on foot for a meeting: no tip to search from. Their hunt starts where V stands, once, as a crew's does when its
// car pulls up (CBHuntCrewPulledUp); from there it is the hunt as it always ran, seeing V or losing V.
public func CBApproachKnowsWhere(sys: ref<CyberbaneSystem>, game: GameInstance) -> Void {
  let player = GetPlayer(game);
  if !IsDefined(sys) || !IsDefined(player) {
    return;
  }
  sys.SetHuntLkp(player.GetWorldPosition());
  sys.SetHuntLastSeenTick(sys.GetTickCount());
  sys.SetHuntState(CBHuntLocated());
  sys.SetHuntFromTip(false);
}

// While the Rival of a meeting walks in: the moment they are close, the entrance is made once. Over when the facedown
// opens, a fight starts, or the meeting is.
func CBApproachEntranceWatch(sys: ref<CyberbaneSystem>, game: GameInstance, book: ref<CBApproachBook>, player: ref<PlayerPuppet>) -> Void {
  let id = book.WalkIn();
  if id <= 0 {
    return;
  }
  // Their meeting is over (the encounter closed, or the lead passed to whoever came with them): nothing to make.
  if sys.GetActiveRivalId() != id && sys.GetRivalCarPending() != id {
    book.SetWalkIn(0);
    return;
  }
  let r = sys.FindRivalById(id);
  if !IsDefined(r) {
    book.SetWalkIn(0);
    return;
  }
  let body = EntityID.IsDefined(r.spawnedEntityId) ? GameInstance.FindEntityByID(game, r.spawnedEntityId) as ScriptedPuppet : null;
  // Not in the world yet (still streaming in, or in the car): asked again next tick. Only a body in the world can be
  // asked whether it still stands: one streaming in reads as down (CBStillStanding).
  if !CBNpcSafe(sys, body) {
    return;
  }
  if !CBStillStanding(body) {
    book.SetWalkIn(0);
    return;
  }
  let fdBook = CBRivalBook.Get(game);
  let opened = IsDefined(fdBook) && fdBook.fdState != 0;
  if player.IsInCombat() || CBNpcInCombat(body) || opened {
    if book.Entered() != id {
      CBApproachEntrance(sys, game, book, r, body, player);
    }
    book.SetWalkIn(0);
    return;
  }
  if book.Entered() != id && Vector4.Distance(body.GetWorldPosition(), player.GetWorldPosition()) <= CBConfig.ApproachEntranceRange() {
    CBApproachEntrance(sys, game, book, r, body, player);
  }
}

// The moment they walk up: who they are on V's screen, a breath of slow time, and the word that they have found V.
func CBApproachEntrance(sys: ref<CyberbaneSystem>, game: GameInstance, book: ref<CBApproachBook>, r: ref<CBRival>,
                        body: ref<ScriptedPuppet>, player: ref<PlayerPuppet>) -> Void {
  book.SetEntered(r.id);
  CBHuntOnLocated(sys, game, "they walked up to you");   // their text and their people's words, once (Spawn/Hunt.reds)
  if CBRivalSurprises(r) {
    CBVoice(sys, game, body, n"start_combat", n"RivalSurprise", 30.0);   // no facedown for these: a battle cry
  }
  if CBToastsOn() {
    CBSystemNote(game, CBApproachTitle(sys, game, r), 4.0);   // short: the facedown's own word follows it
  }
  CBApproachSlowTime(sys, game, player);
  CBLog.Info(n"Rivals", s"The approach: Rival \(r.id) walked up to V.");
}

// Their name, gang, rank and what they have been through with V, in one line.
public func CBApproachTitle(sys: ref<CyberbaneSystem>, game: GameInstance, r: ref<CBRival>) -> String {
  let name = CBRivalDisplayName(sys.GetContent(), r);
  let gang = NotEquals(r.faction, n"") ? CBCapFirst(CBFactionLabel(r.faction)) : "";
  let history = "";
  if r.killedV > 0 {
    history = CBTf(n"Cyberbane-Approach-HistoryPutYouDown", [s"\(r.killedV)"]);
  } else {
    if r.escapes > 0 {
      history = CBTf(n"Cyberbane-Approach-HistoryGotAway", [s"\(r.escapes)"]);
    } else {
      if r.encounters == 0 {
        history = CBT(n"Cyberbane-Approach-HistoryFirstTime");
      } else {
        history = CBTf(n"Cyberbane-Approach-HistoryMet", [s"\(r.encounters)"]);
      }
    }
  }
  if StrLen(gang) == 0 {
    return CBTf(n"Cyberbane-Approach-TitleNoGang", [name, s"\(r.rank)", history]);
  }
  return CBTf(n"Cyberbane-Approach-Title", [name, gang, s"\(r.rank)", history]);
}

// About a second of slow time as they walk up, the way the game slows a deflect down (player.script, SetSlowMo): the
// game's own call with a duration, so it ends by itself. Never in a fight, a scene, a menu, behind the wheel, or on top
// of slow time already running (a Sandevistan, a Kerenzikov).
func CBApproachSlowTime(sys: ref<CyberbaneSystem>, game: GameInstance, player: ref<PlayerPuppet>) -> Void {
  let ts = GameInstance.GetTimeSystem(game);
  if !CBEntranceSlowOn() || !IsDefined(ts) || !IsDefined(player) || player.IsInCombat() || !CBWorldStable(game) || CBPlayerInScene(game)
     || IsDefined(player.GetMountedVehicle()) || ts.IsTimeDilationActive() {
    return;
  }
  ts.SetTimeDilation(n"cyberbane_entrance", CBConfig.ApproachSlowMo(), CBConfig.ApproachSlowMoSeconds());
}

public func CBEntranceSlowOn() -> Bool {
  let rt = CyberbaneRuntime.Get();
  return !IsDefined(rt) || !rt.HasSettings() || rt.GetSettings().rivalEntranceSlow;
}

// ---- What it came to -----------------------------------------------------------------------------------------------

// Every ending is written in the Rival's timeline (CBRivalTimelineNote): they ran, V lost them, V let them live, they
// put V down, they died. From there, how they stood before it changed them, to tell once V is out of the fight. Only a
// meeting's ending: they had a body out with V (each of those paths writes it before the encounter closes), or they put
// V down. A crew's hit or a war that kills them far away has its own word.
public func CBApproachAfterNote(game: GameInstance, rivalId: Int32, kind: Int32) -> Void {
  if kind != CBTlEscaped() && kind != CBTlLostThem() && kind != CBTlSpared() && kind != CBTlKilledV() && kind != CBTlSlain() {
    return;
  }
  let book = CBApproachBook.Get(game);
  let sys = CyberbaneSystem.Get(game);
  let r = IsDefined(sys) ? sys.FindRivalById(rivalId) : null;
  if !IsDefined(book) || !IsDefined(r) || (kind != CBTlKilledV() && !EntityID.IsDefined(r.spawnedEntityId)) {
    return;
  }
  CBApproachNoteMet(game, rivalId);   // a meeting that ended met V, however soon it ended
  let a = new CBApproachAfter();
  a.rival = rivalId;
  a.kind = kind;
  a.rank = r.rank;
  a.mask = r.traitMask;
  a.name = CBRivalDisplayName(sys.GetContent(), r);
  a.byV = kind == CBTlSlain() && r.slainByV;   // set before the word goes out (CBRivalSlain)
  a.tick = sys.GetTickCount();
  book.QueueAfter(a);
}

// Told once V is out of the fight, a few seconds after the moment's own words.
func CBApproachAfterTell(sys: ref<CyberbaneSystem>, game: GameInstance, book: ref<CBApproachBook>, player: ref<PlayerPuppet>) -> Void {
  if player.IsInCombat() {
    return;
  }
  let a = book.TakeAfter(sys.GetTickCount());
  if IsDefined(a) && CBToastsOn() {
    CBSystemNote(game, CBApproachAfterLine(sys, a), 7.0);
  }
}

// "Kenji got away. Rank 3 now. What it left them: Scarred. They'll be back." Every part from what the ending did.
public func CBApproachAfterLine(sys: ref<CyberbaneSystem>, a: ref<CBApproachAfter>) -> String {
  let out = "";
  if a.kind == CBTlEscaped() {
    out = CBTf(n"Cyberbane-Approach-AfterRan", [a.name]);
  }
  if a.kind == CBTlLostThem() {
    out = CBTf(n"Cyberbane-Approach-AfterLost", [a.name]);
  }
  if a.kind == CBTlSpared() {
    out = CBTf(n"Cyberbane-Approach-AfterSpared", [a.name]);
  }
  if a.kind == CBTlKilledV() {
    out = CBTf(n"Cyberbane-Approach-AfterKilledV", [a.name]);
  }
  if a.kind == CBTlSlain() {
    return CBTf(a.byV ? n"Cyberbane-Approach-AfterSlainByV" : n"Cyberbane-Approach-AfterSlain", [a.name]);
  }
  let r = sys.FindRivalById(a.rival);
  if !IsDefined(r) {
    return out;
  }
  if r.rank > a.rank {
    out += " " + CBTf(n"Cyberbane-Approach-AfterRank", [s"\(r.rank)"]);
  }
  let gained = CBTraitsGained(sys.GetContent(), a.mask, r.traitMask);
  if StrLen(gained) > 0 {
    out += " " + CBTf(n"Cyberbane-Approach-AfterTraits", [gained]);
  }
  if r.state == EnumInt(ECBRivalState.Debtor) {
    out += " " + CBT(n"Cyberbane-Approach-AfterOwes");
  } else {
    if r.state == EnumInt(ECBRivalState.Active) || r.state == EnumInt(ECBRivalState.Hunting) {
      // Put V down today: the ledger keeps them away for the rest of it (CBApproachMetToday).
      out += " " + CBT(a.kind == CBTlKilledV() ? n"Cyberbane-Approach-AfterNotToday" : n"Cyberbane-Approach-AfterBack");
    }
  }
  return out;
}

// The traits in `after` and not in `before`, by name.
func CBTraitsGained(content: ref<CyberbaneContent>, before: Int32, after: Int32) -> String {
  if !IsDefined(content) {
    return "";
  }
  let out = "";
  for t in content.GetTraits() {
    let bit = IsDefined(t) ? CBTraitBit(t.id) : -1;
    if bit >= 0 && CBMaskHas(after, bit) && !CBMaskHas(before, bit) {
      out += (StrLen(out) > 0 ? ", " : "") + CBDisplay(t.display);
    }
  }
  return out;
}

// ---- On the Rival's file -------------------------------------------------------------------------------------------

// For the Hub's Rival file: where their approach is, what lying low cost, and what rides on the meeting, each from what
// the meeting would really do (the bounty V's kill pays, CBPayRivalBounty; the climb an escape or V's death gives them,
// CBRivalEscaped, CBRivalKilledV). "" when they are not coming.
public func CBApproachComingLine(sys: ref<CyberbaneSystem>, game: GameInstance, r: ref<CBRival>) -> String {
  let stage = IsDefined(r) ? CBApproachStageOf(game, r.id) : CBApproachNone();
  let out = "";
  if stage == CBApproachWord() {
    out = CBT(n"Cyberbane-Approach-ComingWord");
  }
  if stage == CBApproachTrail() {
    out = CBT(n"Cyberbane-Approach-ComingTrail");
  }
  if stage == CBApproachClose() {
    out = CBT(n"Cyberbane-Approach-ComingClose");
  }
  if StrLen(out) == 0 {
    return "";
  }
  let extra = CBApproachExtraPeople(game, r.id);
  if extra > 0 {
    out += " " + CBTf(n"Cyberbane-Approach-LaidLowCost", [s"\(extra)"]);
  }
  let bounty = CBBountyAmount(sys, game, CBRivalBountyBase(r, CBRivalRole(sys, r)), CBPayoutRival());
  if bounty > 0 {
    out += " " + CBTf(n"Cyberbane-Approach-StakeWin", [s"\(bounty)"]);
  }
  if r.rank < 4 {
    out += " " + CBTf(n"Cyberbane-Approach-StakeLose", [s"\(r.rank + 1)"]);
  }
  return out;
}
