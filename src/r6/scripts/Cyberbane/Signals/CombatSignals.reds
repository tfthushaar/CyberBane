// Cyberbane - Combat signals (spec §7.1)
//
// Thin hooks on ScriptedPuppet: OnHit records whether V dealt the damage and by
// what method; OnDeath classifies the victim and applies the kill to the model.
// All signatures here are compile-verified against Cyberpunk 2077 2.31.

// Per-puppet scratch state (transient; the puppet despawns after death).
@addField(ScriptedPuppet)
public let cbDamagedByPlayer: Bool;

@addField(ScriptedPuppet)
public let cbLastAttackType: gamedataAttackType;

// When V last hit them with something other than a damage-over-time tick, and when they went down or put their hands
// up (sim seconds). Together they tell a deliberate finishing blow from a burn or a poison V started earlier.
@addField(ScriptedPuppet)
public let cbLastDirectHitAt: Float;

@addField(ScriptedPuppet)
public let cbHelplessAt: Float;

@addField(ScriptedPuppet)
// How V last hit this one, as a CBMethod* bit. The weapon only exists on the hit event, and scoring happens on death or
// defeat long after that event is gone, so the classification has to be done here and carried on the puppet.
public let cbLastMethodMask: Int32;

// Everything V has done to this one, accumulated across hits rather than just the last.
// Someone shot and then set on fire remembers both.
@addField(ScriptedPuppet)
public let cbScarMask: Int32;

// The last NPC to damage this puppet - read on the player to attribute V's death.
@addField(ScriptedPuppet)
public let cbLastAttacker: wref<ScriptedPuppet>;

// Whether the last hit this puppet took came from somebody other than V.
@addField(ScriptedPuppet)
public let cbLastHitByOther: Bool;

@wrapMethod(ScriptedPuppet)
protected cb func OnHit(evt: ref<gameHitEvent>) -> Bool {
  wrappedMethod(evt);   // as a statement: never typed off what the game's event returns
  CBOnPuppetHit(this, evt);
  return true;
}

// A death is worked through on the next frame, not here.
@wrapMethod(ScriptedPuppet)
protected cb func OnDeath(evt: ref<gameDeathEvent>) -> Bool {
  wrappedMethod(evt);   // as a statement: never typed off what the game's event returns
  CBQueueDeath(this);
  return true;
}

// The game's own record of who put them down (NPCPuppet.GetMyKiller, kept from the hit that would kill them, killed or
// left defeated) was V, a car V was driving, or somebody on V's side. A quickhack or V's car lands no hit of V's.
func CBDeathByVSide(game: GameInstance, p: wref<ScriptedPuppet>) -> Bool {
  let npc = p as NPCPuppet;
  let who = IsDefined(npc) ? npc.GetMyKiller() : null;
  if !IsDefined(who) {
    return false;
  }
  let you = GetPlayer(game);
  if IsDefined(you) && Equals(who.GetEntityID(), you.GetEntityID()) {
    return true;
  }
  let car = who as VehicleObject;
  if IsDefined(car) {
    return IsDefined(you) && VehicleComponent.IsMountedToProvidedVehicle(game, you.GetEntityID(), car);
  }
  let them = who as ScriptedPuppet;
  return IsDefined(them) && CBOnVsSide(game, them);
}

public class CBDeathCallback extends DelayCallback {
  public let puppet: wref<ScriptedPuppet>;
  public let id: EntityID;
  public let waits: Int32;

  public func Call() -> Void {
    // Somebody died in the seconds V was down. Held until V is up again, which only a death alternative brings; a load
    // throws the whole world away first, and this with it.
    let game = GetGameInstance();
    if CBVDown(game) {
      let ds = GameInstance.GetDelaySystem(game);
      if this.waits < CBConfig.CallbackStableWaits() && IsDefined(ds) {
        let again = new CBDeathCallback();
        again.puppet = this.puppet;
        again.id = this.id;
        again.waits = this.waits + 1;
        ds.DelayCallback(again, CBConfig.ConvoyStepDelay(), false);
        return;
      }
      let sysW = CyberbaneSystem.Get(game);
      if IsDefined(sysW) {
        sysW.DropEscapeeByEntity(this.id);
      }
      return;
    }
    // Still in the world: a body streamed out meanwhile has nothing left to read.
    if IsDefined(this.puppet) && this.puppet.IsAttached() {
      CBOnPuppetDeath(this.puppet);
      return;
    }
    // Gone before the next frame. Nothing about the death can be read any more, but nobody may go
    // on waiting to see whether it got away.
    let sys = CyberbaneSystem.Get(GetGameInstance());
    if IsDefined(sys) {
      sys.DropEscapeeByEntity(this.id);
    }
  }
}

func CBQueueDeath(puppet: ref<ScriptedPuppet>) -> Void {
  let ds = GameInstance.GetDelaySystem(puppet.GetGame());
  if !IsDefined(ds) {
    return;
  }
  let cb = new CBDeathCallback();
  cb.puppet = puppet;
  cb.id = puppet.GetEntityID();
  ds.DelayCallbackNextFrame(cb);
}

// The part of a hit that touches Cyberbane's shared state, on the next frame for the reason above. What the hit was is
// written onto the puppet straight away (CBOnPuppetHit), so nothing is lost by waiting.
@addField(ScriptedPuppet)
public let cbHitQueued: Bool;

// The weapon V last hit them with. Written in the hit event with the rest of what the hit was, read a frame later or at
// death; nothing shared is touched.
@addField(ScriptedPuppet)
public let cbLastWeaponRecord: TweakDBID;

public class CBHitFollowUpCallback extends DelayCallback {
  public let puppet: wref<ScriptedPuppet>;

  public func Call() -> Void {
    let p = this.puppet;
    if !IsDefined(p) {
      return;
    }
    p.cbHitQueued = false;
    let game = p.GetGame();
    let sys = CyberbaneSystem.Get(game);
    // Nobody breaks and runs from V, or is spared by V, while V is dead.
    if !IsDefined(sys) || !p.IsAttached() || CBVDown(game) {
      return;
    }
    // V is fresh from a fight (Model/Moment.reds).
    sys.NoteFight(CBGameSeconds(game));
    // One of a turf patrol: the rest turn on V together (Spawn/TurfPatrol.reds).
    CBPatrolTurn(sys, game, p);
    // A wounded enemy may lose its nerve and run (spec §10.2).
    CBCombatFleeCheck(sys, game, p);
    // Put them down without killing them? That gets remembered too (spec §10.2).
    CBSparedCheck(sys, game, p);
    // A Rival's fatal flaw, met (Reactions/StreetIntel.reds).
    CBFlawCheck(sys, game, p);
  }
}

