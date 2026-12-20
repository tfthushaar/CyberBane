// Cyberbane - The stronghold
//
// One of V's homes made the crew's, bought from the crew fund and picked on the Hub. Whenever V comes home to it, a few
// of the crew are there, living in it, to talk to; the armoury's crates land in its stash; and when V brings somebody
// from the story home, the crew clear out and leave the two of them alone.

public class CBCrewHQBook extends ScriptableSystem {
  private persistent let m_set: Bool;
  private persistent let m_kind: Int32;
  private persistent let m_x: Float;
  private persistent let m_y: Float;
  private persistent let m_z: Float;
  // Where the crew stand inside: spots V's own feet stood on in the flat, as the story puts a visitor at a spot made for
  // them. All three lists line up; Count reads the shortest.
  private persistent let m_spotX: array<Float>;
  private persistent let m_spotY: array<Float>;
  private persistent let m_spotZ: array<Float>;
  private persistent let m_stockedAt: Float;    // game seconds of the armoury's last delivery; 0 for none yet
  private persistent let m_movedInTold: Bool;

  // Session only: who is home now, and this visit.
  public let bodies: array<EntityID>;
  public let members: array<Int32>;
  public let greeted: Bool;
  public let guestUntil: Float;    // game seconds: the crew stay out while V has company
  public let guestTold: Bool;
  public let invited: Int32;       // asked by text to meet V there
  public let wasHome: Bool;
  public let nextBanterAt: Float;  // and the next remark between two of them
  public let walkWhyTold: Bool;    // no free spot to walk to, said once a visit
  public let walkTold: Bool;       // and that they are walking about
  public let emptyAsked: Bool;     // moved on the Hub: whoever is home goes (CBHQTick)
  // Somebody put down outside a home too small to put them down in with V there, and the spot inside they walk to once
  // standing (CBHQComeIn, CBHQWalkIn); when the outside is next looked at after finding nowhere (sim time).
  public let comingIds: array<EntityID>;
  public let comingTo: array<Vector4>;
  public let comeInNextAt: Float;

  public static func Get(game: GameInstance) -> ref<CBCrewHQBook> {
    let c = GameInstance.GetScriptableSystemsContainer(game);
    return IsDefined(c) ? c.Get(n"CBCrewHQBook") as CBCrewHQBook : null;
  }

  private func OnRestored(saveVersion: Int32, gameVersion: Int32) -> Void {
    let n = Min(Min(ArraySize(this.m_spotX), ArraySize(this.m_spotY)), ArraySize(this.m_spotZ));
    ArrayResize(this.m_spotX, n);
    ArrayResize(this.m_spotY, n);
    ArrayResize(this.m_spotZ, n);
    this.Forget();
    this.guestUntil = 0.0;
    this.invited = 0;
  }

  // The session's side: nobody home, nothing said this visit.
  public func Forget() -> Void {
    ArrayClear(this.bodies);
    ArrayClear(this.members);
    ArrayClear(this.comingIds);
    ArrayClear(this.comingTo);
    this.comeInNextAt = 0.0;
    this.greeted = false;
    this.guestTold = false;
    this.wasHome = false;
    this.walkWhyTold = false;
    this.walkTold = false;
    this.emptyAsked = false;
  }

  public func IsSet() -> Bool { return this.m_set; }
  public func Kind() -> Int32 { return this.m_kind; }
  public func At() -> Vector4 { return new Vector4(this.m_x, this.m_y, this.m_z, 1.0); }

  // A new home for the crew: the spots of the last one mean nothing here.
  public func SetHome(at: Vector4, kind: Int32) -> Void {
    this.m_set = true;
    this.m_kind = kind;
    this.m_x = at.X;
    this.m_y = at.Y;
    this.m_z = at.Z;
    ArrayClear(this.m_spotX);
    ArrayClear(this.m_spotY);
    ArrayClear(this.m_spotZ);
    this.m_movedInTold = false;
  }

  public func SpotCount() -> Int32 { return Min(Min(ArraySize(this.m_spotX), ArraySize(this.m_spotY)), ArraySize(this.m_spotZ)); }
  public func SpotAt(i: Int32) -> Vector4 { return new Vector4(this.m_spotX[i], this.m_spotY[i], this.m_spotZ[i], 1.0); }

  // A spot V stood on, kept when it is far enough from the rest and there is room.
  public func LearnSpot(at: Vector4) -> Bool {
    let n = this.SpotCount();
    if n >= CBConfig.HQSpotsMax() {
      return false;
    }
    let i = 0;
    while i < n {
      if Vector4.Distance(at, this.SpotAt(i)) < CBConfig.HQSpotSpacing() {
        return false;
      }
      i += 1;
    }
    ArrayResize(this.m_spotX, n);
    ArrayResize(this.m_spotY, n);
    ArrayResize(this.m_spotZ, n);
    ArrayPush(this.m_spotX, at.X);
    ArrayPush(this.m_spotY, at.Y);
    ArrayPush(this.m_spotZ, at.Z);
    return true;
  }

  public func StockedAt() -> Float { return this.m_stockedAt; }
  public func SetStockedAt(t: Float) -> Void { this.m_stockedAt = t; }
  public func MovedInTold() -> Bool { return this.m_movedInTold; }
  public func SetMovedInTold() -> Void { this.m_movedInTold = true; }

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
    return id > 0 && ArrayContains(this.members, id);
  }

  public func Placed(body: EntityID, id: Int32) -> Void {
    ArrayPush(this.bodies, body);
    ArrayPush(this.members, id);
  }

  public func DropAt(i: Int32) -> Void {
    if i >= 0 && i < Min(ArraySize(this.bodies), ArraySize(this.members)) {
      ArrayErase(this.bodies, i);
      ArrayErase(this.members, i);
    }
  }

  // Start over (Core/CyberbaneSystem.reds, HardReset).
  public func Clear() -> Void {
    this.m_set = false;
    this.m_kind = 0;
    ArrayClear(this.m_spotX);
    ArrayClear(this.m_spotY);
    ArrayClear(this.m_spotZ);
    this.m_stockedAt = 0.0;
    this.m_movedInTold = false;
    this.Forget();
    this.guestUntil = 0.0;
    this.invited = 0;
  }
}

// A crew member at home looked up at V this long ago (real seconds), so the glance is not every tick.
@addField(ScriptedPuppet)
public let cbHomeGlanceAt: Float;
// Walking about at home: on the way to cbHomeDest since cbHomeWalkSince, or standing until cbHomeNextWalk (real seconds).
@addField(ScriptedPuppet)
public let cbHomeWalking: Bool;
@addField(ScriptedPuppet)
public let cbHomeDest: Vector4;
@addField(ScriptedPuppet)
public let cbHomeWalkSince: Float;
@addField(ScriptedPuppet)
public let cbHomeNextWalk: Float;

// ---- Which home ------------------------------------------------------------------------------------------------------

// The stronghold's home in the home book, or -1: not bought, not picked, or a home V has since forgotten.
public func CBHQHome(game: GameInstance) -> Int32 {
  let sb = CBCrewHQBook.Get(game);
  let homes = CBHomeBook.Get(game);
  if !IsDefined(sb) || !IsDefined(homes) || !sb.IsSet() || !CBCrewHas(game, CBUpgradeSafehouse()) {
    return -1;
  }
  return homes.HomeAt(sb.At());
}

public func CBHQOn(game: GameInstance) -> Bool {
  return CBMyCrewOn() && CBHQHome(game) >= 0;
}

