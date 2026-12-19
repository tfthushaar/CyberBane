// Cyberbane - Netrunning
//
// What a cyberdeck gets V on the street: the account of a ganger who gave up, a cut of a stronghold's money through its
// network, and a robot V set friendly walking at V's side while the hack holds.

public func CBNetrunningOn() -> Bool {
  let rt = CyberbaneRuntime.Get();
  return !IsDefined(rt) || !rt.HasSettings() || rt.GetSettings().netrunning;
}

public func CBHasDeck(player: ref<PlayerPuppet>) -> Bool {
  return IsDefined(player) && EquipmentSystem.IsCyberdeckEquipped(player);
}

// ---- A ganger's account ----------------------------------------------------------------------------------------

public func CBTalkActBreachAccount() -> Int32 = 86

// Emptied once; they have nothing left after that.
@addField(ScriptedPuppet)
public let cbBreached: Bool;

// Offered beside the ransom (Reactions/Allies.reds, CBAllyTalkLines) to somebody with their hands up.
public func CBBreachAccountLine(game: GameInstance, t: ref<CBTalkTarget>) -> ref<CBTalkLine> {
  if !CBNetrunningOn() || t.npc.cbBreached || !CBHasDeck(GetPlayer(game)) {
    return null;
  }
  return CBTalkMakeLine(CBT(n"Cyberbane-Netrunning-SayBreach"), CBTalkActBreachAccount(), t"ChoiceCaptionParts.JackInIcon");
}

// What one of them carries: more the higher they stand in the gang, and more as V goes up in the world, the way loot does.
func CBBreachAccountTake(game: GameInstance, p: ref<ScriptedPuppet>) -> Int32 {
  let mult = 1.0;
  let rec = p.GetRecord();
  let rarity = IsDefined(rec) ? rec.Rarity() : null;
  if IsDefined(rarity) {
    let t = rarity.Type();
    if Equals(t, gamedataNPCRarity.Trash) || Equals(t, gamedataNPCRarity.Weak) {
      mult = 0.5;
    }
    if Equals(t, gamedataNPCRarity.Rare) {
      mult = 1.5;
    }
    if Equals(t, gamedataNPCRarity.Officer) {
      mult = 2.0;
    }
    if Equals(t, gamedataNPCRarity.Elite) {
      mult = 3.0;
    }
    if Equals(t, gamedataNPCRarity.Boss) || Equals(t, gamedataNPCRarity.MaxTac) {
      mult = 5.0;
    }
  }
  return CBReward(Max(50, RoundF(CBConfig.BreachAccountBase() * mult * CBLootLevelScale(game) / 10.0) * 10));
}

public func CBBreachAccount(sys: ref<CyberbaneSystem>, game: GameInstance, player: ref<PlayerPuppet>, t: ref<CBTalkTarget>) -> ref<CBTalkAnswer> {
  let p = t.npc;
  if p.cbBreached {
    return CBTalkSay(CBT(n"Cyberbane-Netrunning-NothingLeft"), n"fear_beg");
  }
  // The deck can come out between the line being offered and picked.
  if !CBHasDeck(player) {
    return CBTalkSay(CBT(n"Cyberbane-Netrunning-NoDeck"), n"");
  }
  p.cbBreached = true;
  let amount = CBBreachAccountTake(game, p);
  CBStreetGiveMoney(game, amount);
  // Robbing somebody who gave up is not shooting them, but it is not nothing either.
  sys.AddCode(-CBConfig.BreachAccountCode());
  CBTalkSlight(sys, game, t.faction, CBConfig.BreachAccountStanding());
  CBSystemNote(game, CBTf(n"Cyberbane-Netrunning-YouTook", [s"\(amount)"]), 5.0);
  CBLog.Info(n"Talk", s"V emptied a surrendered ganger's account: \(amount).");
  return CBTalkSay(CBPick2(CBT(n"Cyberbane-Netrunning-Emptied1"), CBT(n"Cyberbane-Netrunning-Emptied2")), n"fear_beg");
}

// ---- A stronghold's network ------------------------------------------------------------------------------------

// The game tells whatever V breached that the breach is over: an access point (deviceBase.script,
// OnAccessPointMiniGameStatus; the access point's own handler passes it on) or a person, by Remote Breach
// (scriptedPuppet.script, the same event). Nothing is done there: V is marked as having breached, and where, and the
// stronghold's tick (Rivals/Strongholds.reds) settles it.
@addField(PlayerPuppet)
public let cbBreachSeen: Bool;

@addField(PlayerPuppet)
public let cbBreachAt: Vector4;

func CBNoteBreach(game: GameInstance, evt: ref<AccessPointMiniGameStatus>, at: Vector4) -> Void {
  if !IsDefined(evt) || NotEquals(evt.minigameState, HackingMinigameState.Succeeded) {
    return;
  }
  let player = GetPlayer(game);
  if IsDefined(player) {
    player.cbBreachAt = at;
    player.cbBreachSeen = true;
  }
}

@wrapMethod(Device)
protected cb func OnAccessPointMiniGameStatus(evt: ref<AccessPointMiniGameStatus>) -> Bool {
  wrappedMethod(evt);   // as a statement: never typed off what the game's event returns
  CBNoteBreach(this.GetGame(), evt, this.GetWorldPosition());
  return true;
}

@wrapMethod(ScriptedPuppet)
protected cb func OnAccessPointMiniGameStatus(evt: ref<AccessPointMiniGameStatus>) -> Bool {
  wrappedMethod(evt);   // as a statement: never typed off what the game's event returns
  CBNoteBreach(this.GetGame(), evt, this.GetWorldPosition());
  return true;
}

