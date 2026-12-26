// Cyberbane - Your crew on your corners
//
// In a district V's crew holds, a member or two who are free hang out on a corner near V when the crew is not out with
// V: on V's side, there to talk to the way the watch at home is (Reactions/CrewHome.reds). Once they stand there and V is
// on foot nearby, they come over and walk with V, the same as if V had called them; with that setting off they stay on
// their corner until V asks one of them along. Until then they go when V leaves the district, calls the crew, a fight
// starts, or the story needs the street.

public class CBLoiterBook extends ScriptableSystem {
  public let bodies: array<EntityID>;
  public let members: array<Int32>;
  public let district: CName;
  public let nextAt: Float;   // game seconds: no new loiterers before then
  // Their pin on the map, and whether V has been told where they are.
  public let pin: NewMappinID;
  public let pinned: Bool;
  public let told: Bool;
  // The crew walking with V say something now and then: not before this (sim seconds).
  public let nextRemarkAt: Float;
  // One of them on the way over from a corner, who says hello on reaching V.
  public let greetBody: EntityID;
  // V asked them along, to their face (sim seconds): they come whatever the setting says.
  public let askedAt: Float;

  public static func Get(game: GameInstance) -> ref<CBLoiterBook> {
    let c = GameInstance.GetScriptableSystemsContainer(game);
    return IsDefined(c) ? c.Get(n"CBLoiterBook") as CBLoiterBook : null;
  }

  private func OnRestored(saveVersion: Int32, gameVersion: Int32) -> Void {
    this.Forget();
    this.nextAt = 0.0;
  }

  public func Forget() -> Void {
    ArrayClear(this.bodies);
    ArrayClear(this.members);
    this.district = n"";
    this.told = false;
    this.askedAt = 0.0;
  }

  public func MemberOfBody(body: EntityID) -> Int32 {
    let i = 0;
    while i < Min(ArraySize(this.bodies), ArraySize(this.members)) {
      if Equals(this.bodies[i], body) {
        return this.members[i];
      }
      i += 1;
    }
    return 0;
  }

  public func HasMember(id: Int32) -> Bool {
    return ArrayContains(this.members, id);
  }

  public func Asked(game: GameInstance) -> Bool {
    return this.askedAt > 0.0 && CBSimNow(game) - this.askedAt < CBConfig.CrewLoiterAskedFor();
  }
}

// The "Crew joins you on its streets" setting: they come over without being asked.
public func CBCrewWalksWithYou() -> Bool {
  let rt = CyberbaneRuntime.Get();
  return !IsDefined(rt) || !rt.HasSettings() || rt.GetSettings().crewWalksWithYou;
}

public func CBCrewLoitersOn() -> Bool {
  return CBMyCrewOn() && CBCrewTurfOn();
}