// V is on the stronghold's ground: in its building, its lobby or its car park.
public func CBAtHQ(game: GameInstance) -> Bool {
  let homes = CBHomeBook.Get(game);
  let k = CBHQHome(game);
  return k >= 0 && IsDefined(homes) && homes.HereIndex() == k;
}

// V is inside the stronghold's flat: for one of V's apartments the game names, the game says so; for a home known from
// its bed or a mark, V is in its building on the floor it was learned on.
public func CBInHQFlat(game: GameInstance) -> Bool {
  let homes = CBHomeBook.Get(game);
  let sb = CBCrewHQBook.Get(game);
  let player = GetPlayer(game);
  let k = CBHQHome(game);
  if k < 0 || !IsDefined(homes) || !IsDefined(sb) || !IsDefined(player) || homes.HereIndex() != k {
    return false;
  }
  if homes.KindAt(k) > 0 {
    return homes.InFlatIndex() == k;
  }
  return AbsF(player.GetWorldPosition().Z - sb.At().Z) <= CBConfig.HQFloorTolerance();
}

// What a home is called on the Hub: the apartment's own name, else the fast travel terminal it is by.
public func CBHomeName(game: GameInstance, i: Int32) -> String {
  let homes = CBHomeBook.Get(game);
  let kind = IsDefined(homes) ? homes.KindAt(i) : 0;
  if kind == 1 { return CBT(n"Cyberbane-Stronghold-HomeH10"); }
  if kind == 2 { return CBT(n"Cyberbane-Stronghold-HomeJapantown"); }
  if kind == 3 { return CBT(n"Cyberbane-Stronghold-HomeNorthside"); }
  if kind == 4 { return CBT(n"Cyberbane-Stronghold-HomeGlen"); }
  if kind == 5 { return CBT(n"Cyberbane-Stronghold-HomeCorpoPlaza"); }
  if kind == 6 { return CBT(n"Cyberbane-Stronghold-HomeDogtown"); }
  let by = IsDefined(homes) ? homes.NameAt(i) : "";
  return StrLen(by) > 0 ? CBTf(n"Cyberbane-Stronghold-HomeBy", [by]) : CBTf(n"Cyberbane-Stronghold-HomeOther", [s"\(i + 1)"]);
}

// Picked on the Hub (UI/Hud.reds): bought from the fund the first time, moved for nothing after. "" when done, otherwise
// why not.
public func CBHQPick(sys: ref<CyberbaneSystem>, game: GameInstance, home: Int32) -> String {
  let homes = CBHomeBook.Get(game);
  let sb = CBCrewHQBook.Get(game);
  if !IsDefined(homes) || !IsDefined(sb) || home < 0 || home >= homes.Count() {
    return CBT(n"Cyberbane-Stronghold-NoSuchHome");
  }
  if CBHQHome(game) == home {
    return CBT(n"Cyberbane-Stronghold-AlreadyThere");
  }
  if !CBCrewHas(game, CBUpgradeSafehouse()) {
    let why = CBCrewBuyUpgrade(sys, game, CBUpgradeSafehouse());
    if StrLen(why) > 0 {
      return why;
    }
  }
  // The crew at the old place go on the next tick, out of V's sight, and the new one starts empty: this is a click in a
  // paused menu, where nobody is taken out of the world.
  sb.emptyAsked = true;
  sb.SetHome(homes.At(home), homes.KindAt(home));
  CBLog.Info(n"Crew", s"The stronghold is home \(home + 1) now (kind \(homes.KindAt(home))).");
  let book = CBCrewBook.Get(game);
  let first = IsDefined(book) ? CBHQSpeaker(book) : null;
  if IsDefined(first) && CBMessagesOn() {
    CBCrewText(sys, game, first, CBTf(n"Cyberbane-Stronghold-MovingIn", [CBHomeName(game, home)]));
  }
  return "";
}

// Whoever speaks for the crew about the place: the most loyal.
func CBHQSpeaker(book: ref<CBCrewBook>) -> ref<CBCrewMember> {
  let best: ref<CBCrewMember>;
  let i = 0;
  while i < book.Count() {
    let m = book.At(i);
    if IsDefined(m) && (!IsDefined(best) || m.loyalty > best.loyalty) {
      best = m;
    }
    i += 1;
  }
  return best;
}

// ---- Who is home -----------------------------------------------------------------------------------------------------

// Home now, so not to be called on their own until they have gone (CBCrewReady).
public func CBCrewAtHQ(game: GameInstance, id: Int32) -> Bool {
  let sb = CBCrewHQBook.Get(game);
  return IsDefined(sb) && sb.HasMember(id);
}

public func CBHQMemberOfBody(game: GameInstance, body: EntityID) -> Int32 {
  let sb = CBCrewHQBook.Get(game);
  return IsDefined(sb) ? sb.MemberOfBody(body) : 0;
}

// Off the roster (CBHeartMemberLeaves): no longer asked over, and gone from home out of V's sight.
public func CBHQMemberLeaves(game: GameInstance, id: Int32) -> Void {
  let hq = CBCrewHQBook.Get(game);
  if !IsDefined(hq) {
    return;
  }
  if hq.invited == id {
    hq.invited = 0;
  }
  let i = Min(ArraySize(hq.bodies), ArraySize(hq.members)) - 1;
  while i >= 0 {
    if hq.members[i] == id {
      let des = GameInstance.GetDynamicEntitySystem();
      if IsDefined(des) && !CBRemoveOne(game, des, hq.bodies[i], CBAnyCrewSeated(game, des), true) {
        des.UnassignTag(hq.bodies[i], n"CB_Home");
        des.AssignTag(hq.bodies[i], n"CB_Orphan");
      }
      hq.DropAt(i);
    }
    i -= 1;
  }
}

// Everybody home goes, out of V's sight, as every going home.
func CBHQEmpty(game: GameInstance, sb: ref<CBCrewHQBook>) -> Void {
  if ArraySize(sb.bodies) > 0 {
    CBDeleteTaggedSafe(game, n"CB_Home", false, true);
  }
  ArrayClear(sb.bodies);
  ArrayClear(sb.members);
  sb.greeted = false;
}

// Who can be home: on the roster, not out with V, not away, sparring, on watch or on a corner. The hurt too: home is
// where they heal.
func CBHQCanBeHome(game: GameInstance, book: ref<CBCrewBook>, m: ref<CBCrewMember>, now: Float) -> Bool {
  return IsDefined(m) && !book.IsOut(m.id) && !CBCrewAway(game, m.id, now) && !CBCrewSparring(game, m.id)
      && !CBGuardPosted(game, m.id) && !CBCrewLoitering(game, m.id);
}

// Who comes home first: the one V asked to meet there, the hurt (they have nowhere else to be), then the most loyal.
func CBHQOrder(game: GameInstance, book: ref<CBCrewBook>, sb: ref<CBCrewHQBook>, now: Float) -> array<ref<CBCrewMember>> {
  let out: array<ref<CBCrewMember>>;
  let asked = book.Find(sb.invited);
  if CBHQCanBeHome(game, book, asked, now) {
    ArrayPush(out, asked);
  }
  let i = 0;
  while i < book.Count() {
    let m = book.At(i);
    i += 1;
    if CBHQCanBeHome(game, book, m, now) && m != asked {
      let score = m.loyalty + (CBCrewHurt(m, now) ? 200 : 0);
      let k = 0;
      while k < ArraySize(out) && (out[k] == asked || out[k].loyalty + (CBCrewHurt(out[k], now) ? 200 : 0) >= score) {
        k += 1;
      }
      ArrayInsert(out, k, m);
    }
  }
  return out;
}

