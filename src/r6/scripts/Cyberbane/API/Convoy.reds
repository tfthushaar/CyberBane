// Cyberbane - Convoys (extension API)
//
// A group of Cyberbane cars that drives a route together instead of straight at V. Add-ons start one through
// CyberbaneAPI; the lead car gets the route and the rest follow it, using the same vehicle orders Arrival.reds uses.

public func CBConvoyPaper() -> Int32 = 0
public func CBConvoyBoarding() -> Int32 = 1
public func CBConvoyDriving() -> Int32 = 2
public func CBConvoyContact() -> Int32 = 3
public func CBConvoyDone() -> Int32 = 4

// How it ended (API level 2, ConvoyOutcome): kept a while after it is off the road.
public func CBConvoyOutcomeRunning() -> Int32 = 0
public func CBConvoyOutcomeArrived() -> Int32 = 1
public func CBConvoyOutcomeBroken() -> Int32 = 2
public func CBConvoyOutcomeGotAway() -> Int32 = 3
public func CBConvoyOutcomeReleased() -> Int32 = 4
public func CBConvoyOutcomeUnknown() -> Int32 = -1

public class CBConvoySpec {
  public let faction: CName;
  public let vehicles: array<TweakDBID>;   // lead first; empty: the faction's own cars (CBArrivalVehicle)
  public let cars: Int32;                  // how many, when vehicles is empty (1 to 4)
  public let crew: array<TweakDBID>;       // people only, cycled over the seats
  public let route: array<Vector4>;        // 2 to 4 points in order; the last is where it is going
  public let startsIn: Float;              // game seconds before it sets off from the first point
  public let speed: Float;                 // metres a second on paper (0: 14)
  public let hostile: Bool;                // its people are hostile to V
  public let rams: Bool;                   // its escorts ram once it comes to a fight
  public let leadFlees: Bool;              // its lead runs for it once it comes to a fight, rather than carry on
  public let friendly: Bool;               // level 3: on V's side; in a fight its escorts stop and defend it
}

public class CBConvoyRun {
  public let handle: Int32;
  public let spec: ref<CBConvoySpec>;
  public let state: Int32;
  public let setOff: Float;
  public let leg: Int32;
  public let placedTick: Int32;
  public let cars: array<EntityID>;
  public let carSeats: array<Int32>;       // seats used, per car
  public let crewIds: array<EntityID>;
  public let crewCar: array<Int32>;
  public let crewSeat: array<CName>;
  public let releasing: Bool;
  public let outcome: Int32;
  // Ticks V has been out of reach of it while it was in a fight.
  public let awayTicks: Int32;
  // Sim seconds, which a time skip does not touch: since V has been waiting at its start, once it was due and before its
  // hour (0: not yet). And its start brought down onto the street there.
  public let heldSince: Float;
  public let earlySince: Float;
  public let settled: Bool;
  // Why its cars could not be put down the last time it tried, in the player's words; "" when nothing has held them.
  public let whyNot: String;

  // How long V has waited at its start since it was due.
  public func Waited(game: GameInstance) -> Float {
    return this.heldSince > 0.0 ? CBSimNow(game) - this.heldSince : 0.0;
  }

  public func Tag() -> CName {
    return StringToName("CB_Convoy" + IntToString(this.handle));
  }
}

public class CBApiConvoys extends ScriptableSystem {
  private let m_runs: array<ref<CBConvoyRun>>;
  private let m_next: Int32;
  private let m_lastWhy: String;
  private let m_doneHandles: array<Int32>;
  private let m_doneOutcomes: array<Int32>;
  private let m_donePlaces: array<Vector4>;   // where each ended, for an add-on reading it after the outcome

  public static func Get(game: GameInstance) -> ref<CBApiConvoys> {
    let c = GameInstance.GetScriptableSystemsContainer(game);
    return IsDefined(c) ? c.Get(n"CBApiConvoys") as CBApiConvoys : null;
  }

  public func LastWhy() -> String { return this.m_lastWhy; }
  public func SetWhy(why: String) -> Void { this.m_lastWhy = why; }

  public func Add(spec: ref<CBConvoySpec>, setOff: Float) -> Int32 {
    this.m_next += 1;
    let run = new CBConvoyRun();
    run.handle = this.m_next;
    run.spec = spec;
    run.state = CBConvoyPaper();
    run.setOff = setOff;
    ArrayPush(this.m_runs, run);
    return run.handle;
  }

  public func Find(handle: Int32) -> ref<CBConvoyRun> {
    for r in this.m_runs {
      if IsDefined(r) && r.handle == handle {
        return r;
      }
    }
    return null;
  }