// Player death (spec §7.1). For now this records the death; the cross-save Death
// Ledger and Killer-Rival creation land in M5 (spec §10.8).
@wrapMethod(PlayerPuppet)
protected cb func OnDeath(evt: ref<gameDeathEvent>) -> Bool {
  wrappedMethod(evt);   // as a statement: never typed off what the game's event returns
  CBOnPlayerDeath(this);
  return true;
}

func CBOnPlayerDeath(player: ref<PlayerPuppet>) -> Void {
  // Somebody the story made you dying is not V dying: Johnny's last stand in a flashback, a VR
  // bout lost. No death on the tally, no killer turned Rival (Core/StoryHold.reds).
  if !CBPlayerIsVHere(player) {
    return;
  }
  let sys = CyberbaneSystem.Get(player.GetGame());
  if !IsDefined(sys) {
    return;
  }
  // Into the ledger now; the count, V's file and the killer's promotion on the next frame, the way an
  // NPC's death is handled (CBQueueDeath above, and the note on CBWriteDeathLedger).
  let entry = CBWriteDeathLedger(sys, player.GetGame(), player);
  let ds = GameInstance.GetDelaySystem(player.GetGame());
  if IsDefined(ds) {
    let cb = new CBPlayerDeathCallback();
    cb.entry = entry;
    let killer = player.cbLastAttacker;
    if IsDefined(killer) && killer.IsAttached() {
      cb.killerBody = killer.GetEntityID();
    }
    ds.DelayCallbackNextFrame(cb);
  }
  CBLog.Info(n"Signals", "Player died; Death Ledger updated.");
}

// V went down in a fight and a death alternative stood V up somewhere else (Compat/FenixRebirth.reds). Run on the first
// settled tick after V arrives.
public func CBFightEndsWithVDown(sys: ref<CyberbaneSystem>, game: GameInstance) -> Void {
  if !IsDefined(sys) {
    return;
  }
  let ranFrom = sys.GetHuntFaction();
  // Every Rival of the encounter, the one leading and whoever came with them; a list first, since every close below can
  // change the team and move the lead.
  let ids: array<Int32>;
  if sys.GetActiveRivalId() > 0 {
    ArrayPush(ids, sys.GetActiveRivalId());
  }
  let pack = sys.GetPackRivals();
  for pid in pack {
    if !ArrayContains(ids, pid) {
      ArrayPush(ids, pid);
    }
  }
  let closed = 0;
  for id in ids {
    let r = sys.FindRivalById(id);
    if IsDefined(r) {
      let body = EntityID.IsDefined(r.spawnedEntityId) ? GameInstance.FindEntityByID(game, r.spawnedEntityId) as ScriptedPuppet : null;
      CBCloseRivalEncounter(sys, game, r, body);
      closed += 1;
    }
  }
  sys.ClearPack();
  sys.ClearScout();
  sys.ClearApexMuster();
  CBSweepStrayRivalBodies(sys, game);
  CBDeleteTaggedSafe(game, n"CB_Squad", true, true);
  CBDeleteTaggedSafe(game, n"CB_Apex", true, true);
  CBDeleteTaggedSafe(game, n"CB_Escort", true, true);
  CBDeleteTaggedSafe(game, n"CB_Scout", true, true);
  if NotEquals(ranFrom, n"") {
    let fs = sys.FindFaction(ranFrom);
    if IsDefined(fs) {
      fs.lastHitSquadAt = CBGameSeconds(game);   // the cooldown a crew starts when it is sent
    }
  }
  sys.GetThreatBar().Hide();
  sys.SetActiveRivalId(0);
  sys.SetActiveSquadFaction(n"");
  sys.SetChaseAwayTicks(0);
  sys.SetHuntState(CBHuntNone());
  sys.SetHuntFaction(n"");
  sys.SetHuntGrade("");
  sys.SetSpotTicks(0);
  sys.SetHuntIdleTicks(0);
  CBLog.Info(n"Signals", s"V went down and was brought back elsewhere: the fight ended where V fell (\(closed) Rival encounters closed, nobody counted as shaken off).");
}