// On the crew's tick: home ground at the stronghold has the crew in it; anywhere else they go.
public func CBHQTick(sys: ref<CyberbaneSystem>, game: GameInstance) -> Void {
  let sb = CBCrewHQBook.Get(game);
  let book = CBCrewBook.Get(game);
  let player = GetPlayer(game);
  let des = GameInstance.GetDynamicEntitySystem();
  if !IsDefined(sb) || !IsDefined(book) || !IsDefined(player) || !IsDefined(des) {
    return;
  }
  if sb.emptyAsked && CBWorldStable(game) {
    sb.emptyAsked = false;
    CBHQEmpty(game, sb);
  }
  // Bodies the world no longer has.
  let b = Min(ArraySize(sb.bodies), ArraySize(sb.members)) - 1;
  while b >= 0 {
    if CBPlacedBodyGone(game, des, sb.bodies[b]) {
      sb.DropAt(b);
    }
    b -= 1;
  }
  let now = CBGameSeconds(game);
  // Somebody sent off since they came home (training, a job, a war, taken) goes, out of V's sight: they walked about the
  // flat for the whole job.
  let leaving: array<Int32>;
  for id in sb.members {
    let mh = book.Find(id);
    if !IsDefined(mh) || CBCrewAway(game, id, now) || book.IsOut(id) || CBGuardPosted(game, id) || CBCrewLoitering(game, id) || CBCrewSparring(game, id) {
      ArrayPush(leaving, id);
    }
  }
  for id in leaving {
    CBHQMemberLeaves(game, id);
  }
  let here = CBHQOn(game) && CBAtHQ(game);
  if !here {
    if sb.wasHome {
      CBHQEmpty(game, sb);
      sb.Forget();
    }
    return;
  }
  // Just come home: a moment before anybody gets up or says anything.
  if !sb.wasHome {
    sb.nextBanterAt = CBSoundNow(game) + CBConfig.HQBanterGapMin() * 0.5;
  }
  sb.wasHome = true;
  CBCrewPartyTick(sys, game);   // a win owed a party
  let inFlat = CBInHQFlat(game);
  // The spots, from V's own feet.
  if inFlat && !IsDefined(player.GetMountedVehicle()) && !player.IsInCombat() && sys.GetTickCount() % 2 == 0 {
    let under: Vector4;
    if CBNavPointUnder(game, player.GetWorldPosition(), under) && sb.LearnSpot(under) {
      CBLog.Info(n"Crew", s"A spot in the stronghold learned where V stood (\(sb.SpotCount()) known).");
    }
  }
  // Company from the story: the crew clear out and stay out while it lasts.
  if inFlat && CBHQGuestCheck(sys, game, sb, now) {
    return;
  }
  if now < sb.guestUntil {
    return;
  }
  // A fight at home is the crew's fight; nobody new comes in during one, or while the story has V.
  if player.IsInCombat() || !CBWorldStable(game) || sys.GetStoryHold() != CBStoryNone() || CBPlayerInScene(game) {
    return;
  }
  CBHQGreet(sys, game, sb, book);
  CBHQLife(sys, game, sb, book, inFlat);
  let want = Min(CBConfig.HQCrewMax(), book.Count());
  if ArraySize(sb.bodies) >= want {
    return;
  }
  let order = CBHQOrder(game, book, sb, now);
  for m in order {
    if !sb.HasMember(m.id) {
      // The second one home keeps the first company, the two of them facing each other as if mid-conversation; anybody
      // else has a spot of their own.
      let first = ArraySize(sb.bodies) == 1 ? GameInstance.FindEntityByID(game, sb.bodies[0]) as ScriptedPuppet : null;
      // Beside the first or, where there is no room by them past the floor round V, a spot of their own: the second
      // one home was otherwise never placed in a small home, and nobody after them either.
      let placed = (IsDefined(first) && CBNpcSafe(sys, first) && CBStillStanding(first) && CBHQPlaceBeside(sys, game, sb, m, first))
        || CBHQPlaceOne(sys, game, sb, m);
      if placed {
        CBLog.Info(n"Crew", s"One of the crew is home at the stronghold (\(ArraySize(sb.bodies)) there, V \(inFlat ? "inside" : "on the way in")).");
      }
      return;   // one a tick, placed or not
    }
  }
}

// The middle of the home as V's feet know it: where the home was learned, and every spot V has stood on inside.
func CBHQCentre(game: GameInstance, sb: ref<CBCrewHQBook>) -> Vector4 {
  let homes = CBHomeBook.Get(game);
  let k = CBHQHome(game);
  let seed = IsDefined(homes) && k >= 0 ? homes.At(k) : sb.At();
  let x = seed.X;
  let y = seed.Y;
  let z = seed.Z;
  let n = sb.SpotCount();
  let i = 0;
  while i < n {
    let s = sb.SpotAt(i);
    x += s.X;
    y += s.Y;
    z += s.Z;
    i += 1;
  }
  let d = Cast<Float>(n + 1);
  return new Vector4(x / d, y / d, z / d, 1.0);
}

// Whether nothing solid stands between two points at chest height: the same room.
func CBHQSameRoom(game: GameInstance, a: Vector4, b: Vector4) -> Bool {
  let sqs = GameInstance.GetSpatialQueriesSystem(game);
  if !IsDefined(sqs) {
    return false;
  }
  let res: TraceResult;
  return !sqs.SyncRaycastByCollisionGroup(new Vector4(a.X, a.Y, a.Z + 1.0, 1.0), new Vector4(b.X, b.Y, b.Z + 1.0, 1.0), n"Static", res);
}

// One of them put down inside, before V walks in when V's on the way: at a spot V has stood on, else where the home was
// learned or a step from it in the same room, out of V's sight, facing into the room.
func CBHQPlaceOne(sys: ref<CyberbaneSystem>, game: GameInstance, sb: ref<CBCrewHQBook>, m: ref<CBCrewMember>) -> Bool {
  let player = GetPlayer(game);
  let des = GameInstance.GetDynamicEntitySystem();
  let homes = CBHomeBook.Get(game);
  let k = CBHQHome(game);
  let record = CBHQRecord(sys, m);
  if !IsDefined(player) || !IsDefined(des) || !IsDefined(homes) || k < 0 || !TDBID.IsValid(record) || CBSpawnRoom(game) <= 0 {
    return false;
  }
  let standing = CBHQStanding(sys, game, sb);
  let seed = homes.At(k);
  let centre = CBHQCentre(game, sb);
  let candidates: array<Vector4>;
  let n = sb.SpotCount();
  let start = n > 0 ? RandRange(0, n) : 0;
  let i = 0;
  while i < n {
    ArrayPush(candidates, sb.SpotAt((start + i) % n));
    i += 1;
  }
  ArrayPush(candidates, seed);
  let r = 1;
  while r <= 2 {
    let a = 0;
    while a < 8 {
      let ang = Cast<Float>(a) * 0.785398;
      let c = new Vector4(seed.X + CosF(ang) * 1.6 * Cast<Float>(r), seed.Y + SinF(ang) * 1.6 * Cast<Float>(r), seed.Z, 1.0);
      if CBHQSameRoom(game, seed, c) {
        ArrayPush(candidates, c);
      }
      a += 1;
    }
    r += 1;
  }
  let ppos = player.GetWorldPosition();
  let fwd = player.GetWorldForward();
  for c in candidates {
    let p: Vector4;
    if CBNavPointUnder(game, c, p) && CBHQSpotFree(p, standing) && CBPointHiddenFrom(game, ppos, fwd, p) {
      let toward = new Vector4(centre.X - p.X, centre.Y - p.Y, 0.0, 0.0);
      let dir = Vector4.Length(toward) > 0.8 ? Vector4.Normalize(toward) : new Vector4(CosF(RandRangeF(0.0, 6.28)), SinF(RandRangeF(0.0, 6.28)), 0.0, 0.0);
      let made: EntityID;
      if CBCreateSpawn(des, record, m.look, p, Quaternion.BuildFromDirectionVector(dir), n"CB_Home", made) {
        sb.Placed(made, m.id);
        return true;
      }
    }
  }
  return CBHQComeIn(sys, game, sb, m, des, record, candidates, standing, ppos, fwd);
}