  public func Runs() -> array<ref<CBConvoyRun>> { return this.m_runs; }

  public func Remove(run: ref<CBConvoyRun>, where: Vector4) -> Void {
    ArrayRemove(this.m_runs, run);
    if IsDefined(run) {
      ArrayPush(this.m_doneHandles, run.handle);
      ArrayPush(this.m_doneOutcomes, run.outcome);
      ArrayPush(this.m_donePlaces, where);
      while ArraySize(this.m_doneHandles) > 32 {
        ArrayErase(this.m_doneHandles, 0);
        ArrayErase(this.m_doneOutcomes, 0);
        ArrayErase(this.m_donePlaces, 0);
      }
    }
  }

  // Where one off the road ended. Read after the outcome (loot dropped where it broke), it used to be nowhere: the
  // world's origin.
  public func DonePlace(handle: Int32, out where: Vector4) -> Bool {
    let i = ArrayFindFirst(this.m_doneHandles, handle);
    if i >= 0 && i < ArraySize(this.m_donePlaces) {
      where = this.m_donePlaces[i];
      return true;
    }
    return false;
  }

  // Running, how it ended, or unknown (a handle from before a load, or never given).
  public func Outcome(handle: Int32) -> Int32 {
    let run = this.Find(handle);
    if IsDefined(run) {
      return run.outcome;
    }
    let i = ArrayFindFirst(this.m_doneHandles, handle);
    return i >= 0 && i < ArraySize(this.m_doneOutcomes) ? this.m_doneOutcomes[i] : CBConvoyOutcomeUnknown();
  }

  // The one a body belongs to, by its convoy tag.
  public func RunOf(des: ref<DynamicEntitySystem>, id: EntityID) -> ref<CBConvoyRun> {
    for r in this.m_runs {
      if IsDefined(r) && des.IsTagged(id, r.Tag()) {
        return r;
      }
    }
    return null;
  }
}

// Where a convoy is on paper: its route walked at its speed since it set off; false once it is past the end.
public func CBConvoyPaperPos(run: ref<CBConvoyRun>, now: Float, out pos: Vector4, out leg: Int32) -> Bool {
  let route = run.spec.route;
  let n = ArraySize(route);
  if n == 0 {
    return false;
  }
  // Speed is metres per real second; `now` and setOff are game seconds.
  let speed = run.spec.speed > 0.0 ? run.spec.speed : 14.0;
  let travelled = MaxF(now - run.setOff, 0.0) / CBGameSecondsPerReal() * speed;
  let i = 0;
  pos = route[0];
  leg = 1;
  while i < n - 1 {
    let seg = Vector4.Distance(route[i], route[i + 1]);
    if travelled <= seg {
      let f = seg > 0.1 ? travelled / seg : 1.0;
      pos = new Vector4(route[i].X + (route[i + 1].X - route[i].X) * f, route[i].Y + (route[i + 1].Y - route[i].Y) * f,
                        route[i].Z + (route[i + 1].Z - route[i].Z) * f, 1.0);
      leg = i + 1;
      return true;
    }
    travelled -= seg;
    i += 1;
  }
  return false;
}

public func CBApiRequestConvoy(game: GameInstance, spec: ref<CBConvoySpec>) -> Int32 {
  let reg = CBApiConvoys.Get(game);
  let rt = CyberbaneRuntime.Get();
  if !IsDefined(reg) || !IsDefined(spec) {
    return 0;
  }
  if !IsDefined(rt) || !rt.IsEnabled() {
    reg.SetWhy("Cyberbane is switched off");
    return 0;
  }
  if ArraySize(spec.route) < 2 || ArraySize(spec.crew) == 0 {
    reg.SetWhy("a convoy needs a route of two points or more, and a crew");
    return 0;
  }
  if NotEquals(spec.faction, n"") && !CBFactionOn(spec.faction) {
    reg.SetWhy("that faction is switched off under Factions");
    return 0;
  }
  let handle = reg.Add(spec, CBGameSeconds(game) + MaxF(spec.startsIn, 0.0));
  CBLog.Info(n"Spawn", s"An add-on's convoy is on its way on paper (handle \(handle)).");
  return handle;
}