func CBOnPuppetHit(puppet: ref<ScriptedPuppet>, evt: ref<gameHitEvent>) -> Void {
  if !IsDefined(evt) || !IsDefined(evt.attackData) {
    return;
  }
  // A hit the game ignored as friendly fire is no hit: it dealt nothing, showed nothing, and the game's status effects
  // skip it (damageSystem.script, FriendlyFireIgnored).
  if evt.attackData.HasFlag(hitFlag.FriendlyFireIgnored) {
    return;
  }
  let instigator = evt.attackData.GetInstigator();
  // The player, and the player being V.
  if IsDefined(instigator) && instigator.IsPlayer() && CBPlayerIsVHere(instigator as PlayerPuppet) {
    puppet.cbDamagedByPlayer = true;
    puppet.cbGaveUp = false;   // shot after giving up: back in it, and the game decides what they do
    puppet.cbLastHitByOther = false;
    puppet.cbLastHitVehicle = CBNoEntity();
    puppet.cbLastAttackType = evt.attackData.GetAttackType();
    if !AttackData.IsDoT(puppet.cbLastAttackType) {
      // Whether this hit landed on somebody with their hands up (Spawn/LivingStreet.reds, cbSurrendered ends when they
      // are down or fighting again): only then is a death from it shooting somebody who gave up.
      puppet.cbLastHitHandsUp = puppet.cbSurrendered;
      puppet.cbLastDirectHitAt = CBSimNow(puppet.GetGame());
      CBBarHit(puppet, true, CBSimNow(puppet.GetGame()));
    }
    puppet.cbScarMask = CBMaskSet(puppet.cbScarMask, CBScarBitFor(puppet.cbLastAttackType));
    puppet.cbLastMethodMask = CBMethodMaskFor(evt.attackData);
    let weapon = evt.attackData.GetWeapon();
    puppet.cbLastWeaponRecord = IsDefined(weapon) ? ItemID.GetTDBID(weapon.GetItemID()) : TDBID.None();
    if !puppet.cbHitQueued {
      let ds = GameInstance.GetDelaySystem(puppet.GetGame());
      if IsDefined(ds) {
        puppet.cbHitQueued = true;
        let cb = new CBHitFollowUpCallback();
        cb.puppet = puppet;
        ds.DelayCallbackNextFrame(cb);
      }
    }
  }
  // Record the attacker on the target so V's killer is known at death time.
  let attacker = instigator as ScriptedPuppet;
  // In a fight: a hit taken, and one landed by somebody who is not V. Read by V's crew's win (Reactions/Crew.reds,
  // CBCrewHitInFight) and cleared when that fight is over; only flags on the two people, never shared state here.
  // When, too: a street fight goes by who is still in it (Spawn/StreetEvents.reds, CBFighterIdle).
  let hitAt = CBSimNow(puppet.GetGame());
  puppet.cbFightHitTaken = true;
  puppet.cbFightHitAt = hitAt;
  if IsDefined(attacker) && !attacker.IsPlayer() && !Equals(attacker.GetEntityID(), puppet.GetEntityID()) {
    attacker.cbFightHitDealt = true;
    attacker.cbFightHitAt = hitAt;
  }
  if IsDefined(attacker) && !attacker.IsPlayer() {
    puppet.cbLastAttacker = attacker;
    if puppet.IsPlayer() && !AttackData.IsDoT(evt.attackData.GetAttackType()) {
      CBBarHit(attacker, false, CBSimNow(puppet.GetGame()));
    }
    // Somebody else's hit, not their own grenade going off under them.
    if !Equals(attacker.GetEntityID(), puppet.GetEntityID()) {
      puppet.cbLastHitByOther = true;
      puppet.cbLastHitVehicle = CBNoEntity();
    }
    // A quickhack on V: who from, looked at on the next tick (Spawn/HuntGrows.reds, [49]).
    if puppet.IsPlayer() && AttackData.IsHack(evt.attackData.GetAttackType()) {
      puppet.cbHackedFrom = attacker.GetEntityID();
    }
  }
  // Run down by a car: the instigator is the vehicle, not a person, so the last-hit test never saw it, and somebody V
  // had shot once and a police car then hit was V's kill.
  let car = instigator as VehicleObject;
  if IsDefined(car) && !puppet.IsPlayer() {
    puppet.cbLastHitByOther = true;
    puppet.cbLastHitVehicle = car.GetEntityID();
  }
}

// The car that landed the last hit on them, when it was a car.
@addField(ScriptedPuppet)
public let cbLastHitVehicle: EntityID;

// A hit taken, and one landed, in the fight under way: V's crew counts a win only for a fight they were in.
@addField(ScriptedPuppet)
public let cbFightHitTaken: Bool;

@addField(ScriptedPuppet)
public let cbFightHitDealt: Bool;

// The last time they took or landed a hit (sim seconds), 0 for never.
@addField(ScriptedPuppet)
public let cbFightHitAt: Float;

func CBNoEntity() -> EntityID {
  let none: EntityID;
  return none;
}

// Was the last hit on them somebody else's, and not V's side's? A car counts as V's when V is in it; a person when they
// fight on V's side (CBOnVsSide). Asked a frame after a death or a knockout, never on the hit thread.
func CBLastHitWasOthers(game: GameInstance, puppet: wref<ScriptedPuppet>) -> Bool {
  if !IsDefined(puppet) || !puppet.cbLastHitByOther {
    return false;
  }
  if EntityID.IsDefined(puppet.cbLastHitVehicle) {
    let car = GameInstance.FindEntityByID(game, puppet.cbLastHitVehicle) as VehicleObject;
    let you = GetPlayer(game);
    return !(IsDefined(car) && IsDefined(you) && VehicleComponent.IsMountedToProvidedVehicle(game, you.GetEntityID(), car));
  }
  return !CBOnVsSide(game, puppet.cbLastAttacker);
}

// Somebody fighting on V's side: the game's companions and other mods' (IsPlayerCompanion), V's own crew (CB_Own, never
// one who has turned, CB_Turned), and anybody a gang or a Rival sent to help V (CB_Ally).
func CBOnVsSide(game: GameInstance, p: wref<ScriptedPuppet>) -> Bool {
  if !IsDefined(p) || !p.IsAttached() {
    return false;
  }
  let des = GameInstance.GetDynamicEntitySystem();
  if IsDefined(des) {
    let id = p.GetEntityID();
    if des.IsTagged(id, n"CB_Ally") || CBCrewPostedTag(des, id)
       || (des.IsTagged(id, n"CB_Own") && !des.IsTagged(id, n"CB_Turned")) {
      return true;
    }
  }
  return CBNpcSafe(CyberbaneSystem.Get(game), p) && p.IsPlayerCompanion();
}

// Killed by something already running when they became helpless (a burn, a poison, a shock): V's last direct hit came
// before they went down or gave up, and the killing blow was a damage-over-time tick.
public func CBDiedOfLingering(puppet: ref<ScriptedPuppet>) -> Bool {
  return IsDefined(puppet) && puppet.cbHelplessAt > 0.0 && AttackData.IsDoT(puppet.cbLastAttackType)
      && puppet.cbLastDirectHitAt <= puppet.cbHelplessAt;
}

public func CBHelplessConductOn() -> Bool {
  let rt = CyberbaneRuntime.Get();
  return !IsDefined(rt) || !rt.HasSettings() || rt.GetSettings().helplessConduct;
}