// A home too small for anybody to be put down inside with V in it: the floor round V (CBSpawnTooNear, 8 m for V's own
// side) covers every spot of a motel room, and nobody ever came home there. They are put down outside instead, out of
// V's sight and past the floor, and walk in to a free spot inside (CBHQWalkIn): on its level first, else by any real
// walk. Looked for again only after a while when there is nowhere.
func CBHQComeIn(sys: ref<CyberbaneSystem>, game: GameInstance, sb: ref<CBCrewHQBook>, m: ref<CBCrewMember>,
                des: ref<DynamicEntitySystem>, record: TweakDBID, candidates: array<Vector4>, standing: array<Vector4>,
                ppos: Vector4, fwd: Vector4) -> Bool {
  let now = CBSimNow(game);
  if now < sb.comeInNextAt {
    return false;
  }
  let dest: Vector4;
  let found = false;
  for c in candidates {
    let under: Vector4;
    if !found && CBNavPointUnder(game, c, under) && CBHQSpotFree(under, standing) {
      dest = under;
      found = true;
    }
  }
  if !found {
    sb.comeInNextAt = now + CBConfig.HQComeInRetry();
    return false;
  }
  let rings = CBConfig.HQComeInRings();
  let pass = 0;
  while pass < 2 {
    let r = 0;
    while r < ArraySize(rings) {
      let far = rings[r];
      let slots = 10 + r * 2;
      r += 1;
      let o = 0;
      while o < slots {
        let ang = Cast<Float>(o) * 6.28318 / Cast<Float>(slots);
        o += 1;
        let snapped: Vector4;
        let outside: Vector4;
        if CBNavSnap(game, dest.X + CosF(ang) * far, dest.Y + SinF(ang) * far, dest.Z, snapped)
           && !CBTooNearFrom(ppos, snapped, true) && CBSettleOnGround(game, snapped, outside)
           && !CBTooNearFrom(ppos, outside, true) && CBPointHiddenFrom(game, ppos, fwd, outside)
           && (pass == 0 ? CBStandsWith(game, outside, dest, CBConfig.GroundMaxDrop()) : CBPointReachable(game, outside, dest)) {
          let made: EntityID;
          let faceIn = Quaternion.BuildFromDirectionVector(new Vector4(-CosF(ang), -SinF(ang), 0.0, 0.0));
          if CBCreateSpawn(des, record, m.look, outside, faceIn, n"CB_Home", made) {
            sb.Placed(made, m.id);
            ArrayPush(sb.comingIds, made);
            ArrayPush(sb.comingTo, dest);
            CBLog.Info(n"Crew", s"No spot inside the stronghold is far enough from V to put anybody down: one of the crew walks in from \(RoundF(Vector4.Distance(outside, dest))) m out.");
            return true;
          }
        }
      }
    }
    pass += 1;
  }
  sb.comeInNextAt = now + CBConfig.HQComeInRetry();
  return false;
}

// Whoever was put down outside walks in to their spot once standing: the walkers' own walk, so it is the one order
// they get, and the walkers take them on from there (CBHQWalkers).
func CBHQWalkIn(sys: ref<CyberbaneSystem>, game: GameInstance, sb: ref<CBCrewHQBook>) -> Void {
  let now = CBSoundNow(game);
  let i = Min(ArraySize(sb.comingIds), ArraySize(sb.comingTo)) - 1;
  while i >= 0 {
    let id = sb.comingIds[i];
    let done = !ArrayContains(sb.bodies, id);   // gone again before they were standing
    if !done {
      let p = GameInstance.FindEntityByID(game, id) as ScriptedPuppet;
      if CBNpcSafe(sys, p) && CBStillStanding(p) {
        CBStreetWalkNear(p, sb.comingTo[i], 0.4);
        p.cbHomeWalking = true;
        p.cbHomeDest = sb.comingTo[i];
        p.cbHomeWalkSince = now;
        done = true;
      }
    }
    if done {
      ArrayErase(sb.comingIds, i);
      ArrayErase(sb.comingTo, i);
    }
    i -= 1;
  }
}

// The second one home, a step in front of the first and facing them, as two people talking stand.
func CBHQPlaceBeside(sys: ref<CyberbaneSystem>, game: GameInstance, sb: ref<CBCrewHQBook>, m: ref<CBCrewMember>,
                     first: ref<ScriptedPuppet>) -> Bool {
  let player = GetPlayer(game);
  let des = GameInstance.GetDynamicEntitySystem();
  let record = CBHQRecord(sys, m);
  if !IsDefined(player) || !IsDefined(des) || !TDBID.IsValid(record) || CBSpawnRoom(game) <= 0 {
    return false;
  }
  let fp = first.GetWorldPosition();
  let ff = Vector4.Normalize2D(first.GetWorldForward());
  let ppos = player.GetWorldPosition();
  let fwd = player.GetWorldForward();
  let turns: array<Float> = [0.0, 0.6, -0.6, 1.2, -1.2];
  for t in turns {
    let dir = new Vector4(ff.X * CosF(t) - ff.Y * SinF(t), ff.X * SinF(t) + ff.Y * CosF(t), 0.0, 0.0);
    let c = new Vector4(fp.X + dir.X * CBConfig.HQPairGap(), fp.Y + dir.Y * CBConfig.HQPairGap(), fp.Z, 1.0);
    let p: Vector4;
    if CBHQSameRoom(game, fp, c) && CBNavPointUnder(game, c, p) && AbsF(p.Z - fp.Z) <= 0.6 && CBPointHiddenFrom(game, ppos, fwd, p) {
      let back = new Vector4(fp.X - p.X, fp.Y - p.Y, 0.0, 0.0);
      let made: EntityID;
      if Vector4.Length(back) > 0.3
         && CBCreateSpawn(des, record, m.look, p, Quaternion.BuildFromDirectionVector(Vector4.Normalize(back)), n"CB_Home", made) {
        sb.Placed(made, m.id);
        return true;
      }
    }
  }
  // Nowhere beside them: a spot of their own.
  return CBHQPlaceOne(sys, game, sb, m);
}

func CBHQRecord(sys: ref<CyberbaneSystem>, m: ref<CBCrewMember>) -> TweakDBID {
  let record = m.record;
  if (!TDBID.IsValid(record) || !CBRecordIsPerson(record)) && NotEquals(m.faction, n"") {
    record = CBGangTemplate(sys, m.faction);
  }
  return record;
}

// Where the ones already home stand.
func CBHQStanding(sys: ref<CyberbaneSystem>, game: GameInstance, sb: ref<CBCrewHQBook>) -> array<Vector4> {
  let out: array<Vector4>;
  for body in sb.bodies {
    let other = GameInstance.FindEntityByID(game, body) as ScriptedPuppet;
    if CBNpcSafe(sys, other) {
      ArrayPush(out, other.GetWorldPosition());
    }
  }
  return out;
}