// Its cars and crews near where it is on paper, out of V's sight, each car where a car can sit on the road's own level
// (CBCarSpotOn) and clear of the others. False to try again later.
func CBConvoyPlace(sys: ref<CyberbaneSystem>, game: GameInstance, run: ref<CBConvoyRun>, at: Vector4, ahead: Vector4) -> Bool {
  let des = GameInstance.GetDynamicEntitySystem();
  let player = GetPlayer(game);
  if !IsDefined(des) || !IsDefined(player) {
    return false;
  }
  let records: array<TweakDBID>;
  for v in run.spec.vehicles {
    if TDBID.IsValid(v) {
      ArrayPush(records, v);
    }
  }
  if ArraySize(records) == 0 {
    let k = 0;
    while k < Clamp(run.spec.cars, 1, 4) {
      let seats = 0;
      let rec = CBArrivalVehicle(run.spec.faction, CBConfig.CarMaxSeats(), RandRange(0, 4) + k, seats);
      if TDBID.IsValid(rec) && seats > 0 {
        ArrayPush(records, rec);
      }
      k += 1;
    }
  }
  if ArraySize(records) == 0 {
    return false;
  }
  let crewRecs: array<TweakDBID>;
  for c in run.spec.crew {
    if CBApiRecordFit(c) {
      ArrayPush(crewRecs, c);
    }
  }
  let seatsWanted = 0;
  for r in records {
    seatsWanted += CBConvoySeats(r);
  }
  if ArraySize(crewRecs) == 0 {
    return false;
  }
  // V has waited long enough that fewer cars are better than none: the lead always, its escorts as they fit.
  let lean = run.Waited(game) >= CBConfig.ConvoyLeanAfter();
  let room = CBRoomForPlan(game, seatsWanted, "convoy");
  while lean && ArraySize(records) > 1 && seatsWanted > room {
    seatsWanted -= CBConvoySeats(records[ArraySize(records) - 1]);
    ArrayErase(records, ArraySize(records) - 1);
  }
  if room < seatsWanted {
    run.whyNot = CBT(n"Cyberbane-Api-ConvoyNoRoom");
    return false;
  }
  let ppos = player.GetWorldPosition();
  let fwd = player.GetWorldForward();
  // Facing on along the route; a point a little ahead when the next one is right here.
  let dir = new Vector4(ahead.X - at.X, ahead.Y - at.Y, 0.0, 0.0);
  let toward = Vector4.Length(dir) > 1.0 ? ahead : new Vector4(at.X + 20.0, at.Y, at.Z, 1.0);
  let spots: array<Vector4>;
  // V standing at the marker sees the corner round it: once V has waited a while, its cars are looked for further down
  // the street too, still out of V's sight, and it drives up to V from there.
  // Standing right at it, at once: nothing may be put down round V there (CBSpawnTooNear), so the near search is spent.
  let waited = Vector4.Distance(ppos, at) < CBSpawnFloor() || run.Waited(game) >= CBConfig.ConvoyWideAfter();
  let lift = CBSpawnFloorLift();
  let points = waited ? CBConfig.ConvoyWidePoints() : CBConfig.CarPointCandidates();
  if !CBPursuitPointsAround(game, ppos, at, Max(points, ArraySize(records) * 3), 4.0,
                            waited ? CBConfig.ConvoyWideReach() + lift : 60.0 + lift, spots) {
    CBStreetWhyNot(game, "convoy", "no road near its start to put its cars on yet");
    run.whyNot = CBT(n"Cyberbane-Api-ConvoyNoRoad");
    return false;
  }
  let openAir = !CBPointCovered(game, at);
  // V has waited long enough that a spot far off will do even where V could see it: as far as the spawner's own
  // allowance for something in front of V (SpawnInViewFarDistance). The car is made with spawnInView off, so the game
  // itself holds it until V looks away: nothing appears in front of V.
  let farWillDo = run.Waited(game) >= CBConfig.ConvoyFarAfter();
  let usable: array<Vector4>;
  let facings: array<Quaternion>;
  let taken: array<Bool>;
  ArrayResize(taken, ArraySize(spots));
  // Nearest the route first, so the cars stand where the convoy is rather than anywhere round it.
  let looking = true;
  while looking && ArraySize(usable) < ArraySize(records) {
    let best = -1;
    let k = 0;
    while k < ArraySize(spots) {
      if !taken[k] && (best < 0 || Vector4.Distance(spots[k], at) < Vector4.Distance(spots[best], at)) {
        best = k;
      }
      k += 1;
    }
    if best < 0 {
      if !lean || ArraySize(usable) == 0 {
        CBStreetWhyNot(game, "convoy", "nowhere near its start out of V's sight to put its cars yet");
        run.whyNot = CBT(n"Cyberbane-Api-ConvoyInSight");
        return false;
      }
      looking = false;
    } else {
      taken[best] = true;
      let ground: Vector4;
      let pos: Vector4;
      let ori: Quaternion;
      let rise = MinF(CBConfig.ConvoyRoadRise() + Vector4.Distance2D(spots[best], at) * CBConfig.ConvoyRoadSlope(),
                      CBConfig.ConvoyRoadRiseMost());
      if CBCarSpotOn(game, spots[best], at, rise, toward, openAir, ground, pos, ori)
         && (CBPointHiddenFrom(game, ppos, fwd, ground) || (farWillDo && Vector4.Distance(ground, ppos) >= CBConfig.SpawnInViewFarDistance()))
         && !CBSafeAreaBlocksSpawn(game, ground)
         && !CBSpawnTooNear(game, ground, false) && CBConvoySpotClear(usable, pos) {
        ArrayPush(usable, pos);
        ArrayPush(facings, ori);
      }
    }
  }
  let tag = run.Tag();
  let ci = 0;
  let i = 0;
  while i < ArraySize(usable) {
    let spec = new DynamicEntitySpec();
    spec.recordID = records[i];
    spec.position = usable[i];
    spec.orientation = facings[i];
    spec.persistState = false;
    spec.persistSpawn = false;
    spec.alwaysSpawned = false;
    spec.spawnInView = false;
    spec.active = true;
    spec.tags = [n"Cyberbane", n"CB_Convoy", tag];
    CBTrace("vehicle: creating a convoy car");
    let carId = des.CreateEntity(spec);
    if EntityID.IsDefined(carId) {
      ArrayPush(run.cars, carId);
      ArrayPush(run.carSeats, 0);
      let carIndex = ArraySize(run.cars) - 1;
      let names = CBVehicleSeatNames(records[i]);
      let s = 0;
      while s < Min(ArraySize(names), CBConfig.CarMaxSeats()) {
        let body: EntityID;
        if CBCreateSpawn(des, crewRecs[ci % ArraySize(crewRecs)], n"", usable[i], facings[i], n"CB_Convoy", body, tag) {
          ArrayPush(run.crewIds, body);
          ArrayPush(run.crewCar, carIndex);
          ArrayPush(run.crewSeat, names[s]);
        }
        ci += 1;
        s += 1;
      }
    }
    i += 1;
  }
  return ArraySize(run.cars) > 0 && ArraySize(run.crewIds) > 0;
}