func CBOnPuppetDeath(puppet: ref<ScriptedPuppet>) -> Void {
  let game = puppet.GetGame();
  // Hurt by V, then killed by somebody else: not V's kill, for everything below that asks. Read here, a frame after the
  // death, when the killing hit has been written down whichever event the game delivered first.
  if puppet.cbDamagedByPlayer && CBLastHitWasOthers(game, puppet) {
    puppet.cbDamagedByPlayer = false;
    CBLog.Info(n"Signals", "Somebody V had hurt was killed by somebody else: not counted as V's kill.");
  }
  // Extension API: written down here, told on Cyberbane's tick; the faction read only when somebody listens.
  // Reading the record of a body that has left the world crashes the game: only one still attached.
  if CBApiListening(game) && puppet.IsAttached() {
    let killedFaction = CBClassifyFaction(puppet);
    let byV = puppet.cbDamagedByPlayer ? 1 : 0;
    CBApiNote(CBApiQKilled(), killedFaction, byV, 0);
    let npc = puppet as NPCPuppet;
    let rarity = IsDefined(npc) ? EnumInt(npc.GetNPCRarity()) : 0;
    CBApiNote(CBApiQKilledBy(), killedFaction, byV, rarity, n"", 0.0, puppet.GetRecordID());
  }
  CBUntrackOnMap(game, puppet);   // no marker left hanging over a body
  // Killed by V's hit on somebody with their hands up (Spawn/LivingStreet.reds, surrender): V's last direct hit landed
  // while they had given up, V's side landed the killing blow, and no burn or poison started before finished them.
  // Somebody who fought again or went down first had stopped giving up before that hit.
  let shotHandsUp = puppet.cbLastHitHandsUp && puppet.cbDamagedByPlayer && !CBDiedOfLingering(puppet);
  puppet.cbLastHitHandsUp = false;
  if shotHandsUp {
    puppet.cbSurrendered = false;
    let sysS = CyberbaneSystem.Get(game);
    if IsDefined(sysS) {
      if CBHelplessConductOn() {
        sysS.AddCode(-CBConfig.SurrenderShotCode());
      }
      // What their gang takes on top of the kill, by its code (the Valentinos never forget it).
      let gaveUp = CBClassifyFaction(puppet);
      let extra = CBConfig.SurrenderShotStanding() * (CBCodeShotHands(gaveUp) - 1.0);
      if extra > 0.0 && NotEquals(gaveUp, n"") && !CBReputationFrozen() {
        let fsS = sysS.EnsureFaction(gaveUp);
        fsS.standing = ClampF(fsS.standing - extra, -100.0, 100.0);
      }
      CBFileLog(sysS, n"ShotSurrendered", CBGameSeconds(game), CBEventDistrict(sysS, game), CBClassifyFaction(puppet), 0.0);
      let esteemBook = CBEsteemBook.Get(game);
      if IsDefined(esteemBook) && CBEsteemOn() && !CBReputationFrozen() {
        esteemBook.Add(CBEventDistrict(sysS, game), -CBConfig.EsteemShotSurrendered());
      }
      if CBMessagesOn() {
        CBHearsayFromStreet(game, CBT(n"Cyberbane-CombatSignals-YouShotSomebodyWithTheirHands"), n"");
      }
    }
  }
  let sysE = CyberbaneSystem.Get(game);
  let wasRival = false;
  // One of ours: its body is cleared later, once V has moved well away (CBSweepRemains).
  let desD = GameInstance.GetDynamicEntitySystem();
  if IsDefined(sysE) && IsDefined(desD) && desD.IsTagged(puppet.GetEntityID(), n"Cyberbane") {
    sysE.NoteDeadOurs(puppet.GetEntityID());
  }
  // One of the crew at a post at home (Reactions/CrewHome.reds): hurt, never a kill of their old gang's.
  if IsDefined(sysE) && IsDefined(desD) && desD.IsTagged(puppet.GetEntityID(), n"CB_Guard") {
    CBGuardBodyDied(sysE, game, puppet);
    return;
  }
  // One of the crew on a corner of the crew's streets (Reactions/CrewLoiter.reds): hurt, never a kill of their old
  // gang's.
  if IsDefined(sysE) && IsDefined(desD) && desD.IsTagged(puppet.GetEntityID(), n"CB_Loiter") {
    CBLoiterBodyDied(sysE, game, puppet);
    return;
  }
  // One of the crew at home in the stronghold (Reactions/CrewHQ.reds): hurt, never a kill of their old gang's.
  if IsDefined(sysE) && IsDefined(desD) && desD.IsTagged(puppet.GetEntityID(), n"CB_Home") {
    CBHomeBodyDied(sysE, game, puppet);
    return;
  }
  // One of V's own crew (Reactions/Crew.reds): theirs to handle, and never a kill of their old gang's. One who turned
  // on V goes on through the rest, as anybody does (a Rival's death, if they became one).
  if IsDefined(sysE) && IsDefined(desD)
     && (desD.IsTagged(puppet.GetEntityID(), n"CB_Own") || desD.IsTagged(puppet.GetEntityID(), n"CB_Turned")) {
    if CBCrewBodyDied(sysE, game, puppet) {
      return;
    }
  }
  // Killed by one of V's crew: their gang thinks less of the crew (Reactions/CrewBanner.reds). Never a spar.
  let crewKiller = 0;
  if IsDefined(sysE) && IsDefined(desD) && puppet.cbLastHitByOther && puppet.IsAttached() {
    let crewHand = puppet.cbLastAttacker;
    if IsDefined(crewHand) && crewHand.IsAttached() && desD.IsTagged(crewHand.GetEntityID(), n"CB_Own")
       && !desD.IsTagged(crewHand.GetEntityID(), n"CB_Turned") && !desD.IsTagged(crewHand.GetEntityID(), n"CB_Spar") {
      CBCrewStandingShift(game, CBClassifyFaction(puppet), -CBConfig.CrewStandKill());
      crewKiller = CBCrewMemberOfBody(CBCrewBook.Get(game), crewHand.GetEntityID());
      if crewKiller > 0 {
        CBCrewLifeKill(game, crewKiller);
      }
    }
  }
  if IsDefined(sysE) && (puppet.cbCrewPaired || crewKiller > 0) {
    CBCrewNoteEnemyDown(sysE, game, puppet, crewKiller);
  }
  // Somebody who killed one of V's crew, killed by V.
  if IsDefined(sysE) && puppet.cbKilledCrew > 0 && puppet.cbDamagedByPlayer {
    CBCrewAvenged(sysE, game, puppet.cbKilledCrew);
  }
  // One of the hunters' ladder (Spawn/Bounty.reds).
  if IsDefined(sysE) && IsDefined(desD) && desD.IsTagged(puppet.GetEntityID(), n"CB_Bounty") {
    CBBountyHunterDied(sysE, game, puppet);
  } else {
    // One of a crew picked off by V with nobody seeing V (Narrative/Telling.reds, [80]).
    if IsDefined(sysE) && IsDefined(desD) && puppet.cbDamagedByPlayer
       && (desD.IsTagged(puppet.GetEntityID(), n"CB_Squad") || desD.IsTagged(puppet.GetEntityID(), n"CB_Escort")) {
      CBPanicInDark(sysE, game, puppet);
    }
  }
  // Still waiting at their place when they went down: they never got into the fight at all
  // (Rivals/Whereabouts.reds). Read before anything below can change the body's tags.
  let caughtWaiting = IsDefined(desD) && desD.IsTagged(puppet.GetEntityID(), n"CB_Lair");
  // Any death cancels a pending escape: this enemy did not get away (spec §10.2). If it
  // was the Rival hunting V, V just slew it.
  if IsDefined(sysE) {
    sysE.DropEscapeeByEntity(puppet.GetEntityID());
    let desE = GameInstance.GetDynamicEntitySystem();
    // Tagged is the normal case and can use the whole resolution chain.
    let tagged = IsDefined(desE) && desE.IsTagged(puppet.GetEntityID(), n"CB_Rival");
    let slain = tagged ? CBResolveSlainRival(sysE, puppet)
                       : CBFindRivalByBody(sysE, puppet.GetEntityID());
    // Their encounter was already over and the body was still here: put down and left breathing, or got away, and
    // finished after all - knocked out, then run over. That is the Rival dead, not a stranger.
    let former = false;
    if !IsDefined(slain) && !tagged {
      let formerId = sysE.TakeFormerRivalBody(puppet.GetEntityID());
      let was = formerId > 0 ? sysE.FindRivalById(formerId) : null;
      if IsDefined(was) && (was.state == EnumInt(ECBRivalState.Active) || was.state == EnumInt(ECBRivalState.Hunting)
                            || was.state == EnumInt(ECBRivalState.Debtor)) {
        slain = was;
        former = true;
      }
    }
    // Their chair, read before the hierarchy fills it again.
    let slainRole = IsDefined(slain) ? CBRivalRole(sysE, slain) : CBRoleNone();
    if IsDefined(slain) || tagged {
      wasRival = true;
      if IsDefined(slain) {
        sysE.SetRivalDeathByV(puppet.cbDamagedByPlayer);   // a power struggle asks (Spawn/StreetEvents.reds)
        CBRivalSlain(sysE, game, slain, CBGameSeconds(game), CBEventDistrict(sysE, game), puppet.cbDamagedByPlayer);
        sysE.SetRivalDeathByV(false);
        // A price they put up dies with them, and a leader a corporation wanted gone is paid for (Spawn/Bounty.reds).
        CBBountyPosterSlain(sysE, game, slain, slainRole == CBRoleLeader(), puppet.cbDamagedByPlayer);
        // Last words, a trophy, a bond answered, and how it ended (Rivals/RivalMoments.reds).
        CBRivalFell(sysE, game, puppet, slain, puppet.cbDamagedByPlayer);
        CBCrewRivalFell(sysE, game, slain, puppet.cbDamagedByPlayer);   // one who killed V's own, answered
        CBMapRemember(sysE, game, CBMemRivalFell(), puppet.GetWorldPosition(), slain.id, slain.faction, n"", n"",
                      puppet.cbDamagedByPlayer);   // the map remembers where (UI/MapPins.reds)
        CBOweFuneral(game, slain.faction, puppet.cbDamagedByPlayer);   // their people bury them (Spawn/StreetEvents.reds)
        if puppet.cbDamagedByPlayer {
          CBTerrorDeed(sysE, CBConfig.TerrorRival());
        }
        // V's kill: the bounty, and what they carried (Spawn/Loot.reds).
        if puppet.cbDamagedByPlayer {
          CBPayRivalBounty(sysE, game, slain, slainRole);
          let rivalIconic = (slain.rank >= 4 || slainRole == CBRoleLeader()) ? CBConfig.LootIconicChanceRival() : 0.0;
          if CBRivalSignatureKind(slain) > 0 {
            rivalIconic += CBConfig.LootIconicSignatureBonus();
          }
          CBScheduleLoot(sysE, game, puppet, CBLootTierRival(slain, slainRole), rivalIconic);
          // And V caught them before they knew V was there: an ambush, on top of the kill.
          if caughtWaiting {
            CBLairAmbushed(sysE, game, slain);
          }
        }
      }
      if !former {
        // Shared with the escape and mercy endings, so all three clear the same things. The
        // marker is already off this puppet from the top of this function; this clears the
        // encounter slot and forgets the body.
        CBCloseRivalEncounter(sysE, game, slain, puppet);
        // Do not delete the entity from inside its own death handler - the engine is still tearing this puppet down and
        // destroying it here frees it underneath that work.
        sysE.RequestRivalSweep();
      }
    }
    // Putting a gang's apex enforcer down is a trophy worth keeping (spec §9.9). Only counts
    // when V actually had a hand in it.
    if IsDefined(desE) && puppet.cbDamagedByPlayer && desE.IsTagged(puppet.GetEntityID(), n"CB_Apex") {
      let st = sysE.GetStats();
      if IsDefined(st) {
        st.apexKills += 1;
      }
      CBScheduleLoot(sysE, game, puppet, CBLootTierApex(), CBConfig.LootIconicChanceApex());
      // The last of the squad: their enemies pay for it.
      if CBCountLiveOrSpawningExcept(game, n"CB_Apex", puppet.GetEntityID()) == 0 {
        CBFileLog(sysE, n"ApexBeaten", CBGameSeconds(game), CBEventDistrict(sysE, game), CBClassifyFaction(puppet), 0.0);
        CBPayApexBounty(sysE, game);
        CBTerrorDeed(sysE, CBConfig.TerrorApexSquad());
        // Their best, all four, put down: the gang feels it (Model/Territory.reds).
        CBWeakenGang(sysE, game, CBClassifyFaction(puppet), CBConfig.GangLossApexSquad(), n"", true);
      }
    }
    // A gang's best at a sit-down carries what its apex squad does. Not counted as an apex kill, and no
    // bounty: that is for the apex squad itself.
    if IsDefined(desE) && puppet.cbDamagedByPlayer && CBIsMeetApex(desE, puppet.GetEntityID()) {
      CBScheduleLoot(sysE, game, puppet, CBLootTierApex(), CBConfig.LootIconicChanceApex());
    }
    // Crew, escorts and scouts carry what the game gives any ganger, on their bodies: Their reward is the body and the
    // crew's bounty; the extra into V's pockets is for the ones who matter (Rivals, apex squads, a gang's best).
    let squadApex = sysE.ActiveSquadHasApex();
    // A bounty hunter is CB_Squad for the lists, and nobody's crew (Spawn/Bounty.reds).
    let crewBody = IsDefined(desE) && !desE.IsTagged(puppet.GetEntityID(), n"CB_Bounty")
                   && (desE.IsTagged(puppet.GetEntityID(), n"CB_Squad")
                       || (squadApex && desE.IsTagged(puppet.GetEntityID(), n"CB_Apex")));
    if crewBody && CBWarFightCrew(game, sysE.GetActiveSquadFaction()) {
      CBWarCrewDown(game, puppet);   // one of a war fight's wave (Reactions/GangWarFight.reds)
    }
    if crewBody && NotEquals(sysE.GetActiveSquadFaction(), n"") {
      CBSquadLostOne(sysE, game, puppet.GetEntityID());   // losing badly, they may pull back (Spawn/Regroup.reds)
    }
    if crewBody && NotEquals(sysE.GetActiveSquadFaction(), n"")
       && CBCountLiveOrSpawningExcept(game, n"CB_Squad", puppet.GetEntityID(), n"CB_Bounty") == 0
       && (!squadApex || CBCountLiveOrSpawningExcept(game, n"CB_Apex", puppet.GetEntityID()) == 0) {
      CBOnCrewBeaten(sysE, game, sysE.GetActiveSquadFaction());
    }
  }

  if !puppet.cbDamagedByPlayer {
    return;   // not V's kill (spec §7.1.2)
  }
  let rt = CyberbaneRuntime.Get();
  if IsDefined(rt) && !rt.IsEnabled() {
    return;
  }
  let sys = CyberbaneSystem.Get(game);
  if !IsDefined(sys) {
    return;
  }

  // Keep the Renown floor current with V's Street Cred.
  sys.GetScore().SetStreetCred(CBPlayerStreetCred(game));

  let info = CBBuildKillInfo(sys, game, puppet, true);

  // They were put down alive earlier and V has now finished them. A burn or a poison V started before they went down
  // is not V finishing them: the mercy stands.
  // A cyberpsycho counted as pacified, then killed: not pacified after all.
  if puppet.cbPsychoCounted && !CBDiedOfLingering(puppet) {
    puppet.cbPsychoCounted = false;
    let ps = sys.GetStats();
    if IsDefined(ps) && ps.psychosPacified > 0 {
      ps.psychosPacified -= 1;
    }
  }
  if puppet.cbSparedLogged && puppet.cbMercyScored && !CBDiedOfLingering(puppet) {
    CBRevokeMercy(sys, info.faction, puppet.cbMercyInfo, puppet.cbMercyPsycho);
    puppet.cbMercyScored = false;
    puppet.cbMercyInfo = null;
  }

  let tierBefore = sys.GetLastNotifiedTier();
  CBApplyKill(sys, info);
  if info.lethal {
    CBCrewWarNoteVKill(sys, game, info.faction);   // V in the crew's war on them (Reactions/CrewLife.reds)
    CBRankOnVKill(sys, game, info);                // one of V's own gang, in cold blood (Reactions/GangRank.reds)
  }
  // Already counted in this fight as somebody down; now they are a body. Not a second person.
  CBEncounterRecordKill(sys, info, puppet.cbSparedLogged);
  // The car and the gun somebody saw V fight with (Model/StreetBook.reds).
  CBNoteKnownBy(game, info);

  // Nearby squad-mates may lose their nerve and run (spec §9.4).
  CBMoraleOnKill(sys, game, info);
  let tierAfter = EnumInt(sys.GetScore().GetTier());
  if tierAfter != tierBefore {
    if tierAfter > tierBefore && CBMessagesOn() {
      CBHearsayFromContact(game, CBTf(n"Cyberbane-CombatSignals-PeopleHaveStoppedAskingWhoYou", [CBTierName(tierAfter)]), n"");
    }
    sys.SetLastNotifiedTier(tierAfter);
  }

  // Titles mostly trigger off kills/stats, so evaluate promptly here as well as
  // on the slow tick.
  CBEvaluateTitles(sys, game);

  // Notable kills the city remembers: gang bosses and MaxTac (spec §7, §9.10).
  if info.lethal && CBMessagesOn() {
    if info.victimClass == EnumInt(ECBVictimClass.Boss) {
      CBHearsayFromStreet(game, CBT(n"Cyberbane-CombatSignals-YouTookDownSomebodyWhoMattered"), n"BossKill");
    } else {
      if info.victimClass == EnumInt(ECBVictimClass.MaxTac) {
        CBHearsayFromStreet(game, CBT(n"Cyberbane-CombatSignals-YouPutDownAMaxTacOperative"), n"MaxTacDown");
      }
    }
  }

  // Boss kills spread across districts as rumors (spec §8.5).
  if info.lethal && info.victimClass == EnumInt(ECBVictimClass.MaxTac) {
    CBTerrorDeed(sys, CBConfig.TerrorMaxTac());
  }
  if info.lethal && info.victimClass == EnumInt(ECBVictimClass.Boss) {
    CBOweFuneral(game, info.faction, true);   // past the gate above: V's kill
    CBTerrorDeed(sys, CBConfig.TerrorBoss());
    CBCreateRumor(sys, game, n"BossKill", 15.0, info.district, info.faction, info.witnessed);
    // A boss the story wrote (Oda, Royce) dies where the story put them: not a street corner to remember.
    if !info.victimIsUnique {
      CBRememberPlace(sys, game, n"BossKill", info.faction, info.district, info.position);
    }
    if info.witnessed {
      CBFileLog(sys, n"BossKill", info.at, info.district, info.faction, 0.0);
    }
  }
  // One of an apex squad, when somebody saw it: the file is what people passed on.
  let desApex = GameInstance.GetDynamicEntitySystem();
  if info.lethal && info.witnessed && IsDefined(desApex)
     && desApex.IsTagged(puppet.GetEntityID(), n"CB_Apex") {
    CBFileLog(sys, n"ApexDown", info.at, info.district, info.faction, 0.0);
    CBRememberPlace(sys, game, n"ApexDown", info.faction, info.district, info.position);
  }
  if info.lethal && info.victimClass == EnumInt(ECBVictimClass.MaxTac) {
    CBRememberPlace(sys, game, n"MaxTacDown", n"", info.district, info.position);
  }

  // Avenger Rival (spec §10.2): killing an Officer or Boss can summon an avenger
  // from that faction who hunts V.
  // A Rival's death has already had its say about who comes next (CBRivalSlain).
  if info.lethal && !wasRival && NotEquals(info.faction, n"")
     && (info.victimClass == EnumInt(ECBVictimClass.Boss) || info.victimClass == EnumInt(ECBVictimClass.Officer)) {
    if CBRivalRoll(sys, "avenger", CBConfig.RivalChanceAvenger(), info.recordID, true, info.faction) {
      // Once the fight is over (Rivals/Births.reds).
      CBRivalAfterFight(sys, game, info.faction, info.recordID, n"", ECBRivalSource.Avenger,
                        info.district, info.at, null, 0, "");
    }
  }
}

