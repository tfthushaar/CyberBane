// Cyberbane - The law's view of V
//
// NCPD is one of Cyberbane's factions, with a standing on the Gangs page like any other. Nothing here touches the police:
// no heat, no prevention system, no officer's AI (crash rule 1). Its standing moves with what V does for the street, a
// Rival brought down or a cyberpsycho taken alive, and drops as it always has when V hurts officers. At Friendly or
// better it shows: officers say they owe V, one of them passes on a Rival's whereabouts once a day, off the record, and
// NCPD pays a bounty on every Rival V brings down.

public func CBLawFaction() -> CName = n"NCPD"

// The law itself: the police, by either name, and MaxTac. It fields no squads and keeps no Rivals, so nothing the law
// pays for can be one of its own.
public func CBIsTheLaw(faction: CName) -> Bool {
  return Equals(faction, n"NCPD") || Equals(faction, n"Police") || Equals(faction, n"MaxTac");
}

// NCPD counts V a friend: Friendly or better, with NCPD on in Mod Settings.
public func CBLawOwesV(sys: ref<CyberbaneSystem>) -> Bool {
  if !IsDefined(sys) || !CBFactionOn(CBLawFaction()) {
    return false;
  }
  let score = sys.GetScore();
  if !IsDefined(score) {
    return false;
  }
  let posture = score.GetPosture(CBLawFaction());
  return Equals(posture, ECBPosture.Allied) || Equals(posture, ECBPosture.Friendly);
}

// NCPD's view of V, moved by what V does for the street. Frozen reputation and NCPD switched off hold it.
public func CBLawStanding(sys: ref<CyberbaneSystem>, amount: Float) -> Void {
  if !IsDefined(sys) || CBReputationFrozen() || !CBFactionOn(CBLawFaction()) || amount == 0.0 {
    return;
  }
  let fs = sys.EnsureFaction(CBLawFaction());
  if IsDefined(fs) {
    fs.standing = ClampF(fs.standing + amount, -100.0, 100.0);
  }
}

// A cyberpsycho V put down alive (+1), or one of them V killed after all (-1): the count Psycho Whisperer is earned by
// and NCPD's view move together, at every place either is decided.
public func CBPsychoTakenAlive(sys: ref<CyberbaneSystem>, delta: Int32) -> Void {
  let st = IsDefined(sys) ? sys.GetStats() : null;
  if !IsDefined(st) || (delta < 0 && st.psychosPacified <= 0) {
    return;
  }
  st.psychosPacified += delta;
  CBLawStanding(sys, CBConfig.LawPsychoStanding() * Cast<Float>(delta));
}

// V brought a Rival down (CBRivalSlain, the one place that is decided). A friend of NCPD's is paid its bounty a few
// seconds later, once the world is settled: never inside the death that called this.
public func CBLawOnRivalSlain(sys: ref<CyberbaneSystem>, game: GameInstance, r: ref<CBRival>) -> Void {
  // One of the law's own, from a save made before CBCreateRival refused them: nothing to pay for.
  if !IsDefined(r) || CBIsTheLaw(r.faction) {
    return;
  }
  let owed = CBLawOwesV(sys);   // a friend already: the standing this Rival earns does not pay for itself
  CBLawStanding(sys, CBConfig.LawRivalStanding());
  let ds = GameInstance.GetDelaySystem(game);
  if !owed || !IsDefined(ds) {
    return;
  }
  let cb = new CBLawBountyCallback();
  cb.game = game;
  cb.amount = CBReward(CBConfig.LawBountyBase() + CBConfig.LawBountyPerRank() * Max(r.rank, 1));
  cb.name = CBRivalDisplayName(sys.GetContent(), r);
  ds.DelayCallback(cb, CBConfig.LawBountyDelay(), false);
}

public class CBLawBountyCallback extends DelayCallback {
  public let game: GameInstance;
  public let amount: Int32;
  public let name: String;
  public let tries: Int32;

  public func Call() -> Void {
    let sys = CyberbaneSystem.Get(this.game);
    if !IsDefined(sys) || this.amount <= 0 {
      return;
    }
    // A load, a menu or V down: asked again a little later, a few times.
    if !CBWorldStable(this.game) {
      let ds = GameInstance.GetDelaySystem(this.game);
      if this.tries < 5 && IsDefined(ds) {
        let again = new CBLawBountyCallback();
        again.game = this.game;
        again.amount = this.amount;
        again.name = this.name;
        again.tries = this.tries + 1;
        ds.DelayCallback(again, CBConfig.LawBountyDelay(), false);
      }
      return;
    }
    CBStreetGiveMoney(this.game, this.amount);
    CBFileLog(sys, n"LawBounty", CBGameSeconds(this.game), sys.GetCurrentDistrict(), CBLawFaction(), Cast<Float>(this.amount));
    if CBMessagesOn() {
      CBSystemNote(this.game, CBTf(n"Cyberbane-Law-BountyPaid", [s"\(this.amount)", this.name]), 6.0);
    }
    CBLog.Info(n"Rep", s"NCPD paid V a bounty of \(this.amount) for a Rival.");
  }
}

// The Rival an officer who owes V will name, or null: once a day across every officer, and only a Rival whose
// whereabouts can be had now (the same test a ganger's price goes by).
public func CBLawTipRival(sys: ref<CyberbaneSystem>, game: GameInstance, t: ref<CBTalkTarget>) -> ref<CBRival> {
  if !IsDefined(sys) || !t.cop || !CBHideoutsOn() || !CBLawOwesV(sys) {
    return null;
  }
  let tally = CBTalkTallyFor(sys, game, CBLawFaction());
  if !IsDefined(tally) || tally.leaks >= CBConfig.LawTipsPerDay() {
    return null;
  }
  return CBTalkRivalForFaction(sys, game, n"");
}

// The officer's answer: the lead, through the same path a bought one takes, off the record and free.
public func CBLawTipAnswer(sys: ref<CyberbaneSystem>, game: GameInstance, player: ref<PlayerPuppet>, t: ref<CBTalkTarget>) -> ref<CBTalkAnswer> {
  let r = CBLawTipRival(sys, game, t);
  if !IsDefined(r) {
    return CBTalkSay(CBT(n"Cyberbane-Law-TipNothing"), n"");
  }
  return CBTalkSay(CBT(n"Cyberbane-Law-TipOffTheRecord") + " " + CBTalkGiveLead(sys, game, player, t, r, false), n"");
}

// An officer's hello to a friend of NCPD's.
public func CBLawGreet() -> String {
  return CBPick3(CBT(n"Cyberbane-Law-GreetOweYou"), CBT(n"Cyberbane-Law-GreetHeardAboutYou"), CBT(n"Cyberbane-Law-GreetKeepItUp"));
}