func CBConvoySeats(record: TweakDBID) -> Int32 {
  let names = CBVehicleSeatNames(record);
  return Min(ArraySize(names), CBConfig.CarMaxSeats());
}

// The cars go in together, before any of them is in the world to be seen by the room test, so they keep their distance.
func CBConvoySpotClear(chosen: array<Vector4>, at: Vector4) -> Bool {
  for c in chosen {
    if Vector4.Distance(c, at) < CBConfig.ConvoyCarSpacing() {
      return false;
    }
  }
  return true;
}

// A crew member's body is in the world (Spawn/Spawner.reds): set up as a crew, then seated in their car.
public func CBApiConvoySetUp(sys: ref<CyberbaneSystem>, game: GameInstance, puppet: ref<ScriptedPuppet>) -> Void {
  let reg = CBApiConvoys.Get(game);
  let des = GameInstance.GetDynamicEntitySystem();
  if !IsDefined(reg) || !IsDefined(des) || !CBStillStanding(puppet) {
    return;
  }
  let run = reg.RunOf(des, puppet.GetEntityID());
  if !IsDefined(run) {
    return;
  }
  CBSetUpStreet(sys, game, puppet, run.spec.hostile && !run.spec.friendly);
  if run.spec.friendly {
    CBCrewFriendlyToV(game, puppet);
  }
  CBKitSquadMember(puppet);
  CBApplyCrewBuild(sys, game, puppet);
  let k = ArrayFindFirst(run.crewIds, puppet.GetEntityID());
  if k < 0 || k >= ArraySize(run.crewCar) || k >= ArraySize(run.crewSeat) || run.crewCar[k] >= ArraySize(run.cars) {
    return;
  }
  let car = GameInstance.FindEntityByID(game, run.cars[run.crewCar[k]]) as VehicleObject;
  if !IsDefined(car) || !car.IsAttached() || VehicleComponent.IsMountedToVehicle(game, puppet.GetEntityID()) {
    return;
  }
  CBTrace("vehicle: seating a convoy crew member");
  CBMountSeat(game, puppet, car, run.crewSeat[k], true);
}

// One order to one car: the game's way, the event and the first order together (as CBDriveAtPlayer gives them).
func CBConvoyOrder(car: ref<VehicleObject>, cmd: ref<AIVehicleCommand>) -> Void {
  let ai = IsDefined(car) ? car.GetAIComponent() : null;
  if !IsDefined(ai) {
    return;
  }
  let evt = new AICommandEvent();
  evt.command = cmd;
  car.QueueEvent(evt);
  ai.SetInitCmd(cmd);
}