// Map the victim's affiliation to a Cyberbane faction id (n"" if unmapped). Whose this body is, worked out once per
// body.
@addField(ScriptedPuppet)
public let cbFactionKnown: Bool;

@addField(ScriptedPuppet)
public let cbFaction: CName;

func CBClassifyFaction(puppet: ref<ScriptedPuppet>) -> CName {
  if puppet.cbFactionKnown {
    return puppet.cbFaction;
  }
  let content = CBContent(puppet.GetGame());
  if !IsDefined(content) {
    return n"";   // not known yet, and not remembered
  }
  let faction = CBClassifyFactionNow(puppet, content);
  puppet.cbFaction = faction;
  puppet.cbFactionKnown = true;
  return faction;
}

func CBClassifyFactionNow(puppet: ref<ScriptedPuppet>, content: ref<CyberbaneContent>) -> CName {
  let rec = puppet.GetRecord();
  if !IsDefined(rec) {
    return n"";
  }
  let aff = rec.Affiliation();
  let faction = IsDefined(aff) ? content.FactionForAffiliation(aff.EnumName()) : n"";
  // Nobody's by affiliation: a gang the game knows only by its attitude group (the Scrappers). The record's base group,
  // never the live one, which a quest can change for a scene.
  if Equals(faction, n"") {
    faction = content.FactionForAttitude(rec.BaseAttitudeGroup());
  }
  // MaxTac is not an affiliation. gamedataAffiliation has no such value and every MaxTac record is Factions.NCPD, so
  // nobody was ever classed as MaxTac: their kills scored as cops, MaxTac's Problem could not be earned, and every
  // "MaxTac holds its ground" test here was reading a name that never turned up.
  if Equals(faction, n"NCPD") && CBRecordIsMaxTac(rec, puppet.GetRecordID()) {
    return n"MaxTac";
  }
  return faction;
}