// Every few ticks (CBCrewLifeTick): one placed when it can be, all sent off when they should go.
public func CBCrewLoiterTick(sys: ref<CyberbaneSystem>, game: GameInstance) -> Void {
  let lb = CBLoiterBook.Get(game);
  let book = CBCrewBook.Get(game);
  let player = GetPlayer(game);
  let des = GameInstance.GetDynamicEntitySystem();
  if !IsDefined(lb) || !IsDefined(book) || !IsDefined(player) || !IsDefined(des) {
    return;
  }
  let now = CBGameSeconds(game);
  // Bodies the world no longer has.
  let b = ArraySize(lb.bodies) - 1;
  while b >= 0 {
    if CBPlacedBodyGone(game, des, lb.bodies[b]) {
      ArrayErase(lb.bodies, b);
      if b < ArraySize(lb.members) {
        ArrayErase(lb.members, b);
      }
    }
    b -= 1;
  }
  let here = sys.GetCurrentDistrict();
  let leave = !CBCrewLoitersOn() || book.OutCount() > 0 || player.IsInCombat() || sys.GetStoryHold() != CBStoryNone()
           || CBPlayerInScene(game) || !Equals(here, lb.district) || !CBCrewHoldsHere(sys, game)
           || CBLoiterMemberGone(game, lb, book, now);
  if ArraySize(lb.bodies) > 0 {
    if leave {
      CBDeleteTaggedSafe(game, n"CB_Loiter", false, true);   // out of V's sight, as every going home
      CBLoiterUnpin(game, lb);
      lb.Forget();
      lb.nextAt = now + CBConfig.CrewLoiterGapHours() * CBConfig.SecondsPerHour();
      return;
    }
    if CBLoiterJoin(sys, game, lb, book, player, des) {
      return;
    }
    CBLoiterTell(sys, game, lb, book);
    return;
  }
  CBLoiterUnpin(game, lb);
  // A war lost leaves the crew's corners empty a while (Reactions/GangWar.reds).
  if !CBCrewLoitersOn() || CBCrewCornersEmpty(game) || now < lb.nextAt || book.OutCount() > 0 || player.IsInCombat() || !CBWorldStable(game)
     || sys.GetStoryHold() != CBStoryNone() || CBPlayerInScene(game) || IsDefined(player.GetMountedVehicle())
     || CBArrivalsHeldBase(sys, game) || !CBCrewHoldsHere(sys, game) || CBSpawnRoom(game) < 3 {
    return;
  }
  // Up to two who are free: whoever runs this district first (Reactions/CrewGang.reds), then the most loyal.
  let ready = CBCrewReadyOrder(book, now, 0);
  let order: array<ref<CBCrewMember>>;
  let runner = CBRunnerOf(game, here);
  if IsDefined(runner) && ArrayContains(ready, runner) {
    ArrayPush(order, runner);
  }
  for r in ready {
    if r != runner {
      ArrayPush(order, r);
    }
  }
  let n = ArraySize(order);
  if n == 0 {
    return;
  }
  lb.nextAt = now + CBConfig.CrewLoiterGapHours() * CBConfig.SecondsPerHour();   // tried, placed or not
  lb.district = here;
  let placed = 0;
  let i = 0;
  while i < n && placed < CBConfig.CrewLoiterMax() {
    let m = order[i];
    i += 1;
    let record = m.record;
    if (!TDBID.IsValid(record) || !CBRecordIsPerson(record)) && NotEquals(m.faction, n"") {
      record = CBGangTemplate(sys, m.faction);
    }
    let body: EntityID;
    let ring = 0;
    if TDBID.IsValid(record) && CBSpawnOnSide(game, record, m.look, n"CB_Loiter", CBConfig.CrewLoiterDistance(), body, ring) > 0 {
      ArrayPush(lb.bodies, body);
      ArrayPush(lb.members, m.id);
      placed += 1;
    }
  }
  if placed > 0 {
    CBLog.Info(n"Crew", s"\(placed) of V's crew are hanging out on a corner of a district the crew holds.");
  }
}