func CBConvoyDriveLead(game: GameInstance, run: ref<CBConvoyRun>) -> Void {
  let lead = ArraySize(run.cars) > 0 ? GameInstance.FindEntityByID(game, run.cars[0]) as VehicleObject : null;
  if !IsDefined(lead) || run.leg >= ArraySize(run.spec.route) {
    return;
  }
  let drive = new AIVehicleDriveToPointAutonomousCommand();
  drive.needDriver = true;
  drive.targetPosition = Vector4.Vector4To3(run.spec.route[run.leg]);
  drive.maxSpeed = run.spec.speed > 0.0 ? run.spec.speed * 1.4 : 20.0;
  drive.minSpeed = 4.0;
  drive.clearTrafficOnPath = true;
  drive.minimumDistanceToTarget = CBConfig.ConvoyPointReach();
  drive.forcedStartSpeed = 6.0;
  drive.driveDownTheRoadIndefinitely = false;
  CBTrace("vehicle: convoy lead order");
  CBConvoyOrder(lead, drive);
}

func CBConvoyEscortsFollow(game: GameInstance, run: ref<CBConvoyRun>) -> Void {
  let lead = ArraySize(run.cars) > 0 ? GameInstance.FindEntityByID(game, run.cars[0]) as VehicleObject : null;
  if !IsDefined(lead) {
    return;
  }
  let i = 1;
  while i < ArraySize(run.cars) {
    let car = GameInstance.FindEntityByID(game, run.cars[i]) as VehicleObject;
    if IsDefined(car) && car.IsAttached() {
      let follow = new AIVehicleFollowCommand();
      follow.needDriver = true;
      follow.target = lead;
      follow.distanceMin = CBConfig.ConvoyGapMin() + Cast<Float>(i - 1) * 4.0;
      follow.distanceMax = CBConfig.ConvoyGapMax() + Cast<Float>(i - 1) * 4.0;
      follow.stopWhenTargetReached = false;
      follow.useTraffic = false;
      CBTrace("vehicle: convoy escort order");
      CBConvoyOrder(car, follow);
    }
    i += 1;
  }
}

// It came to a fight: escorts on V, the lead on to its end or away.
func CBConvoyContact(game: GameInstance, run: ref<CBConvoyRun>, player: ref<PlayerPuppet>) -> Void {
  let i = 0;
  while i < ArraySize(run.cars) {
    let car = GameInstance.FindEntityByID(game, run.cars[i]) as VehicleObject;
    if IsDefined(car) && car.IsAttached() {
      if i == 0 {
        if run.spec.leadFlees {
          let panic = new AIVehiclePanicCommand();
          panic.needDriver = true;
          panic.allowSimplifiedMovement = false;
          panic.ignoreTickets = true;
          panic.useSpeedBasedLookupRange = true;
          panic.tryDriveAwayFromPlayer = true;
          CBTrace("vehicle: convoy lead runs");
          CBConvoyOrder(car, panic);
        }
      } else {
        // On V's side: the escort pulls up and its people get out to fight whoever hit them (the stop below lets them
        // out). Told to chase, it would have run V down.
        if run.spec.friendly {
          car.ForceBrakesUntilStoppedOrFor(CBConfig.ArrivalBrakeSeconds());
        } else {
          let chase = new AIVehicleChaseCommand();
          chase.needDriver = true;
          chase.target = player;
          chase.distanceMin = CBConfig.ChaseDistanceMin();
          chase.distanceMax = CBConfig.ChaseDistanceMax();
          chase.forcedStartSpeed = CBConfig.ChaseStartSpeed();
          chase.aggressiveRamming = run.spec.rams;
          chase.ignoreChaseVehiclesLimit = true;
          chase.boostDrivingStats = true;
          CBTrace("vehicle: convoy escort chase");
          CBConvoyOrder(car, chase);
        }
      }
    }
    i += 1;
  }
  CBLog.Info(n"Spawn", s"An add-on's convoy came to a fight (handle \(run.handle)).");
}

// By the one rule for an add-on's people (CBApiBodyAlive): crew who streamed out as V fell behind were counted dead,
// and the convoy ended broken with nobody touched.
func CBConvoyCrewAlive(game: GameInstance, run: ref<CBConvoyRun>) -> Int32 {
  let des = GameInstance.GetDynamicEntitySystem();
  if !IsDefined(des) {
    return 0;
  }
  let dead: array<EntityID>;
  let sys = CyberbaneSystem.Get(game);
  if IsDefined(sys) {
    dead = sys.GetDeadOurs();
  }
  let n = 0;
  for id in run.crewIds {
    if CBApiBodyAlive(game, des, id, dead) {
      n += 1;
    }
  }
  return n;
}