func CBHQSpotFree(spot: Vector4, standing: array<Vector4>) -> Bool {
  for s in standing {
    if Vector4.Distance(spot, s) < CBConfig.GuardSpacing() {
      return false;
    }
  }
  return true;
}

// ---- Living there ----------------------------------------------------------------------------------------------------

// While V is home with them: they look up when V comes close, one of them now and then gets up and walks to another part
// of the place, and two of them pass a remark between them. One walk order at a time, through the one move order call.
func CBHQLife(sys: ref<CyberbaneSystem>, game: GameInstance, sb: ref<CBCrewHQBook>, book: ref<CBCrewBook>, inFlat: Bool) -> Void {
  let player = GetPlayer(game);
  if !IsDefined(player) || player.IsInCombat() {
    return;
  }
  CBHQWalkers(sys, game, sb);
  if !inFlat {
    return;
  }
  let now = CBSoundNow(game);
  let tick = sys.GetTickCount();
  let ppos = player.GetWorldPosition();
  let talk = sys.GetStreetTalk();
  let talking = IsDefined(talk) && talk.MidExchange();
  let n = Min(ArraySize(sb.bodies), ArraySize(sb.members));
  // A look as V comes near, the game's own glance.
  let i = 0;
  while i < n {
    let p = GameInstance.FindEntityByID(game, sb.bodies[i]) as ScriptedPuppet;
    i += 1;
    if CBNpcSafe(sys, p) && CBStillStanding(p) && Vector4.Distance(p.GetWorldPosition(), ppos) <= CBConfig.HQGlanceRange()
       && now - p.cbHomeGlanceAt >= CBConfig.HQGlanceGap() && CBPersonSeesV(game, p) {
      p.cbHomeGlanceAt = now;
      let reactions = p.GetStimReactionComponent();
      if IsDefined(reactions) {
        reactions.CBGlanceAt(player);
      }
    }
  }
  // A remark between two of them close enough to talk, now and then, never over V's own conversation.
  if now >= sb.nextBanterAt && n >= 2 && !talking {
    sb.nextBanterAt = now + RandRangeF(CBConfig.HQBanterGapMin(), CBConfig.HQBanterGapMax());
    let a = 0;
    while a < n {
      let pa = GameInstance.FindEntityByID(game, sb.bodies[a]) as ScriptedPuppet;
      let b = a + 1;
      while b < n && CBNpcSafe(sys, pa) {
        let pb = GameInstance.FindEntityByID(game, sb.bodies[b]) as ScriptedPuppet;
        let ma = book.Find(sb.members[a]);
        let mb = book.Find(sb.members[b]);
        if CBNpcSafe(sys, pb) && IsDefined(ma) && IsDefined(mb)
           && Vector4.Distance(pa.GetWorldPosition(), pb.GetWorldPosition()) <= CBConfig.HQBanterReach()
           && Vector4.Distance(pa.GetWorldPosition(), ppos) <= CBConfig.HQBanterHear() {
          CBHQBanter(sys, game, ma, mb);
          return;
        }
        b += 1;
      }
      a += 1;
    }
  }
}

// Every one of them up and about: a pause at a spot V has stood on, then a walk to another nobody is at or heading for,
// over and over, already going when V comes in. The one V is offered talk with stops where they are, and walks on a few
// seconds after the talk is over. One walk order at a time, through the one move order call.
func CBHQWalkers(sys: ref<CyberbaneSystem>, game: GameInstance, sb: ref<CBCrewHQBook>) -> Void {
  let player = GetPlayer(game);
  let talk = sys.GetStreetTalk();
  if ArraySize(sb.comingIds) > 0 {
    CBHQWalkIn(sys, game, sb);
  }
  let n = Min(ArraySize(sb.bodies), ArraySize(sb.members));
  if !IsDefined(player) || n == 0 || sb.SpotCount() < 2 {
    return;
  }
  let now = CBSoundNow(game);
  let tick = sys.GetTickCount();
  let ppos = player.GetWorldPosition();
  // Where everybody is, and where the walkers are going, so nobody heads for a spot somebody else has.
  let taken: array<Vector4>;
  let i = 0;
  while i < n {
    let o = GameInstance.FindEntityByID(game, sb.bodies[i]) as ScriptedPuppet;
    i += 1;
    if CBNpcSafe(sys, o) {
      ArrayPush(taken, o.cbHomeWalking ? o.cbHomeDest : o.GetWorldPosition());
    }
  }
  i = 0;
  while i < n {
    let p = GameInstance.FindEntityByID(game, sb.bodies[i]) as ScriptedPuppet;
    i += 1;
    if CBNpcSafe(sys, p) && CBStillStanding(p) {
      let held = p.cbTalkPartner || IsDefined(p.cbTalkHold) || (IsDefined(talk) && talk.Faces(p)) || tick - p.cbTalkHeldTick <= 3;
      if held {
        // Talk on offer, or on: they stop where they are, and walk on once it is over.
        if p.cbHomeWalking {
          CBCancelMove(p);
          p.cbHomeWalking = false;
        }
        p.cbHomeNextWalk = now + CBConfig.HQWalkAfterTalk();
      } else {
        if p.cbHomeWalking {
          if Vector4.Distance(p.GetWorldPosition(), p.cbHomeDest) <= CBConfig.HQWalkArrive() || now - p.cbHomeWalkSince >= CBConfig.HQWalkGiveUp() {
            p.cbHomeWalking = false;
            p.cbHomeNextWalk = now + RandRangeF(CBConfig.HQWalkPauseMin(), CBConfig.HQWalkPauseMax());
          }
        } else {
          if now >= p.cbHomeNextWalk {
            let at = p.GetWorldPosition();
            let s = sb.SpotCount();
            let first = RandRange(0, s);
            let went = false;
            let k = 0;
            while k < s && !went {
              let spot = sb.SpotAt((first + k) % s);
              k += 1;
              if Vector4.Distance(spot, at) >= CBConfig.HQWalkMin() && Vector4.Distance(spot, ppos) > CBConfig.HQWalkKeepFromV()
                 && CBHQClearOfOthers(spot, at, taken) {
                CBStreetWalkNear(p, spot, 0.4);
                p.cbHomeWalking = true;
                p.cbHomeDest = spot;
                p.cbHomeWalkSince = now;
                ArrayPush(taken, spot);
                went = true;
              }
            }
            if !went {
              p.cbHomeNextWalk = now + CBConfig.HQWalkPauseMin();
              if !sb.walkWhyTold {
                sb.walkWhyTold = true;
                CBLog.Info(n"Crew", "One of the crew at home found no free spot to walk to; tries again in a moment.");
              }
            } else {
              if !sb.walkTold {
                sb.walkTold = true;
                CBLog.Info(n"Crew", s"The crew at home are up and walking about (\(sb.SpotCount()) spots).");
              }
            }
          }
        }
      }
    }
  }
}

// Stopped where they stand: talk was offered (Reactions/StreetTalk.reds, Begin). They walk on a while after it ends.
public func CBHQWalkerStop(npc: ref<ScriptedPuppet>) -> Void {
  if !IsDefined(npc) || !npc.cbHomeWalking {
    return;
  }
  CBCancelMove(npc);
  npc.cbHomeWalking = false;
  npc.cbHomeNextWalk = CBSoundNow(npc.GetGame()) + CBConfig.HQWalkAfterTalk();
}