// The garrison is in the world (book.placedBase) and V breached something inside it: once for each Rival holding a
// place, a cut of the gang's money, a marker on each of the garrison, and the gang's grip on its ground loosened.
func CBStrongholdBreached(sys: ref<CyberbaneSystem>, game: GameInstance, book: ref<CBBaseBook>, pb: Int32, at: Vector4) -> Void {
  let h = book.HoldIndexOfBase(book.placedBase);
  if !CBNetrunningOn() || h < 0 || book.HoldRivalAt(h) == book.breachedRival
     || Vector4.Distance(at, book.BaseAt(pb)) > CBConfig.StrongholdBreachReach() {
    return;
  }
  book.breachedRival = book.HoldRivalAt(h);
  let gang = book.HoldGangAt(h);
  let place = CBBaseName(game, book.placedBase);
  CBTrackTagged(game, n"CB_Hold");
  CBWeakenGang(sys, game, gang, CBConfig.StrongholdBreachLoss(), n"", true);
  let pay = CBReward(CBConfig.StrongholdBreachPay());
  CBStreetGiveMoney(game, pay);
  CBSystemNote(game, CBTf(n"Cyberbane-Netrunning-StrongholdBreached", [place, CBCapFirst(CBFactionLabel(gang)), s"\(pay)"]), 8.0);
  CBLog.Info(n"Rivals", s"V breached a stronghold of \(NameToString(gang)).");
}

// ---- A robot set friendly --------------------------------------------------------------------------------------

// The game's Set Friendly hack (quickhackEffectors.script, SetFriendlyEffector) puts a drone or an android in V's squad
// and on V's side for as long as it lasts, then burns the drone out and shuts the android down. Cyberbane has it follow
// V meanwhile, on the same follower role a friendly gang's people get (CBMakeFollower). Drones and androids only: both
// have the game's follow behaviour (droneactions.tweak FollowComposite; an android moves as a person does). A mech has
// none. It is never one of the crew, and nothing about it is made tougher.
@addField(ScriptedPuppet)
public let cbHackedAlly: Bool;

@addField(ScriptedPuppet)
public let cbHackedQueued: Bool;

func CBHackedAllyKind(p: ref<ScriptedPuppet>) -> Bool {
  let t = p.GetNPCType();
  return Equals(t, gamedataNPCType.Drone) || Equals(t, gamedataNPCType.Android);
}

// Both events only queue a look on the next frame; the look reads whether the hack is still on, so an apply and a
// removal in the same frame come out right.
func CBQueueHackedAlly(p: ref<ScriptedPuppet>, evt: ref<StatusEffectEvent>) -> Void {
  if p.cbHackedQueued || !IsDefined(evt) || !IsDefined(evt.staticData)
     || NotEquals(evt.staticData.GetID(), t"BaseStatusEffect.SetFriendly") || !CBHackedAllyKind(p) {
    return;
  }
  let ds = GameInstance.GetDelaySystem(p.GetGame());
  if IsDefined(ds) {
    p.cbHackedQueued = true;
    let cb = new CBHackedAllyCallback();
    cb.puppet = p;
    ds.DelayCallbackNextFrame(cb);
  }
}

// NPCPuppet's own handlers, not ScriptedPuppet's: the game can hold an application back and pass it on later
// (NPCPuppet.script, ShouldDelayStatusEffectApplication), and these hear of it first.
@wrapMethod(NPCPuppet)
protected cb func OnStatusEffectApplied(evt: ref<ApplyStatusEffectEvent>) -> Bool {
  wrappedMethod(evt);   // as a statement: never typed off what the game's event returns
  CBQueueHackedAlly(this, evt);
  return true;
}

@wrapMethod(NPCPuppet)
protected cb func OnStatusEffectRemoved(evt: ref<RemoveStatusEffect>) -> Bool {
  wrappedMethod(evt);   // as a statement: never typed off what the game's event returns
  CBQueueHackedAlly(this, evt);
  return true;
}

public class CBHackedAllyCallback extends DelayCallback {
  public let puppet: wref<ScriptedPuppet>;

  public func Call() -> Void {
    let p = this.puppet;
    if !IsDefined(p) {
      return;
    }
    p.cbHackedQueued = false;
    let game = p.GetGame();
    if !CBNpcSafe(CyberbaneSystem.Get(game), p) {
      return;
    }
    if !StatusEffectSystem.ObjectHasStatusEffect(p, t"BaseStatusEffect.SetFriendly") {
      // Over, and forgotten before anything else is asked: an android is shut down with the hack, and one that was not
      // standing kept the mark and never followed when V hacked it again. A drone burnt out at the end keeps the role; it
      // goes with the body, as a fallen follower's does.
      let was = p.cbHackedAlly;
      p.cbHackedAlly = false;
      if was && !p.IsDead() && Equals(p.GetNPCType(), gamedataNPCType.Android) {
        CBDropFollowerRole(p);
      }
      return;
    }
    // On the role itself, not the mark: the game takes the follower role off every time the hack goes on (SetFriendlyEffector).
    // A quest's robot is the quest's: on a follower role it read as a story companion and held Cyberbane back.
    if CBStillStanding(p) && !CBOnFollowerRole(p) && CBNetrunningOn() && !p.IsQuest() && CBMakeFollower(p, GetPlayer(game)) {
      p.cbHackedAlly = true;
      CBLog.Info(n"Crew", "A robot V set friendly follows V while the hack lasts.");
    }
  }
}