// Three doors, because the game marks them three ways: the rarity on the ones sent from an AV, a
// tag on the ones a quest placed, and the record's own name on the rest.
func CBRecordIsMaxTac(rec: wref<Character_Record>, id: TweakDBID) -> Bool {
  if !IsDefined(rec) {
    return false;
  }
  let rarity = rec.Rarity();
  if IsDefined(rarity) && Equals(rarity.Type(), gamedataNPCRarity.MaxTac) {
    return true;
  }
  return rec.TagsContains(n"MaxTac_NotPrevention")
      || StrContains(StrLower(TDBID.ToStringDEBUG(id)), "maxtac");
}

// Is this one of Night City's cyberpsychos?
func CBIsCyberpsycho(puppet: ref<ScriptedPuppet>) -> Bool {
  if CBRecordIsSightingCyberpsycho(puppet.GetRecordID()) {
    return true;
  }
  let id = TDBID.ToStringDEBUG(puppet.GetRecordID());
  if Equals(id, "") {
    return false;
  }
  return StrContains(id, "cyberpsycho") || StrContains(id, "Cyberpsycho");
}

// Classify the victim (spec §7.1.2). Rival is handled by its own path; this covers
// Cyberpsycho, MaxTac, Cop, Civilian, Corpo and the rarity tiers.
func CBClassifyVictim(puppet: ref<ScriptedPuppet>, faction: CName) -> Int32 {
  if Equals(faction, n"MaxTac") {
    return EnumInt(ECBVictimClass.MaxTac);
  }
  if CBIsCyberpsycho(puppet) {
    return EnumInt(ECBVictimClass.Cyberpsycho);
  }
  if Equals(faction, n"NCPD") {
    return EnumInt(ECBVictimClass.Cop);
  }
  // Somebody with no gang whom the game itself reacts to as a civilian is one, crowd or not.
  if Equals(faction, n"") && (puppet.IsCrowd() || puppet.IsCharacterCivilian()) {
    return EnumInt(ECBVictimClass.Civilian);
  }
  if Equals(faction, n"Arasaka") || Equals(faction, n"Militech") || Equals(faction, n"KangTao") {
    return EnumInt(ECBVictimClass.Corpo);
  }
  let rec = puppet.GetRecord();
  if IsDefined(rec) {
    let rarity = rec.Rarity();
    if IsDefined(rarity) {
      let t = rarity.Type();
      if Equals(t, gamedataNPCRarity.Boss) {
        return EnumInt(ECBVictimClass.Boss);
      }
      if Equals(t, gamedataNPCRarity.Elite) {
        return EnumInt(ECBVictimClass.Elite);
      }
      if Equals(t, gamedataNPCRarity.Officer) {
        return EnumInt(ECBVictimClass.Officer);
      }
    }
  }
  return EnumInt(ECBVictimClass.Ganger);
}