// V on foot on the crew's streets: they come over and walk with V, as if V had called them. The same bodies, handed to
// the call (Reactions/Crew.reds), so everything a call does follows: talking with them, a fight, the car, sending them
// home.
func CBLoiterJoin(sys: ref<CyberbaneSystem>, game: GameInstance, lb: ref<CBLoiterBook>, book: ref<CBCrewBook>,
                  player: ref<PlayerPuppet>, des: ref<DynamicEntitySystem>) -> Bool {
  let asked = lb.Asked(game);
  if !asked && !CBCrewWalksWithYou() {
    return false;
  }
  if IsDefined(player.GetMountedVehicle()) || book.OutCount() > 0 || StrLen(CBCrewHeldWhy(sys, game)) > 0 {
    return false;
  }
  let ppos = player.GetWorldPosition();
  let close = false;
  let i = 0;
  while i < Min(ArraySize(lb.bodies), ArraySize(lb.members)) && !close {
    let p = GameInstance.FindEntityByID(game, lb.bodies[i]) as ScriptedPuppet;
    if CBNpcSafe(sys, p) && CBStillStanding(p) && !des.IsSpawning(lb.bodies[i])
       && Vector4.Distance(p.GetWorldPosition(), ppos) <= CBConfig.CrewLoiterJoinRange() {
      close = true;
    }
    i += 1;
  }
  if !close {
    return false;
  }
  let speaker: ref<ScriptedPuppet>;
  let speakerM: ref<CBCrewMember>;
  let joined = 0;
  let tick = sys.GetTickCount();
  i = 0;
  while i < Min(ArraySize(lb.bodies), ArraySize(lb.members)) {
    let body = lb.bodies[i];
    let m = book.Find(lb.members[i]);
    let p = GameInstance.FindEntityByID(game, body) as ScriptedPuppet;
    i += 1;
    if IsDefined(m) && CBNpcSafe(sys, p) && CBStillStanding(p) && !des.IsSpawning(body) {
      des.UnassignTag(body, n"CB_Loiter");
      des.AssignTag(body, n"CB_Own");
      book.AddOut(body, m.id, tick);
      CBCancelMove(p);   // the step they were standing on, before the one order they get now
      CBMakeFollower(p, player);
      CBCrewDrawGiven(game, p);
      joined += 1;
      if !IsDefined(speaker) {
        speaker = p;
        speakerM = m;
      }
    }
  }
  if joined == 0 {
    return false;
  }
  CBLoiterUnpin(game, lb);
  lb.Forget();
  lb.nextAt = CBGameSeconds(game) + CBConfig.CrewLoiterGapHours() * CBConfig.SecondsPerHour();
  lb.nextRemarkAt = CBSimNow(game) + RandRangeF(CBConfig.CrewWalkRemarkMin(), CBConfig.CrewWalkRemarkMax());
  book.leaving = false;
  book.quiet = 0;
  book.driving = 0;
  book.escort = true;
  book.fought = false;
  // Asked along to their face, they have said their piece already: no text, no hello.
  if !asked {
    lb.greetBody = speaker.GetEntityID();
  }
  if !asked && CBMessagesOn() {
    CBCrewText(sys, game, speakerM, CBLineOf([CBT(n"Cyberbane-CrewLoiter-Coming1"), CBT(n"Cyberbane-CrewLoiter-Coming2"),
                                              CBT(n"Cyberbane-CrewLoiter-Coming3")]));
  }
  CBLog.Info(n"Crew", s"\(joined) of V's crew on the corner came over to walk with V.");
  return true;
}

// The one who came over from a corner says hello once they reach V.
func CBLoiterGreet(sys: ref<CyberbaneSystem>, game: GameInstance, lb: ref<CBLoiterBook>, book: ref<CBCrewBook>, player: ref<PlayerPuppet>) -> Void {
  if !EntityID.IsDefined(lb.greetBody) {
    return;
  }
  let none: EntityID;
  let p = GameInstance.FindEntityByID(game, lb.greetBody) as ScriptedPuppet;
  let m = book.MemberOfBody(lb.greetBody);
  if !IsDefined(m) || !CBNpcSafe(sys, p) || !CBStillStanding(p) {
    lb.greetBody = none;
    return;
  }
  if Vector4.Distance(p.GetWorldPosition(), player.GetWorldPosition()) > CBConfig.CrewLoiterGreetRange() {
    return;
  }
  lb.greetBody = none;
  CBSayVoiced(sys, p, n"greeting");
  CBOverheard(game, CBCrewFirst(sys, m), CBLineOf([CBT(n"Cyberbane-CrewLoiter-Join1"), CBT(n"Cyberbane-CrewLoiter-Join2"),
              CBT(n"Cyberbane-CrewLoiter-Join3"), CBT(n"Cyberbane-CrewLoiter-Join4"), CBT(n"Cyberbane-CrewLoiter-Join5")]), true);
}