// A spot nobody else at home stands on (the walker's own spot aside).
func CBHQClearOfOthers(spot: Vector4, self: Vector4, standing: array<Vector4>) -> Bool {
  for o in standing {
    if Vector4.Distance(o, self) > 0.5 && Vector4.Distance(spot, o) < CBConfig.HQWalkClearance() {
      return false;
    }
  }
  return true;
}

// Two lines, the second a moment after the first, each by its speaker's name.
func CBHQBanter(sys: ref<CyberbaneSystem>, game: GameInstance, a: ref<CBCrewMember>, b: ref<CBCrewMember>) -> Void {
  let k = RandRange(0, CBConfig.HQBanterCount());
  CBOverheard(game, CBCrewFirst(sys, a), CBT(StringToName("Cyberbane-Stronghold-BanterA" + IntToString(k))));
  let ds = GameInstance.GetDelaySystem(game);
  if IsDefined(ds) {
    let cb = new CBHQBanterReply();
    cb.game = game;
    cb.speaker = CBCrewFirst(sys, b);
    cb.line = CBT(StringToName("Cyberbane-Stronghold-BanterB" + IntToString(k)));
    ds.DelayCallback(cb, CBConfig.HQBanterReplyDelay(), false);
  }
}

public class CBHQBanterReply extends DelayCallback {
  public let game: GameInstance;
  public let speaker: String;
  public let line: String;

  public func Call() -> Void {
    CBOverheard(this.game, this.speaker, this.line);
  }
}

// As they come into the world (Spawn/Spawner.reds): their kit, on V's side, standing where they were put.
public func CBSetUpHome(sys: ref<CyberbaneSystem>, game: GameInstance, puppet: ref<ScriptedPuppet>) -> Void {
  let sb = CBCrewHQBook.Get(game);
  let book = CBCrewBook.Get(game);
  if !IsDefined(puppet) || !IsDefined(sb) || !IsDefined(book) || !CBStillStanding(puppet) {
    return;
  }
  let m = book.Find(sb.MemberOfBody(puppet.GetEntityID()));
  CBDisarmGodMode(game, puppet);
  CBCrewKeepLook(sys, m, puppet);
  if IsDefined(m) {
    CBKitApexSeat(puppet, m.seat);
    CBCrewApplyKit(sys, game, puppet, m);
  }
  CBCrewFriendlyToV(game, puppet);
  CBWakeStep(puppet);
}

// Down at home: hurt, not lost (from the death handler).
public func CBHomeBodyDied(sys: ref<CyberbaneSystem>, game: GameInstance, puppet: ref<ScriptedPuppet>) -> Bool {
  let sb = CBCrewHQBook.Get(game);
  let book = CBCrewBook.Get(game);
  if !IsDefined(sb) || !IsDefined(book) || !IsDefined(puppet) {
    return false;
  }
  let id = sb.MemberOfBody(puppet.GetEntityID());
  let m = book.Find(id);
  if !IsDefined(m) {
    return false;
  }
  let i = 0;
  while i < ArraySize(sb.bodies) {
    if Equals(sb.bodies[i], puppet.GetEntityID()) {
      sb.DropAt(i);
      break;
    }
    i += 1;
  }
  m.hurtUntil = CBGameSeconds(game) + CBConfig.MyCrewHurtDays() * CBCrewHomeHealFactor(game) * CBConfig.SecondsPerDay();
  CBCrewText(sys, game, m, CBT(n"Cyberbane-Stronghold-HurtAtHome"));
  CBLog.Info(n"Crew", "One of the crew went down at the stronghold: hurt, not lost.");
  return true;
}

// ---- Coming home -----------------------------------------------------------------------------------------------------

// Once a visit, the first of them V comes close to says hello: in their own voice when their voice has a welcome back,
// in words that know what V has been through.
func CBHQGreet(sys: ref<CyberbaneSystem>, game: GameInstance, sb: ref<CBCrewHQBook>, book: ref<CBCrewBook>) -> Void {
  let player = GetPlayer(game);
  if sb.greeted || !IsDefined(player) {
    return;
  }
  let ppos = player.GetWorldPosition();
  let i = 0;
  while i < Min(ArraySize(sb.bodies), ArraySize(sb.members)) {
    let p = GameInstance.FindEntityByID(game, sb.bodies[i]) as ScriptedPuppet;
    let m = book.Find(sb.members[i]);
    i += 1;
    if CBNpcSafe(sys, p) && CBStillStanding(p) && IsDefined(m)
       && Vector4.Distance(p.GetWorldPosition(), ppos) <= CBConfig.HQGreetRange() && CBPersonSeesV(game, p) {
      sb.greeted = true;
      CBSayVoiced(sys, p, n"return_answer");
      CBOverheard(game, CBCrewFirst(sys, m), CBHQHello(sys, game, sb, book, m), true);
      sb.SetMovedInTold();
      return;
    }
  }
}

// Can V and this person see each other: nothing solid between their eyes.
func CBPersonSeesV(game: GameInstance, p: ref<ScriptedPuppet>) -> Bool {
  let player = GetPlayer(game);
  let sqs = GameInstance.GetSpatialQueriesSystem(game);
  if !IsDefined(player) || !IsDefined(sqs) || !IsDefined(p) {
    return false;
  }
  let a = player.GetWorldPosition();
  let b = p.GetWorldPosition();
  let res: TraceResult;
  return !sqs.SyncRaycastByCollisionGroup(new Vector4(a.X, a.Y, a.Z + 1.6, 1.0), new Vector4(b.X, b.Y, b.Z + 1.6, 1.0), n"Static", res);
}

// The hello: the first time in a new place, the morning after, hurt, asked over, the cut owed, the hour, or as they are.
func CBHQHello(sys: ref<CyberbaneSystem>, game: GameInstance, sb: ref<CBCrewHQBook>, book: ref<CBCrewBook>,
               m: ref<CBCrewMember>) -> String {
  let now = CBGameSeconds(game);
  if !sb.MovedInTold() {
    return CBLineOf([CBT(n"Cyberbane-Stronghold-HelloFirst1"), CBT(n"Cyberbane-Stronghold-HelloFirst2"), CBT(n"Cyberbane-Stronghold-HelloFirst3")]);
  }
  if CBCrewHurt(m, now) {
    return CBLineOf([CBT(n"Cyberbane-Stronghold-HelloHurt1"), CBT(n"Cyberbane-Stronghold-HelloHurt2"), CBT(n"Cyberbane-Stronghold-HelloHurt3")]);
  }
  if sb.invited == m.id {
    sb.invited = 0;
    return CBLineOf([CBT(n"Cyberbane-Stronghold-HelloInvited1"), CBT(n"Cyberbane-Stronghold-HelloInvited2")]);
  }
  if book.CutOwed() > 0 {
    return CBT(n"Cyberbane-Stronghold-HelloCut");
  }
  let hour = CBGameHourOfDay(game);
  if hour >= 23.0 || hour < 5.0 {
    return CBLineOf([CBT(n"Cyberbane-Stronghold-HelloLate1"), CBT(n"Cyberbane-Stronghold-HelloLate2"), CBT(n"Cyberbane-Stronghold-HelloLate3")]);
  }
  if hour >= 5.0 && hour < 11.0 {
    return CBLineOf([CBT(n"Cyberbane-Stronghold-HelloMorning1"), CBT(n"Cyberbane-Stronghold-HelloMorning2")]);
  }
  let t = CBCrewTemper(m);
  if t == CBTemperHothead() { return CBLineOf([CBT(n"Cyberbane-Stronghold-HelloHothead1"), CBT(n"Cyberbane-Stronghold-HelloHothead2")]); }
  if t == CBTemperCareful() { return CBLineOf([CBT(n"Cyberbane-Stronghold-HelloCareful1"), CBT(n"Cyberbane-Stronghold-HelloCareful2")]); }
  if t == CBTemperOldGang() { return CBLineOf([CBT(n"Cyberbane-Stronghold-HelloOldGang1"), CBT(n"Cyberbane-Stronghold-HelloOldGang2")]); }
  return CBLineOf([CBT(n"Cyberbane-Stronghold-HelloMoney1"), CBT(n"Cyberbane-Stronghold-HelloMoney2")]);
}