// First-pass method classification from the attack type (spec §7.1.2). Which scar an attack leaves.
public func CBScarBitFor(attackType: gamedataAttackType) -> Int32 {
  if Equals(attackType, gamedataAttackType.Hack) {
    return CBScarFried();
  }
  if Equals(attackType, gamedataAttackType.Explosion) {
    return CBScarBurned();
  }
  if Equals(attackType, gamedataAttackType.Melee) {
    return CBScarCut();
  }
  return CBScarShot();
}

// Undo the credit a settled non-lethal takedown was given, because V went back and killed them.
public func CBRevokeMercy(sys: ref<CyberbaneSystem>, faction: CName, opt mercy: ref<CBKillInfo>,
                          opt psycho: Bool) -> Void {
  if !IsDefined(sys) {
    return;
  }
  sys.AddCode(-1.0);
  let stats = sys.GetStats();
  if IsDefined(stats) && stats.nonLethal > 0 {
    stats.nonLethal -= 1;
  }
  if IsDefined(stats) && psycho && stats.psychosPacified > 0 {
    stats.psychosPacified -= 1;
  }
  if IsDefined(mercy) && mercy.stealth && NotEquals(mercy.district, n"") {
    let ds = sys.EnsureDistrict(mercy.district);
    if IsDefined(ds) && ds.quietTakedowns > 0 {
      ds.quietTakedowns -= 1;
    }
  }
  if NotEquals(faction, n"") {
    let fs = sys.FindFaction(faction);
    if IsDefined(fs) && fs.spared > 0 {
      fs.spared -= 1;
    }
  }
}