// Each tick, every convoy.
public func CBApiConvoyTick(sys: ref<CyberbaneSystem>, game: GameInstance) -> Void {
  let reg = CBApiConvoys.Get(game);
  let player = GetPlayer(game);
  if !IsDefined(reg) || !IsDefined(player) {
    return;
  }
  let now = CBGameSeconds(game);
  let runs = reg.Runs();
  for run in runs {
    if IsDefined(run) {
      CBConvoyStep(sys, game, reg, run, player, now);
    }
  }
}

// Where a convoy is, in the player's words (CyberbaneAPI.ConvoyStateLine): what keeps its cars away when something has,
// otherwise about to set off with V at its start, on its way, boarding, on the road or in a fight; "" before its hour
// (with V away from its start) and once it is over.
public func CBConvoyStateLine(game: GameInstance, run: ref<CBConvoyRun>) -> String {
  if run.releasing || run.state == CBConvoyDone() {
    return "";
  }
  if run.state == CBConvoyPaper() {
    if StrLen(run.whyNot) > 0 {
      return CBTf(n"Cyberbane-Api-ConvoyLineHeld", [run.whyNot]);
    }
    let player = GetPlayer(game);
    if IsDefined(player) && ArraySize(run.spec.route) > 0
       && Vector4.Distance(player.GetWorldPosition(), run.spec.route[0]) <= CBConfig.ConvoyStartWaitReach() {
      return CBT(n"Cyberbane-Api-ConvoyLineSettingOff");
    }
    return CBGameSeconds(game) < run.setOff ? "" : CBT(n"Cyberbane-Api-ConvoyLineOnItsWay");
  }
  if run.state == CBConvoyBoarding() {
    return CBT(n"Cyberbane-Api-ConvoyLineBoarding");
  }
  return CBT(run.state == CBConvoyContact() ? n"Cyberbane-Api-ConvoyLineFight" : n"Cyberbane-Api-ConvoyLineDriving");
}

