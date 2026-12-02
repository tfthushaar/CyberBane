// Cyberbane - The boss health bar (spec §12)
//
// When the game fights a boss it puts a long red bar across the top of the screen with the
// name above it. An apex squad should get that treatment, because that bar is how the game
// tells you this one is different.

// Put this one on the bar.
public func CBShowBossBar(npc: ref<ScriptedPuppet>) -> Void {
  if !IsDefined(npc as NPCPuppet) || !CBThreatBarOn() {
    return;
  }
  // Already a boss or MaxTac by record: the game draws its own and ours would double up.
  let rarity = npc.GetNPCRarity();
  if Equals(rarity, gamedataNPCRarity.Boss) || Equals(rarity, gamedataNPCRarity.MaxTac) {
    return;
  }
  CBShowThreatBar(npc);
}

// Our own bar, pointed at this one.
public func CBShowThreatBar(npc: ref<ScriptedPuppet>) -> Void {
  let game = GetGameInstance();
  let sys = CyberbaneSystem.Get(game);
  if !IsDefined(sys) || !IsDefined(npc) {
    return;
  }
  let des = GameInstance.GetDynamicEntitySystem();
  if !IsDefined(des) {
    return;
  }
  let id = npc.GetEntityID();
  // A Rival is a person, so they get their name.
  let label = CBT(n"Cyberbane-BossBar-HUNTINGYOU");
  // The gang, always. Three lanes can fire for three different gangs, so without this a Scav
  // apex squad arriving while a Valentinos crew is still on you reads as one mixed squad.
  let name = CBBarFactionLabel(CBClassifyFaction(npc));
  if StrLen(name) == 0 {
    name = npc.GetDisplayName();
  }
  if des.IsTagged(id, n"CB_Apex") {
    let role: ECBApexRole;
    // The chair they were actually given, which is what their kit came from. Falling back to the record's own archetype
    // only when there is no seat on file.
    if !CBApexSeatRole(npc, role) {
      if !CBArchetypeRole(CBRecordArchetype(npc.GetRecordID()), role) {
        role = ECBApexRole.Assault;
      }
    }
    label = StrUpper(CBRoleName(role));
  }
  // One of the hunters' ladder by what they are and their own name: the bar read "HUNTING YOU" over the game's name for
  // their record, a stranger's, when the HUD line and the scanner already called them by theirs.
  if des.IsTagged(id, n"CB_Bounty") {
    label = CBT(n"Cyberbane-Bounty-BOUNTYHUNTER");
    let hunter = CBBountyScannerName(npc);
    if StrLen(hunter) > 0 {
      name = StrUpper(hunter);
    }
  }
  if des.IsTagged(id, n"CB_Rival") {
    label = CBT(n"Cyberbane-Whereabouts-RIVAL");
    // Whose body it is, first: a Rival who came with the active one carries their own name.
    let who = CBFindRivalByBody(sys, id);
    if !IsDefined(who) {
      who = sys.FindRivalById(sys.GetActiveRivalId());
    }
    if IsDefined(who) {
      name = CBRivalDisplayName(sys.GetContent(), who);
    }
    // The game's boss bar carries a Rival's name alone, the way it carries a boss's.
    sys.GetThreatBar().Track(npc, label + "   -   " + name, name);
    return;
  }
  sys.GetThreatBar().Track(npc, label + "   -   " + name, label + "   -   " + name);
}

// A hit between V and somebody: the bar follows the fight (UI/ThreatBar.reds). From the hit event, which runs on a worker
// thread, several at once: so only a note on the person, read by the bar on its own tick. The bar's lists were searched
// and written from here while its tick erased from them (crash rules: no shared state in a hit event).
@addField(ScriptedPuppet)
public let cbBarByVAt: Float;   // when V last hit them
@addField(ScriptedPuppet)
public let cbBarOnVAt: Float;   // when they last hit V

public func CBBarHit(p: ref<ScriptedPuppet>, byV: Bool, now: Float) -> Void {
  if !IsDefined(p) {
    return;
  }
  if byV {
    p.cbBarByVAt = now;
  } else {
    p.cbBarOnVAt = now;
  }
}

// Whether the game's boss bar has anybody on it, from the bar itself: whoever registers with it, a boss of the game's
// own or one of Cyberbane's, goes through these two.
@wrapMethod(BossHealthBarGameController)
private func RegisterToNewBoss(boss: ref<NPCPuppet>, useSilentUpdate: Bool) -> Void {
  wrappedMethod(boss, useSilentUpdate);
  CBGameBossBarUp(IsDefined(this.m_boss));
}