// Walking with V, nothing going on: one of them says something now and then, about the streets they are on.
public func CBCrewWalkRemark(sys: ref<CyberbaneSystem>, game: GameInstance, book: ref<CBCrewBook>, player: ref<PlayerPuppet>) -> Void {
  let lb = CBLoiterBook.Get(game);
  let now = CBSimNow(game);
  if !IsDefined(lb) {
    return;
  }
  CBLoiterGreet(sys, game, lb, book, player);
  if !CBMessagesOn() || IsDefined(player.GetMountedVehicle()) || player.IsInCombat() {
    return;
  }
  if lb.nextRemarkAt <= 0.0 {
    lb.nextRemarkAt = now + RandRangeF(CBConfig.CrewWalkRemarkMin(), CBConfig.CrewWalkRemarkMax());
    return;
  }
  if now < lb.nextRemarkAt {
    return;
  }
  let talk = sys.GetStreetTalk();
  if IsDefined(talk) && talk.MidExchange() {
    return;
  }
  lb.nextRemarkAt = now + RandRangeF(CBConfig.CrewWalkRemarkMin(), CBConfig.CrewWalkRemarkMax());
  let ppos = player.GetWorldPosition();
  let speaker: ref<CBCrewMember>;
  let i = 0;
  while i < book.OutCount() && !IsDefined(speaker) {
    let p = GameInstance.FindEntityByID(game, book.outBody[i]) as ScriptedPuppet;
    if book.outSeen[i] && !book.outDown[i] && CBNpcSafe(sys, p) && CBStillStanding(p)
       && Vector4.Distance(p.GetWorldPosition(), ppos) <= CBConfig.CrewWalkRemarkReach() {
      speaker = book.Find(book.outMember[i]);
    }
    i += 1;
  }
  if !IsDefined(speaker) {
    return;
  }
  let lines: array<String>;
  if CBCrewHoldsHere(sys, game) {
    ArrayPush(lines, CBT(n"Cyberbane-CrewLoiter-WalkOurs1"));
    ArrayPush(lines, CBT(n"Cyberbane-CrewLoiter-WalkOurs2"));
    ArrayPush(lines, CBT(n"Cyberbane-CrewLoiter-WalkOurs3"));
    ArrayPush(lines, CBT(n"Cyberbane-CrewLoiter-WalkOurs4"));
  } else {
    ArrayPush(lines, CBT(n"Cyberbane-CrewLoiter-WalkAway1"));
    ArrayPush(lines, CBT(n"Cyberbane-CrewLoiter-WalkAway2"));
  }
  if CBIsNight(game) {
    ArrayPush(lines, CBT(n"Cyberbane-CrewLoiter-WalkNight1"));
    ArrayPush(lines, CBT(n"Cyberbane-CrewLoiter-WalkNight2"));
  }
  ArrayPush(lines, CBT(n"Cyberbane-CrewLoiter-Walk1"));
  ArrayPush(lines, CBT(n"Cyberbane-CrewLoiter-Walk2"));
  ArrayPush(lines, CBT(n"Cyberbane-CrewLoiter-Walk3"));
  ArrayPush(lines, CBT(n"Cyberbane-CrewLoiter-Walk4"));
  CBOverheard(game, CBCrewFirst(sys, speaker), lines[RandRange(0, ArraySize(lines))]);
}

// Once the first of them stands in the world: a pin where they are, and a text saying so. They were placed out of V's
// sight a street away with nothing to find them by, and players never knew they were there.
func CBLoiterTell(sys: ref<CyberbaneSystem>, game: GameInstance, lb: ref<CBLoiterBook>, book: ref<CBCrewBook>) -> Void {
  if lb.told {
    return;
  }
  let i = 0;
  while i < Min(ArraySize(lb.bodies), ArraySize(lb.members)) {
    let p = GameInstance.FindEntityByID(game, lb.bodies[i]) as ScriptedPuppet;
    let m = book.Find(lb.members[i]);
    i += 1;
    if CBNpcSafe(sys, p) && CBStillStanding(p) && IsDefined(m) {
      lb.told = true;
      let where = CBSubDistrictLabel(game);
      lb.pinned = CBPinPlace(game, p.GetWorldPosition(), CBTf(n"Cyberbane-CrewLoiter-PinCaption", [CBCrewFirst(sys, m)]), lb.pin,
                             CBCrewWalksWithYou() ? CBT(n"Cyberbane-MapPins-CornerDesc") : CBT(n"Cyberbane-MapPins-CornerDescAsk"));
      if CBMessagesOn() {
        let line = CBLineOf([CBT(n"Cyberbane-CrewLoiter-OnTheCorner1"), CBT(n"Cyberbane-CrewLoiter-OnTheCorner2")]);
        if StrLen(where) > 0 {
          line += CBTf(n"Cyberbane-CrewLoiter-Where", [where]);
        }
        if lb.pinned {
          line += CBT(n"Cyberbane-CrewLoiter-OnYourMap");
        }
        CBCrewText(sys, game, m, line);
      }
      return;
    }
  }
}