func CBConvoyStep(sys: ref<CyberbaneSystem>, game: GameInstance, reg: ref<CBApiConvoys>, run: ref<CBConvoyRun>,
                  player: ref<PlayerPuppet>, now: Float) -> Void {
  let ppos = player.GetWorldPosition();
  if run.releasing {
    CBConvoyRelease(game, reg, run);
    return;
  }
  if run.state == CBConvoyPaper() {
    // V waiting where it sets off: it waits too, until it can be put down there (out of V's sight, the street not held),
    // for a while. Its paper clock ran on regardless, so it was soon somewhere along the route instead, and an add-on that
    // lets a convoy go once it is not met at its start (the Corpo Expansion, the Nomad Expansion) let it go with V
    // standing at the marker.
    let startsAt = run.spec.route[0];   // two points or more: a request without a route is refused (CBApiRequestConvoy)
    let toStart = Vector4.Distance(ppos, startsAt);
    let sim = CBSimNow(game);
    let heldWhy = toStart <= CBConfig.ConvoyReach() ? CBPlaceHeldWhy(sys, game, startsAt) : "";
    // Its start onto the street there, once V is near enough for the ground to be in the world: it is a fast travel
    // point, up on a kerb or a plaza, and the cars were asked to stand level with that.
    if !run.settled && toStart <= CBConfig.ConvoyReach() && CBNavmeshReady(game, startsAt) {
      run.settled = true;
      let snapped: Vector4;
      let ground: Vector4;
      if CBNavSnap(game, startsAt.X, startsAt.Y, startsAt.Z, snapped) && CBSettleOnGround(game, snapped, ground) {
        startsAt = ground;
        run.spec.route[0] = ground;
      }
    }
    // V there before its hour: it does not keep V waiting for it.
    if now < run.setOff && toStart <= CBConfig.ConvoyEarlyReach() && StrLen(heldWhy) == 0 {
      if run.earlySince <= 0.0 {
        run.earlySince = sim;
        CBSystemNote(game, CBT(n"Cyberbane-Api-ConvoyEarly"), 6.0);
      }
      if sim - run.earlySince >= CBConfig.ConvoyEarlyAfter() {
        run.setOff = now;
        CBLog.Info(n"Spawn", s"V is at a convoy's start early, so it sets off now (handle \(run.handle)).");
      }
    }
    if now >= run.setOff && toStart <= CBConfig.ConvoyStartWaitReach() {
      // What holds the place is not V's wait running out.
      if run.heldSince <= 0.0 || StrLen(heldWhy) > 0 {
        run.heldSince = sim;
      }
      if sim - run.heldSince < CBConfig.ConvoyStartHoldSeconds() {
        run.setOff = now;
      }
      CBApiTellHeld(sys, game, startsAt, heldWhy);
    }
    let pos: Vector4;
    let leg = 1;
    if !CBConvoyPaperPos(run, now, pos, leg) {
      CBConvoyFinish(run, CBConvoyOutcomeArrived());
      CBLog.Info(n"Spawn", s"An add-on's convoy got where it was going on paper; V never came near (handle \(run.handle)).");
      reg.Remove(run, pos);
      return;
    }
    if now >= run.setOff && Vector4.Distance(ppos, pos) <= CBConfig.ConvoyReach() && CBWorldStable(game)
       && sys.GetTickCount() % 3 == 0 && StrLen(CBPlaceHeldWhy(sys, game, pos)) == 0 {
      if CBConvoyPlace(sys, game, run, pos, run.spec.route[Min(leg, ArraySize(run.spec.route) - 1)]) {
        run.whyNot = "";
        run.state = CBConvoyBoarding();
        run.leg = leg;
        run.placedTick = sys.GetTickCount();
        CBLog.Info(n"Spawn", s"An add-on's convoy is on the road: \(ArraySize(run.cars)) cars, \(ArraySize(run.crewIds)) people (handle \(run.handle)).");
      } else {
        // V waiting at the marker is told what keeps its cars away, once an hour for each reason: V waited two hours for
        // a courier whose cars could never be put down, and only the log said why.
        if run.Waited(game) >= CBConfig.ConvoyWideAfter() {
          CBApiTellHeld(sys, game, pos, run.whyNot);
        }
      }
    }
    return;
  }
  // Boarded (everybody seated, or long enough): the lead drives, the escorts follow.
  if run.state == CBConvoyBoarding() {
    let seated = 0;
    for id in run.crewIds {
      if VehicleComponent.IsMountedToVehicle(game, id) {
        seated += 1;
      }
    }
    if seated >= ArraySize(run.crewIds) || sys.GetTickCount() - run.placedTick >= CBConfig.ConvoyBoardTicks() {
      run.state = CBConvoyDriving();
      CBConvoyDriveLead(game, run);
      CBConvoyEscortsFollow(game, run);
    }
    return;
  }
  // Somebody of theirs is fighting: contact, once. Everybody down before any of them fought (one rocket from range) is
  // the end of it too: it stayed "driving" behind a lead that would never get anywhere.
  if run.state == CBConvoyDriving() && CBConvoyCrewAlive(game, run) == 0 {
    CBConvoyFinish(run, CBConvoyOutcomeBroken());
    CBLog.Info(n"Spawn", s"An add-on's convoy lost everybody on board while it drove (handle \(run.handle)).");
  }
  if run.state == CBConvoyDriving() {
    for id in run.crewIds {
      let p = GameInstance.FindEntityByID(game, id) as ScriptedPuppet;
      if CBNpcSafe(sys, p) && CBNpcInCombat(p) {
        run.state = CBConvoyContact();
      }
    }
    if run.state == CBConvoyContact() {
      CBConvoyContact(game, run, player);
      return;
    }
    let lead = ArraySize(run.cars) > 0 ? GameInstance.FindEntityByID(game, run.cars[0]) as VehicleObject : null;
    if IsDefined(lead) && run.leg < ArraySize(run.spec.route)
       && Vector4.Distance(lead.GetWorldPosition(), run.spec.route[run.leg]) <= CBConfig.ConvoyPointReach() {
      run.leg += 1;
      if run.leg >= ArraySize(run.spec.route) {
        CBLog.Info(n"Spawn", s"An add-on's convoy reached its end (handle \(run.handle)).");
        CBConvoyFinish(run, CBConvoyOutcomeArrived());
      } else {
        CBConvoyDriveLead(game, run);
      }
    }
  }
  // A car that has stopped in a fight lets its people out.
  if run.state == CBConvoyContact() {
    let i = 0;
    while i < ArraySize(run.cars) {
      let car = GameInstance.FindEntityByID(game, run.cars[i]) as VehicleObject;
      if IsDefined(car) && car.IsAttached() && AbsF(car.GetCurrentSpeed()) < 1.0 {
        let k = 0;
        while k < Min(ArraySize(run.crewIds), ArraySize(run.crewCar)) {
          if run.crewCar[k] == i {
            let p = GameInstance.FindEntityByID(game, run.crewIds[k]) as ScriptedPuppet;
            if CBStillStanding(p) && VehicleComponent.IsMountedToVehicle(game, run.crewIds[k]) {
              CBUnmountOnce(game, p);
            }
          }
          k += 1;
        }
      }
      i += 1;
    }
    if CBConvoyCrewAlive(game, run) == 0 {
      CBConvoyFinish(run, CBConvoyOutcomeBroken());
    } else {
      // The two other ways a fight ends: the lead got to its end, or V left it behind.
      let leadC = ArraySize(run.cars) > 0 ? GameInstance.FindEntityByID(game, run.cars[0]) as VehicleObject : null;
      let last = ArraySize(run.spec.route) - 1;
      if IsDefined(leadC) && last >= 0 && Vector4.Distance(leadC.GetWorldPosition(), run.spec.route[last]) <= CBConfig.ConvoyPointReach() {
        CBConvoyFinish(run, CBConvoyOutcomeArrived());
        CBLog.Info(n"Spawn", s"An add-on's convoy got through its fight to its end (handle \(run.handle)).");
      } else {
        run.awayTicks = Vector4.Distance(ppos, CBConvoyWhere(game, run)) > CBConfig.ConvoyReach() ? run.awayTicks + 1 : 0;
        if run.awayTicks >= CBConfig.ConvoyGotAwayTicks() {
          CBConvoyFinish(run, CBConvoyOutcomeGotAway());
          CBLog.Info(n"Spawn", s"An add-on's convoy got away from V (handle \(run.handle)).");
        }
      }
    }
  }
  // Over, and V well away: gone the safe way.
  if run.state == CBConvoyDone() && Vector4.Distance(ppos, CBConvoyWhere(game, run)) > CBConfig.ConvoyReach() {
    run.releasing = true;
  }
}