// ---- Company ---------------------------------------------------------------------------------------------------------

// Somebody from the story in the flat with V (a partner come to stay, a friend over), or a scene playing there: the crew
// say they will give V some time, go once V cannot see them, and stay out while it lasts. True while it holds.
func CBHQGuestCheck(sys: ref<CyberbaneSystem>, game: GameInstance, sb: ref<CBCrewHQBook>, now: Float) -> Bool {
  let guest = "";
  let found = false;
  if sys.GetTickCount() % 3 == 0 {
    found = CBHQGuestNear(sys, game, guest);
  }
  let scene = CBPlayerInScene(game) || sys.GetStoryHold() == CBStoryScene() || sys.GetStoryHold() == CBStoryCompanion();
  if !found && !scene {
    return now < sb.guestUntil;
  }
  sb.guestUntil = now + CBConfig.HQGuestHours() * CBConfig.SecondsPerHour();
  let book = CBCrewBook.Get(game);
  if !sb.guestTold && IsDefined(book) && book.Count() > 0 {
    sb.guestTold = true;
    // The one nearest V says it if any are home, out loud; otherwise the most loyal texts it.
    let near: ref<ScriptedPuppet>;
    let nearM: ref<CBCrewMember>;
    let player = GetPlayer(game);
    let best = 1000.0;
    let i = 0;
    while IsDefined(player) && i < Min(ArraySize(sb.bodies), ArraySize(sb.members)) {
      let p = GameInstance.FindEntityByID(game, sb.bodies[i]) as ScriptedPuppet;
      if CBNpcSafe(sys, p) && CBStillStanding(p) {
        let d = Vector4.Distance(p.GetWorldPosition(), player.GetWorldPosition());
        if d < best {
          best = d;
          near = p;
          nearM = book.Find(sb.members[i]);
        }
      }
      i += 1;
    }
    let line = StrLen(guest) > 0
      ? CBLineOf([CBTf(n"Cyberbane-Stronghold-GuestNamed1", [guest]), CBTf(n"Cyberbane-Stronghold-GuestNamed2", [guest]),
                  CBTf(n"Cyberbane-Stronghold-GuestNamed3", [guest])])
      : CBLineOf([CBT(n"Cyberbane-Stronghold-Guest1"), CBT(n"Cyberbane-Stronghold-Guest2"), CBT(n"Cyberbane-Stronghold-Guest3")]);
    if IsDefined(near) && IsDefined(nearM) && best <= 20.0 && !scene {
      CBOverheard(game, CBCrewFirst(sys, nearM), line, true);
    } else {
      if CBMessagesOn() {
        CBCrewText(sys, game, CBHQSpeaker(book), StrLen(guest) > 0 ? CBTf(n"Cyberbane-Stronghold-GuestText", [guest])
                                                                          : CBT(n"Cyberbane-Stronghold-GuestTextNoName"));
      }
    }
    CBLog.Info(n"Crew", "Company at the stronghold: the crew give V some time.");
  }
  if ArraySize(sb.bodies) > 0 {
    CBHQEmpty(game, sb);
  }
  return true;
}

// Somebody of the story's (not Cyberbane's, not a crowd) in the flat with V, in sight: a neighbour behind a wall is not
// company. `name` gets the name the game gives them, when it gives one.
func CBHQGuestNear(sys: ref<CyberbaneSystem>, game: GameInstance, out name: String) -> Bool {
  let player = GetPlayer(game);
  let reg = sys.GetRegistry();
  let des = GameInstance.GetDynamicEntitySystem();
  if !IsDefined(player) || !IsDefined(reg) || !IsDefined(des) {
    return false;
  }
  let ppos = player.GetWorldPosition();
  for p in reg.GetAll() {
    if CBNpcSafe(sys, p) && Vector4.Distance(p.GetWorldPosition(), ppos) <= CBConfig.HQGuestRadius() && !p.IsDead()
       && !des.IsTagged(p.GetEntityID(), n"Cyberbane") && !des.IsTagged(p.GetEntityID(), n"AMM_NPC")
       && AbsF(p.GetWorldPosition().Z - ppos.Z) <= CBConfig.HQFloorTolerance()
       && (p.IsQuest() || CBRecordIsUniqueCharacter(p.GetRecordID())) && CBPersonSeesV(game, p) {
      let rec = TweakDBInterface.GetCharacterRecord(p.GetRecordID());
      name = IsDefined(rec) ? GetLocalizedTextByKey(rec.DisplayName()) : "";
      return true;
    }
  }
  return false;
}

// ---- The armoury's crates ------------------------------------------------------------------------------------------

// The quality the crates come in: the best V can find at V's level, the game's own MaxQuality on V.
func CBArmouryQuality(game: GameInstance) -> Int32 {
  let player = GetPlayer(game);
  let stats = GameInstance.GetStatsSystem(game);
  if !IsDefined(player) || !IsDefined(stats) {
    return 1;
  }
  return Clamp(FloorF(stats.GetStatValue(Cast<StatsObjectID>(player.GetEntityID()), gamedataStatType.MaxQuality)), 0, 4);
}

func CBQualityName(q: Int32) -> CName {
  if q <= 0 { return n"Common"; }
  if q == 1 { return n"Uncommon"; }
  if q == 2 { return n"Rare"; }
  if q == 3 { return n"Epic"; }
  return n"Legendary";
}

// The guns the crates hold, one of each kind the crew can carry, none iconic.
func CBArmouryGuns() -> array<TweakDBID> {
  let out: array<TweakDBID>;
  ArrayPush(out, t"Items.Preset_Unity_Default");
  ArrayPush(out, t"Items.Preset_Lexington_Default");
  ArrayPush(out, t"Items.Preset_Ajax_Default");
  ArrayPush(out, t"Items.Preset_Copperhead_Default");
  ArrayPush(out, t"Items.Preset_Saratoga_Default");
  ArrayPush(out, t"Items.Preset_Carnage_Default");
  ArrayPush(out, t"Items.Preset_Igla_Default");
  ArrayPush(out, t"Items.Preset_Achilles_Default");
  ArrayPush(out, t"Items.Preset_Kenshin_Default");
  ArrayPush(out, t"Items.Preset_Katana_Default");
  return out;
}

// The chrome, by the name the game builds its quality records from (Items.<name><Quality>).
func CBArmouryChromeNames() -> array<String> {
  let out: array<String>;
  ArrayPush(out, "AdvancedBoringPlating");
  ArrayPush(out, "AdvancedDenseMarrow");
  ArrayPush(out, "AdvancedKerenzikov");
  ArrayPush(out, "AdvancedReinforcedMuscles");
  ArrayPush(out, "AdvancedSecondHeart");
  ArrayPush(out, "AdvancedBioConductors");
  ArrayPush(out, "AdvancedMantisBlades");
  ArrayPush(out, "AdvancedPainDistributor");
  return out;
}

