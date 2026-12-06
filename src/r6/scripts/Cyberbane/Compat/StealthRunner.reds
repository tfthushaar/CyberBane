// Cyberbane - Stealthrunner
//
// Stealthrunner (Nexus 7616) scores how V works a gig. Its Hero objective is V getting the person in need out alive,
// with the people holding them put down (all of them on an NCPD gig, with its setting on). It keeps count of every Hero
// it gives in a saved stat of V's (PlayerPuppetPS.playthroughStats, at its HeroAward place), and takes one back when the
// person V saved is killed after. Cyberbane reads that count through reflection, so nothing here names anything of
// Stealthrunner's and nothing changes without it. Each Hero given is Conduct for V (StealthRunnerHeroCode), each one
// taken back is that Conduct gone again. Downing their people already counts for V's Conduct, and killing them in the
// fight costs none (Model/Reputation.reds).

public class CBSrProbe {
  public let state: Int32;   // 0 not looked yet, 1 found, 2 absent
  public let stats: ref<ReflectionProp>;

  public func Resolve() -> Bool {
    if this.state == 0 {
      this.state = 2;
      let c = Reflection.GetClass(n"PlayerPuppetPS");
      let p = IsDefined(c) ? c.GetProperty(CBSrStatsField()) : null;
      if IsDefined(p) && IsDefined(p.GetType()) && Equals(p.GetType().GetName(), n"array:Int32") {
        this.stats = p;
        this.state = 1;
        CBLog.Info(n"Street", "Stealthrunner found: its Hero objective counts for V's Conduct.");
      }
    }
    return this.state == 1;
  }
}

public func CBSrStatsField() -> CName = n"playthroughStats"

// Where the Hero count sits in that list: its HeroAward, the twelfth.
public func CBSrHeroStat() -> Int32 = 11

// The count V's Conduct has caught up with. On V, so a load (a new player) reads it afresh before anything counts.
@addField(PlayerPuppet)
public let cbSrHeroRead: Bool;

@addField(PlayerPuppet)
public let cbSrHeroSeen: Int32;

// V's persistent state, which the game keeps protected: in reach from a method of V's own.
@addMethod(PlayerPuppet)
public func CBPersistentOwner() -> ref<IScriptable> {
  return this.GetPS();
}

public func CBStealthRunnerTick(sys: ref<CyberbaneSystem>, game: GameInstance, player: ref<PlayerPuppet>) -> Void {
  if !IsDefined(sys) || !IsDefined(player) || sys.GetTickCount() % 5 != 3 {
    return;
  }
  // Stealthrunner counts nothing while V is somebody else (Johnny), and neither does this.
  if player.IsJohnnyReplacer() || player.IsReplacer() {
    return;
  }
  let rt = CyberbaneRuntime.Get();
  let probe = IsDefined(rt) ? rt.GetSrProbe() : null;
  if !IsDefined(probe) || !probe.Resolve() {
    return;
  }
  let owner = player.CBPersistentOwner();
  if !IsDefined(owner) {
    return;
  }
  let stats = FromVariant<array<Int32>>(probe.stats.GetValue(ToVariant(owner)));
  if ArraySize(stats) <= CBSrHeroStat() {
    return;
  }
  let hero = stats[CBSrHeroStat()];
  if !player.cbSrHeroRead {
    player.cbSrHeroRead = true;
    player.cbSrHeroSeen = hero;
    return;
  }
  let delta = hero - player.cbSrHeroSeen;
  if delta == 0 {
    return;
  }
  player.cbSrHeroSeen = hero;
  // Stealthrunner gives or takes back one Hero at a time. A bigger step is its stats loaded whole (an import, an ending
  // carried into a new playthrough): a new count to start from, nothing V did.
  if delta > 2 || delta < -2 {
    CBLog.Info(n"Street", "Stealthrunner's stats were loaded anew: its Hero count read afresh.");
    return;
  }
  sys.AddCode(CBConfig.StealthRunnerHeroCode() * Cast<Float>(delta));
  CBLog.Info(n"Street", s"Stealthrunner's Hero objective \(delta > 0 ? "won" : "taken back"): Conduct \(delta > 0 ? "up" : "down").");
  if delta > 0 && CBMessagesOn() {
    CBSystemNote(game, CBT(n"Cyberbane-StealthRunner-Hero"), 5.0);
  }
}