public func CBMethodBlade() -> Int32 = 1
public func CBMethodBlunt() -> Int32 = 2
public func CBMethodFists() -> Int32 = 4
public func CBMethodFirearm() -> Int32 = 8
public func CBMethodQuickhack() -> Int32 = 16
public func CBMethodExplosive() -> Int32 = 32
// Set by the takedown hook rather than by the weapon, because it is about how V finished
// somebody rather than what they were holding. It rides alongside one of the five above.
public func CBMethodFinisher() -> Int32 = 64

// The methods above are bit values, not bit positions, so they are tested and added with these and never with
// CBMaskHas/CBMaskSet (which take a position).
public func CBMethodHas(mask: Int32, method: Int32) -> Bool {
  return method != 0 && (mask & method) != 0;
}

public func CBMethodAdd(mask: Int32, method: Int32) -> Int32 {
  return mask | method;
}

// What this blow actually was.
func CBMethodMaskFor(ad: ref<AttackData>) -> Int32 {
  if !IsDefined(ad) {
    return 0;
  }
  let at = ad.GetAttackType();
  if AttackData.IsHack(at) {
    return CBMethodQuickhack();
  }
  if AttackData.IsExplosion(at) || AttackData.IsPressureWave(at) {
    return CBMethodExplosive();
  }
  if AttackData.IsMelee(at) || AttackData.IsQuickMelee(at) || AttackData.IsStrongMelee(at) {
    let weapon = ad.GetWeapon();
    if !IsDefined(weapon) {
      return CBMethodFists();   // no weapon object at all: bare hands
    }
    if WeaponObject.IsFists(weapon.GetItemID()) {
      return CBMethodFists();
    }
    if weapon.IsBlade() {
      return CBMethodBlade();
    }
    if weapon.IsBlunt() {
      return CBMethodBlunt();
    }
    return CBMethodFists();
  }
  return CBMethodFirearm();
}

func CBSetMethodFlags(info: ref<CBKillInfo>, mask: Int32) -> Void {
  info.mBlade = CBMethodHas(mask, CBMethodBlade());
  info.mBlunt = CBMethodHas(mask, CBMethodBlunt());
  info.mFists = CBMethodHas(mask, CBMethodFists());
  info.mFirearm = CBMethodHas(mask, CBMethodFirearm());
  info.mQuickhack = CBMethodHas(mask, CBMethodQuickhack());
  info.mExplosive = CBMethodHas(mask, CBMethodExplosive());
  info.mFinisher = CBMethodHas(mask, CBMethodFinisher());
}

// One classified incident, lethal or not.
public func CBBuildKillInfo(sys: ref<CyberbaneSystem>, game: GameInstance,
                            puppet: ref<ScriptedPuppet>, lethal: Bool) -> ref<CBKillInfo> {
  let info = new CBKillInfo();
  info.victimEntityId = puppet.GetEntityID();
  info.recordID = puppet.GetRecordID();
  info.faction = CBClassifyFaction(puppet);
  info.victimClass = CBClassifyVictim(puppet, info.faction);
  info.lethal = lethal;
  info.instigatorIsPlayer = true;
  // Never keep a story character as a spawn template.
  info.victimIsUnique = puppet.IsQuest()
                     || ScriptedPuppet.IsPlayerCompanion(puppet)
                     || CBRecordIsUniqueCharacter(puppet.GetRecordID());
  info.district = CBEventDistrict(sys, game);
  info.position = puppet.GetWorldPosition();
  let witnesses = CBCountWitnesses(sys, info.position, info.victimEntityId);
  // People saw it, but if V's face is covered they cannot say who did it, so nothing attaches to V's name. That is what
  // `witnessed` governs: renown, standing damage and whether a story can name anybody.
  info.witnessed = witnesses > 0 && !CBPlayerMasked(game);
  // Stealth stays literal: it is about whether anyone was there at all, and it feeds the quiet takedown count rather
  // than attribution.
  let you = GetPlayer(game);
  info.loud = IsDefined(you) && you.IsInCombat();
  info.stealth = witnesses == 0 && !info.loud;
  info.at = CBGameSeconds(game);
  CBSetMethodFlags(info, puppet.cbLastMethodMask);
  info.weaponRecord = puppet.cbLastWeaponRecord;
  info.sergeant = puppet.cbSergeant;
  CBApiNoteKill(game, info, puppet.cbLastMethodMask);   // how it went, for add-ons asking about one body (API level 6)
  return info;
}