func CBConvoyFinish(run: ref<CBConvoyRun>, outcome: Int32) -> Void {
  run.state = CBConvoyDone();
  if run.outcome == CBConvoyOutcomeRunning() {
    run.outcome = outcome;
  }
}

public func CBConvoyWhere(game: GameInstance, run: ref<CBConvoyRun>) -> Vector4 {
  if ArraySize(run.cars) > 0 {
    let lead = GameInstance.FindEntityByID(game, run.cars[0]);
    if IsDefined(lead) {
      return lead.GetWorldPosition();
    }
  }
  let pos: Vector4;
  let leg = 1;
  CBConvoyPaperPos(run, CBGameSeconds(game), pos, leg);
  return pos;
}

// Crews out of their seats first (crash rule: nobody removed from a seat), then everybody, never in V's sight.
func CBConvoyRelease(game: GameInstance, reg: ref<CBApiConvoys>, run: ref<CBConvoyRun>) -> Void {
  if run.outcome == CBConvoyOutcomeRunning() {
    run.outcome = CBConvoyOutcomeReleased();
  }
  // Set against a group (SetGroupConvoyHostile): taken back before anybody of it goes.
  CBApiPairsRelease(game, CBApiSideConvoy(), run.handle);
  let seated = 0;
  for id in run.crewIds {
    // Only the living: a driver shot in the seat stays in it, and the convoy was never taken off the road.
    let p = GameInstance.FindEntityByID(game, id) as ScriptedPuppet;
    if CBStillStanding(p) && VehicleComponent.IsMountedToVehicle(game, id) {
      seated += 1;
      CBUnmountOnce(game, p);
    }
  }
  if seated > 0 {
    return;
  }
  let where = CBConvoyWhere(game, run);
  CBDeleteTaggedSafe(game, run.Tag(), true, true);
  reg.Remove(run, where);
  CBLog.Info(n"Spawn", s"An add-on's convoy was taken off the road (handle \(run.handle)).");
}

// Its people still standing, and their bodies (API level 2: ConvoyAlive, ConvoyBodies).
public func CBApiConvoyAlive(game: GameInstance, handle: Int32) -> Int32 {
  let reg = CBApiConvoys.Get(game);
  let run = IsDefined(reg) ? reg.Find(handle) : null;
  return IsDefined(run) ? CBConvoyCrewAlive(game, run) : 0;
}

public func CBApiConvoyBodies(game: GameInstance, handle: Int32, out bodies: array<EntityID>) -> Int32 {
  ArrayClear(bodies);
  let reg = CBApiConvoys.Get(game);
  let run = IsDefined(reg) ? reg.Find(handle) : null;
  if IsDefined(run) {
    for id in run.crewIds {
      ArrayPush(bodies, id);
    }
  }
  return ArraySize(bodies);
}