@wrapMethod(BossHealthBarGameController)
private func UnregisterPreviousBoss() -> Void {
  wrappedMethod();
  CBGameBossBarUp(IsDefined(this.m_boss));
}

func CBGameBossBarUp(up: Bool) -> Void {
  let sys = CyberbaneSystem.Get(GetGameInstance());
  if IsDefined(sys) {
    sys.GetThreatBar().GameBarUp(up);
  }
}

// The gang's name, as a bar wants it: no article, upper case. CBFactionLabel is written for
// prose ("the Valentinos"), which does not belong on a health bar.
func CBBarFactionLabel(id: CName) -> String {
  return StrUpper(CBFactionName(id));
}

// ---- The game's own boss bar for a Rival -----------------------------------------------------------------------------
//
// The game raises its boss bar only for a boss or MaxTac by rarity, and a Rival is neither: that rarity would take away
// what a Rival is (going down to be spared, takedowns, ragdolls), so the Rival stays as they are and Cyberbane hands
// them to the bar itself, through the bar's own register and fold. A boss of the game's own on the bar keeps it.

public class CBBossBarEvent extends Event {
  public let target: wref<NPCPuppet>;
  public let id: EntityID;
  public let name: String;
  public let show: Bool;
}

@addField(BossHealthBarGameController)
private let cbShownId: EntityID;

@addMethod(BossHealthBarGameController)
protected cb func OnCBBossBar(evt: ref<CBBossBarEvent>) -> Bool {
  if !IsDefined(evt) {
    return false;
  }
  let took = this.CBTakeRival(evt);
  let sys = CyberbaneSystem.Get(GetGameInstance());
  if IsDefined(sys) {
    sys.GetThreatBar().GameBarSays(evt.id, took);
  }
  return true;
}

@addMethod(BossHealthBarGameController)
private func CBTakeRival(evt: ref<CBBossBarEvent>) -> Bool {
  let none: EntityID;
  let target = evt.target;
  if !evt.show || !IsDefined(target) || !target.IsAttached() || !ScriptedPuppet.IsAlive(target) {
    this.CBLetRivalGo(evt.id);
    return false;
  }
  let id = target.GetEntityID();
  if IsDefined(this.m_boss) {
    let onBar = this.m_boss.GetEntityID();
    if Equals(onBar, id) {
      inkTextRef.SetText(this.m_bossName, evt.name);
      return true;
    }
    // Somebody else's on it: one of the game's own bosses keeps it.
    if !Equals(onBar, this.cbShownId) {
      this.cbShownId = none;
      return false;
    }
  }
  let unfold = !IsDefined(this.m_boss);
  this.UnregisterPreviousBoss();
  this.RegisterToNewBoss(target, false);
  inkTextRef.SetText(this.m_bossName, evt.name);
  this.cbShownId = id;
  this.m_root.SetVisible(true);
  if unfold {
    if IsDefined(this.m_foldAnimation) && this.m_foldAnimation.IsPlaying() {
      this.m_foldAnimation.UnregisterFromAllCallbacks(inkanimEventType.OnFinish);
      this.m_foldAnimation.Stop();
    }
    if !IsDefined(this.m_unfoldAnimation) || !this.m_unfoldAnimation.IsPlaying() {
      this.m_unfoldAnimation = this.PlayLibraryAnimation(n"unfold");
    }
  }
  return true;
}

@addMethod(BossHealthBarGameController)
private func CBLetRivalGo(id: EntityID) -> Void {
  let none: EntityID;
  if !EntityID.IsDefined(this.cbShownId) || !Equals(this.cbShownId, id) {
    return;
  }
  this.cbShownId = none;
  if IsDefined(this.m_boss) {
    if Equals(this.m_boss.GetEntityID(), id) {
      // Back to a boss of the game's own waiting for the bar, or folded away.
      if ArraySize(this.m_bossPuppets) > 0 && IsDefined(this.m_bossPuppets[0]) {
        this.ShowBossHealthBar(this.m_bossPuppets[0], true);
      } else {
        this.HideBossHealthBar();
      }
    }
    return;
  }
  // Gone from the world with the bar still on them: their health listener is let go by their id, as the bar's own
  // unregister has nobody left to ask.
  let pools = GameInstance.GetStatPoolsSystem(GetGameInstance());
  if IsDefined(pools) {
    pools.RequestUnregisteringListener(Cast<StatsObjectID>(id), gamedataStatPoolType.Health, this.m_statListener);
  }
  this.HideBossHealthBar();
}