// A piece of chrome at the best quality the game makes it in at or below `q`; none when it only comes better (Second
// Heart starts at Epic).
func CBArmouryChromeRecord(name: String, q: Int32) -> TweakDBID {
  let d = q;
  while d >= 0 {
    let rec = TDBID.Create("Items." + name + NameToString(CBQualityName(d)));
    if CBLootValid(rec) {
      return rec;
    }
    d -= 1;
  }
  return TDBID.None();
}

// At a stash V opened (Reactions/CrewHome.reds): the stronghold's, or any of V's homes' until there is a stronghold.
// A delivery is waiting when the armoury is bought and none came in the last week.
public func CBArmoryStockAt(sys: ref<CyberbaneSystem>, game: GameInstance, stash: wref<GameObject>) -> Void {
  let sb = CBCrewHQBook.Get(game);
  let homes = CBHomeBook.Get(game);
  let ts = GameInstance.GetTransactionSystem(game);
  let stats = GameInstance.GetStatsSystem(game);
  let player = GetPlayer(game);
  if !IsDefined(sb) || !IsDefined(homes) || !IsDefined(ts) || !IsDefined(stats) || !IsDefined(player) || !IsDefined(stash)
     || !CBMyCrewOn() || !CBCrewHas(game, CBUpgradeArmoury()) {
    return;
  }
  let at = homes.HomeAt(stash.GetWorldPosition());
  let strong = CBHQHome(game);
  if at < 0 || (strong >= 0 && at != strong) {
    return;
  }
  let now = CBGameSeconds(game);
  if sb.StockedAt() > 0.0 && now - sb.StockedAt() < CBConfig.ArmouryRestockDays() * CBConfig.SecondsPerDay() {
    return;
  }
  let q = CBArmouryQuality(game);
  let qName = CBQualityName(q);
  let level = stats.GetStatValue(Cast<StatsObjectID>(player.GetEntityID()), gamedataStatType.PowerLevel);
  let given = 0;
  // Guns: a few of the list, a different few each time.
  let guns = CBArmouryGuns();
  let start = RandRange(0, ArraySize(guns));
  let k = 0;
  while k < ArraySize(guns) && given < CBConfig.ArmouryWeapons() {
    let rec = guns[(start + k) % ArraySize(guns)];
    k += 1;
    if CBLootValid(rec) {
      let item = ItemID.FromTDBID(rec);
      if ts.GiveItem(stash, item, 1) {
        let data = ts.GetItemData(stash, item);
        if IsDefined(data) {
          // As a vendor sets what it sells: V's level, then the quality.
          stats.RemoveAllModifiers(data.GetStatsObjectID(), gamedataStatType.PowerLevel, true);
          stats.AddSavedModifier(data.GetStatsObjectID(), RPGManager.CreateStatModifier(gamedataStatType.PowerLevel, gameStatModifierType.Additive, level));
          RPGManager.ForceItemTier(stash, data, qName);
        }
        given += 1;
      }
    }
  }
  // Chrome: built from the record of the quality, when the game has one.
  let chrome = CBArmouryChromeNames();
  let cStart = RandRange(0, ArraySize(chrome));
  let c = 0;
  let cGiven = 0;
  while c < ArraySize(chrome) && cGiven < CBConfig.ArmouryChrome() {
    let name = chrome[(cStart + c) % ArraySize(chrome)];
    c += 1;
    let rec = CBArmouryChromeRecord(name, q);
    if TDBID.IsValid(rec) && ts.GiveItem(stash, ItemID.FromTDBID(rec), 1) {
      cGiven += 1;
    }
  }
  if given + cGiven == 0 {
    CBLog.Info(n"Crew", "The armoury's crates found nothing of the list in the game's records.");
    return;
  }
  sb.SetStockedAt(now);
  CBLog.Info(n"Crew", s"The armoury filled the stash: \(given) guns and \(cGiven) pieces of chrome at quality \(q) (V's best now).");
  let book = CBCrewBook.Get(game);
  if IsDefined(book) && CBMessagesOn() {
    CBCrewText(sys, game, CBHQSpeaker(book), CBLineOf([CBT(n"Cyberbane-Stronghold-Crates1"), CBT(n"Cyberbane-Stronghold-Crates2")]));
  }
}

// ---- Talking at home -------------------------------------------------------------------------------------------------

public func CBTalkActHomeLife() -> Int32 = 81

// How the place is treating them: who else is around, the armoury, the beds, what they would change. Only at home.
public func CBHQLifeLine(sys: ref<CyberbaneSystem>, game: GameInstance, m: ref<CBCrewMember>) -> String {
  let sb = CBCrewHQBook.Get(game);
  let book = CBCrewBook.Get(game);
  let now = CBGameSeconds(game);
  if CBCrewHurt(m, now) {
    let days = Max(1, CeilF((m.hurtUntil - now) / CBConfig.SecondsPerDay()));
    return CBTf(n"Cyberbane-Stronghold-LifeHurt", [s"\(days)"]);
  }
  let others = IsDefined(sb) ? ArraySize(sb.members) - 1 : 0;
  let parts = "";
  if others > 0 && IsDefined(book) {
    let k = 0;
    while k < ArraySize(sb.members) {
      let o = book.Find(sb.members[k]);
      k += 1;
      if IsDefined(o) && o.id != m.id {
        parts = CBTf(n"Cyberbane-Stronghold-LifeWith", [CBCrewFirst(sys, o)]);
        break;
      }
    }
  } else {
    parts = CBT(n"Cyberbane-Stronghold-LifeQuiet");
  }
  let armoury = CBCrewHas(game, CBUpgradeArmoury()) ? CBT(n"Cyberbane-Stronghold-LifeArmoury") : CBT(n"Cyberbane-Stronghold-LifeNoArmoury");
  let t = CBCrewTemper(m);
  let own = "";
  if t == CBTemperHothead() { own = CBT(n"Cyberbane-Stronghold-LifeHothead"); }
  if t == CBTemperCareful() { own = CBT(n"Cyberbane-Stronghold-LifeCareful"); }
  if t == CBTemperOldGang() { own = CBT(n"Cyberbane-Stronghold-LifeOldGang"); }
  if t == CBTemperMoney() { own = CBT(n"Cyberbane-Stronghold-LifeMoney"); }
  return own + " " + parts + " " + armoury;
}

// Met at the stronghold, asked by text: they head home and are the first one there. "" when they can, otherwise why not.
public func CBHQInvite(sys: ref<CyberbaneSystem>, game: GameInstance, m: ref<CBCrewMember>) -> String {
  let sb = CBCrewHQBook.Get(game);
  let book = CBCrewBook.Get(game);
  if !IsDefined(sb) || !IsDefined(book) || !IsDefined(m) {
    return CBT(n"Cyberbane-Stronghold-NoStronghold");
  }
  if CBHQHome(game) < 0 {
    return CBT(n"Cyberbane-Stronghold-NoStronghold");
  }
  if book.IsOut(m.id) {
    return CBT(n"Cyberbane-Stronghold-InviteWithYou");
  }
  if CBCrewAway(game, m.id, CBGameSeconds(game)) {
    return CBT(n"Cyberbane-Stronghold-InviteAway");
  }
  sb.invited = m.id;
  // Already home with somebody else in their place: the one asked takes the first spot next time round.
  return "";
}