func CBLoiterUnpin(game: GameInstance, lb: ref<CBLoiterBook>) -> Void {
  if lb.pinned {
    CBUnpinPlace(game, lb.pin);
    lb.pinned = false;
  }
}

// As they come into the world (Spawn/Spawner.reds): their kit, on V's side, standing where they were put.
public func CBSetUpLoiter(sys: ref<CyberbaneSystem>, game: GameInstance, puppet: ref<ScriptedPuppet>) -> Void {
  let lb = CBLoiterBook.Get(game);
  let book = CBCrewBook.Get(game);
  if !IsDefined(puppet) || !IsDefined(lb) || !IsDefined(book) || !CBStillStanding(puppet) {
    return;
  }
  let m = book.Find(lb.MemberOfBody(puppet.GetEntityID()));
  CBDisarmGodMode(game, puppet);
  CBCrewKeepLook(sys, m, puppet);
  if IsDefined(m) {
    CBKitApexSeat(puppet, m.seat);
    CBCrewApplyKit(sys, game, puppet, m);
  }
  CBCrewFriendlyToV(game, puppet);
  CBWakeStep(puppet);
}

// Down while hanging out: hurt, not lost (from the death handler).
public func CBLoiterBodyDied(sys: ref<CyberbaneSystem>, game: GameInstance, puppet: ref<ScriptedPuppet>) -> Bool {
  let lb = CBLoiterBook.Get(game);
  let book = CBCrewBook.Get(game);
  if !IsDefined(lb) || !IsDefined(book) || !IsDefined(puppet) {
    return false;
  }
  let m = book.Find(lb.MemberOfBody(puppet.GetEntityID()));
  if !IsDefined(m) {
    return false;
  }
  m.hurtUntil = CBGameSeconds(game) + CBConfig.MyCrewHurtDays() * CBCrewHomeHealFactor(game) * CBConfig.SecondsPerDay();
  CBCrewText(sys, game, m, CBT(n"Cyberbane-CrewLoiter-JumpedOnTheCorner"));
  CBLog.Info(n"Crew", "One of the crew went down on a corner: hurt, not lost.");
  return true;
}

// The member a body hanging out stands for, for talk (Reactions/CrewHome.reds, CBCrewOfTalk).
public func CBLoiterMemberOfBody(game: GameInstance, body: EntityID) -> Int32 {
  let lb = CBLoiterBook.Get(game);
  return IsDefined(lb) ? lb.MemberOfBody(body) : 0;
}

// Hanging out, so not to be called on their own until they have gone (CBCrewReady asks this through CBGuardPosted's way).
// One of them sent on a job, hurt or let go since they came: the corner breaks up out of V's sight, as a home does for a
// member who leaves it (Reactions/CrewHQ.reds), so nobody is on the corner and on a job at once.
func CBLoiterMemberGone(game: GameInstance, lb: ref<CBLoiterBook>, book: ref<CBCrewBook>, now: Float) -> Bool {
  for id in lb.members {
    let m = book.Find(id);
    if !IsDefined(m) || CBCrewAway(game, id, now) || CBCrewHurt(m, now) {
      return true;
    }
  }
  return false;
}

public func CBCrewLoitering(game: GameInstance, id: Int32) -> Bool {
  let lb = CBLoiterBook.Get(game);
  return IsDefined(lb) && lb.HasMember(id);
}
