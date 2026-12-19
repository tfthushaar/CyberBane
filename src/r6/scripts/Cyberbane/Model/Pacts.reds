// Cyberbane - Districts shared with a friend
//
// A gang friendly with V can share a district with V's crew. Agreeing turns the gangs in the way on V, and the crew goes
// to war with them one after the other, the friend with them. Beaten, the district is split as agreed: the turf model
// (Model/Territory.reds, CBTurfShares), the holder, the map and the day's cut all follow from here. Now and then somebody
// comes back for it and the friend asks for help: V goes, or sends the crew, or lets them down.
//
// The wars are the crew's ordinary wars (Reactions/GangWar.reds), the help is the counterattack on the crew's corners
// (Reactions/CrewLife.reds) with the friend's people in it, and people sent are a crew job (Reactions/CrewJobs.reds).

// ---- The deals there are ------------------------------------------------------------------------------------------
//
// Saved by their number: a new one goes at the end, and none is ever taken out or moved.

public func CBPactRules() -> Int32 = 11

public func CBPactDistrict(rule: Int32) -> CName {
  switch rule {
    case 0: return n"Watson";
    case 1: return n"Watson";
    case 2: return n"Watson";
    case 3: return n"Westbrook";
    case 4: return n"Westbrook";
    case 5: return n"Heywood";
    case 6: return n"SantoDomingo";
    case 7: return n"Pacifica";
    case 8: return n"Pacifica";
    case 9: return n"Badlands";
    case 10: return n"Badlands";
    default: return n"";
  }
}

public func CBPactFriend(rule: Int32) -> CName {
  switch rule {
    case 0: return n"Maelstrom";
    case 1: return n"TygerClaws";
    case 2: return n"Mox";
    case 3: return n"TygerClaws";
    case 4: return n"Mox";
    case 5: return n"Valentinos";
    case 6: return n"SixthStreet";
    case 7: return n"VoodooBoys";
    case 8: return n"Animals";
    case 9: return n"Wraiths";
    case 10: return n"Aldecaldos";
    default: return n"";
  }
}

// What the friend keeps: nobody but the Mox gives an equal share.
func CBPactFriendShare(rule: Int32) -> Float {
  switch rule {
    case 2: return 0.5;
    case 4: return 0.5;
    case 5: return 0.7;
    case 6: return 0.7;
    case 7: return 0.7;
    default: return 0.6;
  }
}

// Who turns on V for it, one by one from 0; n"" past the last.
public func CBPactFoe(rule: Int32, k: Int32) -> CName {
  switch rule {
    case 0: return k == 0 ? n"Scavengers" : (k == 1 ? n"Mox" : (k == 2 ? n"TygerClaws" : n""));
    case 1: return k == 0 ? n"Scavengers" : (k == 1 ? n"Maelstrom" : n"");
    case 2: return k == 0 ? n"Scavengers" : (k == 1 ? n"Maelstrom" : (k == 2 ? n"TygerClaws" : n""));
    case 3: return k == 0 ? n"Scavengers" : (k == 1 ? n"Mox" : n"");
    case 4: return k == 0 ? n"Scavengers" : (k == 1 ? n"TygerClaws" : n"");
    case 7: return k == 0 ? n"Scavengers" : (k == 1 ? n"Animals" : n"");
    case 8: return k == 0 ? n"Scavengers" : (k == 1 ? n"VoodooBoys" : n"");
    case 9: return k == 0 ? n"Aldecaldos" : n"";
    case 10: return k == 0 ? n"Wraiths" : n"";
    default: return n"";
  }
}

func CBPactFoesMost() -> Int32 = 3

func CBPactHasFoe(rule: Int32, gang: CName) -> Bool {
  let k = 0;
  while k < CBPactFoesMost() {
    if IsNameValid(gang) && Equals(CBPactFoe(rule, k), gang) {
      return true;
    }
    k += 1;
  }
  return false;
}

// How much the crew has to count for on the street (CBCrewWeight, 0 to 100) before they would share with it.
func CBPactWeight(rule: Int32) -> Float {
  return rule == 0 ? CBConfig.PactWeightStrong() : CBConfig.PactWeight();
}

// ---- The book -----------------------------------------------------------------------------------------------------

public func CBPactFighting() -> Int32 = 1
public func CBPactSettled() -> Int32 = 2

// How one ends: V's word, the friend turned on, the war lost or walked away from, asked for help too often for nothing,
// and everything that is nobody's doing.
public func CBPactEndByV() -> Int32 = 1
public func CBPactEndTurned() -> Int32 = 2
public func CBPactEndLost() -> Int32 = 3
public func CBPactEndWalked() -> Int32 = 4
public func CBPactEndLetDown() -> Int32 = 5
public func CBPactEndQuiet() -> Int32 = 6

// The help asked for: none, asked (V can go, or send people), being fought with V there, the crew on its way.
public func CBPactHelpNone() -> Int32 = 0
public func CBPactHelpAsked() -> Int32 = 1
public func CBPactHelpHere() -> Int32 = 2
public func CBPactHelpSent() -> Int32 = 3

public class CBPactBook extends ScriptableSystem {
  private persistent let m_rule: array<Int32>;
  private persistent let m_state: array<Int32>;
  private persistent let m_beaten: array<Int32>;    // a bit for each foe of the rule that is out of the way
  private persistent let m_since: array<Float>;     // game seconds: agreed, then settled
  private persistent let m_nextAt: array<Float>;    // the next war while fighting, the next call for help once settled
  private persistent let m_missed: array<Int32>;    // calls for help in a row that went badly
  private persistent let m_told: Int32;             // a bit for each rule whose offer was made
  private persistent let m_nextOffer: Float;
  private persistent let m_helpRule: Int32;         // the pact it is for, its rule plus one; 0 for none
  private persistent let m_helpGang: CName;
  private persistent let m_helpAt: Float;
  private persistent let m_helpState: Int32;
  private persistent let m_helpSaid: Int32;         // V's answer: 0 none yet, 1 coming, 2 sending people, 3 no
  // Session only. Asked on the Hub, carried out on the next settled tick: a rule plus one, 0 for none.
  public let askShare: Int32;
  public let askEnd: Int32;
  public let askSend: Bool;         // and the crew sent to the help asked for
  public let offerRule: Int32;      // an offer waiting for an answer on the phone, its rule plus one
  public let offerUntil: Float;
  public let helpOpen: Bool;        // this session has put the help's answers in the thread
  public let helpFight: Bool;       // and started its fight

  public static func Get(game: GameInstance) -> ref<CBPactBook> {
    let c = GameInstance.GetScriptableSystemsContainer(game);
    return IsDefined(c) ? c.Get(n"CBPactBook") as CBPactBook : null;
  }

  private func OnRestored(saveVersion: Int32, gameVersion: Int32) -> Void {
    this.Session();
  }

  private func Session() -> Void {
    this.askShare = 0;
    this.askEnd = 0;
    this.askSend = false;
    this.offerRule = 0;
    this.offerUntil = 0.0;
    this.helpOpen = false;
    this.helpFight = false;
  }

  public func Count() -> Int32 {
    return Min(Min(ArraySize(this.m_rule), ArraySize(this.m_state)),
               Min(Min(ArraySize(this.m_beaten), ArraySize(this.m_since)), Min(ArraySize(this.m_nextAt), ArraySize(this.m_missed))));
  }

  public func RuleAt(i: Int32) -> Int32 { return this.m_rule[i]; }
  public func StateAt(i: Int32) -> Int32 { return this.m_state[i]; }
  public func SinceAt(i: Int32) -> Float { return this.m_since[i]; }
  public func NextAt(i: Int32) -> Float { return this.m_nextAt[i]; }
  public func SetNextAt(i: Int32, at: Float) -> Void { this.m_nextAt[i] = at; }
  public func MissedAt(i: Int32) -> Int32 { return this.m_missed[i]; }
  public func SetMissed(i: Int32, n: Int32) -> Void { this.m_missed[i] = Max(n, 0); }
  public func BeatenAt(i: Int32, k: Int32) -> Bool { return CBMaskHas(this.m_beaten[i], k); }
  public func SetBeaten(i: Int32, k: Int32) -> Void { this.m_beaten[i] = CBMaskSet(this.m_beaten[i], k); }

  public func IndexOf(rule: Int32) -> Int32 {
    let i = 0;
    while i < this.Count() {
      if this.m_rule[i] == rule {
        return i;
      }
      i += 1;
    }
    return -1;
  }

  // The pact on this district, or -1.
  public func InDistrict(d: CName) -> Int32 {
    let i = 0;
    while i < this.Count() {
      if Equals(CBPactDistrict(this.m_rule[i]), d) {
        return i;
      }
      i += 1;
    }
    return -1;
  }

  public func WithFriend(gang: CName) -> Bool {
    let i = 0;
    while i < this.Count() {
      if Equals(CBPactFriend(this.m_rule[i]), gang) {
        return true;
      }
      i += 1;
    }
    return false;
  }

  public func Add(rule: Int32, now: Float) -> Int32 {
    ArrayPush(this.m_rule, rule);
    ArrayPush(this.m_state, CBPactFighting());
    ArrayPush(this.m_beaten, 0);
    ArrayPush(this.m_since, now);
    ArrayPush(this.m_nextAt, now);
    ArrayPush(this.m_missed, 0);
    return this.Count() - 1;
  }

  public func Settle(i: Int32, now: Float, next: Float) -> Void {
    this.m_state[i] = CBPactSettled();
    this.m_since[i] = now;
    this.m_nextAt[i] = next;
    this.m_missed[i] = 0;
  }

  public func Remove(i: Int32) -> Void {
    if i < 0 || i >= this.Count() {
      return;
    }
    ArrayErase(this.m_rule, i);
    ArrayErase(this.m_state, i);
    ArrayErase(this.m_beaten, i);
    ArrayErase(this.m_since, i);
    ArrayErase(this.m_nextAt, i);
    ArrayErase(this.m_missed, i);
  }

  public func Told(rule: Int32) -> Bool { return CBMaskHas(this.m_told, rule); }
  public func SetTold(rule: Int32) -> Void { this.m_told = CBMaskSet(this.m_told, rule); }
  public func NextOffer() -> Float { return this.m_nextOffer; }
  public func SetNextOffer(at: Float) -> Void { this.m_nextOffer = at; }

  public func HelpRule() -> Int32 { return this.m_helpRule - 1; }
  public func HelpGang() -> CName { return this.m_helpGang; }
  public func HelpAt() -> Float { return this.m_helpAt; }
  public func HelpState() -> Int32 { return this.m_helpRule > 0 ? this.m_helpState : CBPactHelpNone(); }
  public func HelpSaid() -> Int32 { return this.m_helpSaid; }
  // Is there a place V is wanted at: asked for, or being fought, and V never said no?
  public func HelpWantsV() -> Bool {
    let s = this.HelpState();
    return CBCrewTurfOn() && ((s == CBPactHelpAsked() && this.m_helpSaid != 3) || s == CBPactHelpHere());
  }
  public func SetHelpState(s: Int32) -> Void { this.m_helpState = s; }
  public func SetHelpSaid(s: Int32) -> Void { this.m_helpSaid = s; }

  public func OpenHelp(rule: Int32, gang: CName, at: Float) -> Void {
    this.CloseHelp();
    this.m_helpRule = rule + 1;
    this.m_helpGang = gang;
    this.m_helpAt = at;
    this.m_helpState = CBPactHelpAsked();
  }

  public func CloseHelp() -> Void {
    this.m_helpRule = 0;
    this.m_helpGang = n"";
    this.m_helpAt = 0.0;
    this.m_helpState = CBPactHelpNone();
    this.m_helpSaid = 0;
    this.askSend = false;
    this.helpOpen = false;
    this.helpFight = false;
  }

  // A Start over (CyberbaneSystem.HardReset).
  public func Clear() -> Void {
    ArrayClear(this.m_rule);
    ArrayClear(this.m_state);
    ArrayClear(this.m_beaten);
    ArrayClear(this.m_since);
    ArrayClear(this.m_nextAt);
    ArrayClear(this.m_missed);
    this.m_told = 0;
    this.m_nextOffer = 0.0;
    this.CloseHelp();
    this.Session();
  }
}

// A Start over: every deal forgotten, and whatever one of them still asks on the phone with it.
public func CBPactsForget(sys: ref<CyberbaneSystem>, game: GameInstance) -> Void {
  let pb = CBPactBook.Get(game);
  if IsDefined(pb) {
    CBPactHelpClose(sys, game, pb);
    CBPactOfferClose(game, pb);
    pb.Clear();
  }
}

// ---- What others ask ----------------------------------------------------------------------------------------------

// Does V's crew share a district with this gang, or fight beside it for one? They leave the crew be whatever the day's
// standing (Reactions/GangWar.reds, CBGangLeavesCrewBe).
public func CBPactWith(game: GameInstance, gang: CName) -> Bool {
  let pb = CBPactBook.Get(game);
  return IsDefined(pb) && pb.Count() > 0 && IsNameValid(gang) && pb.WithFriend(gang);
}

// The settled pact on this district while V's crew is in the turf war, or -1.
public func CBPactSharedIn(game: GameInstance, district: CName) -> Int32 {
  let pb = CBPactBook.Get(game);
  if !IsDefined(pb) || pb.Count() == 0 || !CBCrewTurfOn() {
    return -1;
  }
  let i = pb.InDistrict(district);
  return i >= 0 && pb.StateAt(i) == CBPactSettled() ? i : -1;
}

// The friend runs a shared district for both: written down as its holder for as long as the deal stands. True when it is
// shared, so nothing else decides who holds it (Model/Territory.reds, CBTurfTickDistrict).
public func CBPactKeepsDistrict(game: GameInstance, district: CName, now: Float) -> Bool {
  let at = CBPactSharedIn(game, district);
  let tb = CBTurfBook.Get(game);
  if at < 0 || !IsDefined(tb) {
    return false;
  }
  let friend = CBPactFriend(CBPactBook.Get(game).RuleAt(at));
  let i = CBDistrictIndex(district);
  let holder = tb.Holder(i);
  if Equals(holder, friend) {
    tb.ClearChallenge(i);
    return true;
  }
  if IsNameValid(holder) {
    tb.Flip(i, friend, holder, now);
  } else {
    tb.StartHolding(i, friend, now);
  }
  return true;
}

// Who runs a district V's crew has a deal on, won yet or not; n"" when there is none.
public func CBPactRunsIt(game: GameInstance, district: CName) -> CName {
  let pb = CBPactBook.Get(game);
  let i = IsDefined(pb) && pb.Count() > 0 ? pb.InDistrict(district) : -1;
  return i >= 0 ? CBPactFriend(pb.RuleAt(i)) : n"";
}

// Where a war on this gang is fought when it is in the way of a district the crew is taking with a friend, n"" when it is
// not. A war that was on already stays where it was.
public func CBPactWarGround(game: GameInstance, gang: CName) -> CName {
  let pb = CBPactBook.Get(game);
  if !IsDefined(pb) || pb.Count() == 0 || !IsNameValid(gang) {
    return n"";
  }
  let f = CBGangWarFront(game, gang);
  let i = 0;
  while i < pb.Count() {
    let rule = pb.RuleAt(i);
    if pb.StateAt(i) == CBPactFighting() && CBPactHasFoe(rule, gang) && (!IsDefined(f) || Equals(f.place, CBPactDistrict(rule))) {
      return CBPactDistrict(rule);
    }
    i += 1;
  }
  return n"";
}

// Somebody else in on the deal: the Mox keep their corner of Watson when the Tyger Claws share it, unless the crew is
// against them somewhere else. n"" for nobody.
func CBPactThird(game: GameInstance, rule: Int32) -> CName {
  if rule != 1 || !CBFactionOn(n"Mox") || CBCrewWarOn(game, n"Mox") {
    return n"";
  }
  let pb = CBPactBook.Get(game);
  let i = 0;
  while IsDefined(pb) && i < pb.Count() {
    if CBPactHasFoe(pb.RuleAt(i), n"Mox") {
      return n"";
    }
    i += 1;
  }
  return n"Mox";
}

func CBPactThirdShare(game: GameInstance, rule: Int32) -> Float {
  return IsNameValid(CBPactThird(game, rule)) ? 0.2 : 0.0;
}

// The crew's cut as agreed, 0 to 1.
public func CBPactCut(game: GameInstance, rule: Int32) -> Float {
  return 1.0 - CBPactFriendShare(rule) - CBPactThirdShare(game, rule);
}

// In words: a number out of a hundred.
func CBPactPercent(share: Float) -> String {
  return IntToString(RoundF(share * 100.0));
}

// The ground those who came for it hold now: a little for every call for help in a row that went badly.
func CBPactSlipped(pb: ref<CBPactBook>, i: Int32) -> Float {
  return ClampF(CBConfig.PactSlipPerMiss() * Cast<Float>(pb.MissedAt(i)), 0.0, 0.5);
}

// A shared district's split, in place of what the turf model says: the friend, the crew, whoever else is in on it, and
// the ground lost to the rest by what they push there. False when the district is not shared. `fixed` is an add-on's fixed
// holder (n"" for none): its streets are only shared when it is the friend itself.
public func CBPactSplit(game: GameInstance, district: CName, fixed: CName, ids: array<CName>, shares: array<Float>,
                        out newIds: array<CName>, out newShares: array<Float>) -> Bool {
  ArrayClear(newIds);
  ArrayClear(newShares);
  let i = CBPactSharedIn(game, district);
  if i < 0 {
    return false;
  }
  let pb = CBPactBook.Get(game);
  let rule = pb.RuleAt(i);
  let friend = CBPactFriend(rule);
  if IsNameValid(fixed) && !Equals(fixed, friend) {
    return false;
  }
  let third = CBPactThird(game, rule);
  let rest = 0.0;
  let k = 0;
  while k < ArraySize(ids) && k < ArraySize(shares) {
    if !Equals(ids[k], friend) && !Equals(ids[k], third) && !CBIsCrewTurf(ids[k]) {
      rest += shares[k];
    }
    k += 1;
  }
  let slipped = rest > 0.0 ? CBPactSlipped(pb, i) : 0.0;
  let kept = 1.0 - slipped;
  ArrayPush(newIds, friend);
  ArrayPush(newShares, CBPactFriendShare(rule) * kept);
  ArrayPush(newIds, CBCrewTurfId());
  ArrayPush(newShares, CBPactCut(game, rule) * kept);
  if IsNameValid(third) {
    ArrayPush(newIds, third);
    ArrayPush(newShares, CBPactThirdShare(game, rule) * kept);
  }
  let j = 0;
  while slipped > 0.0 && j < ArraySize(ids) && j < ArraySize(shares) {
    if !Equals(ids[j], friend) && !Equals(ids[j], third) && !CBIsCrewTurf(ids[j]) && shares[j] > 0.0 {
      ArrayPush(newIds, ids[j]);
      ArrayPush(newShares, slipped * shares[j] / rest);
    }
    j += 1;
  }
  return true;
}

// The day's money from the districts the crew shares, and where it is from (Model/CrewTurf.reds, CBCrewTurfTick).
public func CBPactCutToday(sys: ref<CyberbaneSystem>, game: GameInstance, out places: array<String>) -> Int32 {
  ArrayClear(places);
  let pb = CBPactBook.Get(game);
  if !IsDefined(sys) || !IsDefined(pb) {
    return 0;
  }
  let total = 0;
  let i = 0;
  while i < pb.Count() {
    if pb.StateAt(i) == CBPactSettled() {
      let share = CBPactCut(game, pb.RuleAt(i)) * (1.0 - CBPactSlipped(pb, i));
      total += CBReward(RoundF(CBConfig.PactCutPerDistrict() * share * (0.5 + CBCrewWeight(game) / 200.0) * sys.WornPerk().streetTaxMult));
      ArrayPush(places, CBDistrictLabel(CBPactDistrict(pb.RuleAt(i))));
    }
    i += 1;
  }
  return total;
}

// ---- Whether they would ------------------------------------------------------------------------------------------

// Transmission, as the game's own quest keeps it: over, V never took NetWatch's deal, and neither Placide nor Brigitte
// was killed. 0 not over yet, 1 in peace, 2 not in peace.
func CBPactPacificaPeace(game: GameInstance) -> Int32 {
  let qs = GameInstance.GetQuestsSystem(game);
  if !IsDefined(qs) || qs.GetFact(n"q110_done") <= 0 {
    return 0;
  }
  return qs.GetFact(n"q110_08a_netwatch_deal") > 0 || qs.GetFact(n"q110_placide_killed") > 0 || qs.GetFact(n"q110_voodoo_queen_dead") > 0 ? 2 : 1;
}

// A foe that matters: one that is switched on, with people to send.
func CBPactFoeReal(gang: CName) -> Bool {
  return IsNameValid(gang) && CBFactionFieldsSquads(gang);
}

// Friendly or Allied with V.
func CBPactFriendly(sys: ref<CyberbaneSystem>, gang: CName) -> Bool {
  return CBFactionFieldsSquads(gang) && CBWarIsBetrayal(sys, gang) && !CBCrewWarOn(sys.GetGameInstance(), gang);
}

// Why this deal is not on the table, as the end of a sentence; "" when it is. Asked of a friendly gang.
public func CBPactWhyNot(sys: ref<CyberbaneSystem>, game: GameInstance, rule: Int32) -> String {
  let pb = CBPactBook.Get(game);
  if !IsDefined(sys) || !IsDefined(pb) {
    return "";
  }
  let friend = CBPactFriend(rule);
  let district = CBPactDistrict(rule);
  let other = pb.InDistrict(district);
  if other >= 0 {
    return CBTf(n"Cyberbane-Pact-WhyTaken", [CBFactionLabel(CBPactFriend(pb.RuleAt(other)))]);
  }
  let fixed = CBApiFixedHolder(game, district);
  if IsNameValid(fixed) && !Equals(fixed, friend) {
    return CBTf(n"Cyberbane-Pact-WhyFixed", [CBHolderLabel(game, district, fixed)]);
  }
  if CBIsCrewTurf(CBTurfHolder(sys, game, district)) {
    return CBT(n"Cyberbane-Pact-WhyYours");
  }
  if Equals(friend, n"VoodooBoys") {
    let peace = CBPactPacificaPeace(game);
    if peace == 0 {
      return CBT(n"Cyberbane-Pact-WhyPlacideFirst");
    }
    if peace == 2 {
      return CBT(n"Cyberbane-Pact-WhyNetWatch");
    }
  }
  let k = 0;
  while k < CBPactFoesMost() {
    let foe = CBPactFoe(rule, k);
    k += 1;
    if CBPactFoeReal(foe) {
      if pb.WithFriend(foe) {
        return CBTf(n"Cyberbane-Pact-WhyFriend", [CBFactionLabel(foe)]);
      }
      if CBGangViewPeaceful(foe) {
        return CBTf(n"Cyberbane-Pact-WhyPeace", [CBFactionLabel(foe)]);
      }
    }
  }
  let i = 0;
  while i < pb.Count() {
    if CBPactHasFoe(pb.RuleAt(i), friend) {
      return CBTf(n"Cyberbane-Pact-WhyFriend", [CBFactionLabel(CBPactFriend(pb.RuleAt(i)))]);
    }
    i += 1;
  }
  let weight = CBCrewWeight(game);
  if weight < CBPactWeight(rule) {
    return CBTf(n"Cyberbane-Pact-WhySmall", [IntToString(RoundF(CBPactWeight(rule))), IntToString(FloorF(weight))]);
  }
  return "";
}

// Who turns on V for it, by name: "the Scavengers and Maelstrom"; "" for nobody.
func CBPactFoeNames(rule: Int32) -> String {
  let words: array<String>;
  let k = 0;
  while k < CBPactFoesMost() {
    let foe = CBPactFoe(rule, k);
    if CBPactFoeReal(foe) {
      ArrayPush(words, CBFactionLabel(foe));
    }
    k += 1;
  }
  return CBListWords(words);
}

// Who still stands in the way of a district being fought for.
func CBPactFoesLeft(pb: ref<CBPactBook>, i: Int32) -> String {
  let words: array<String>;
  let k = 0;
  while k < CBPactFoesMost() {
    let foe = CBPactFoe(pb.RuleAt(i), k);
    if CBPactFoeReal(foe) && !pb.BeatenAt(i, k) {
      ArrayPush(words, CBFactionLabel(foe));
    }
    k += 1;
  }
  return CBListWords(words);
}

// ---- Agreeing -----------------------------------------------------------------------------------------------------

// A gang turned on V by V's own word: a friend is betrayed, anybody else is hostile from now.
func CBPactTurnOnV(sys: ref<CyberbaneSystem>, game: GameInstance, gang: CName, now: Float) -> Void {
  if CBWarIsBetrayal(sys, gang) {
    CBGangWarBetray(sys, game, gang, now);
    return;
  }
  let fs = sys.EnsureFaction(gang);
  if IsDefined(fs) {
    fs.standing = MinF(fs.standing, CBConfig.PostureHostile() - 5.0);
    let score = sys.GetScore();
    if IsDefined(score) {
      score.MarkDirty();
    }
  }
}

func CBPactStanding(sys: ref<CyberbaneSystem>, gang: CName, delta: Float) -> Void {
  let fs = IsDefined(sys) && !CBReputationFrozen() ? sys.EnsureFaction(gang) : null;
  if IsDefined(fs) {
    fs.standing = ClampF(fs.standing + delta, -100.0, 100.0);
  }
}

// The friend's boss to V: an answer, or news V acts on.
func CBPactSays(sys: ref<CyberbaneSystem>, game: GameInstance, rule: Int32, body: String) -> Void {
  if CBMessagesOn() {
    CBPhoneFromAlly(game, CBPactFriend(rule), CBGangBossSigned(sys, game, CBPactFriend(rule), body));
  }
}

// V said yes. Only words and the books: the wars carry it from here.
public func CBPactAgree(sys: ref<CyberbaneSystem>, game: GameInstance, rule: Int32) -> Bool {
  let pb = CBPactBook.Get(game);
  if !IsDefined(sys) || !IsDefined(pb) || rule < 0 || rule >= CBPactRules() || pb.IndexOf(rule) >= 0 || !CBCrewTurfOn() {
    return false;
  }
  let friend = CBPactFriend(rule);
  let why = CBPactFriendly(sys, friend) ? CBPactWhyNot(sys, game, rule) : CBT(n"Cyberbane-Pact-WhyCold");
  if StrLen(why) > 0 {
    CBPactSays(sys, game, rule, CBTf(n"Cyberbane-Pact-NotLikeThis", [why]));
    return false;
  }
  let now = CBGameSeconds(game);
  let district = CBPactDistrict(rule);
  pb.SetTold(rule);
  if pb.offerRule == rule + 1 {
    CBPactOfferClose(game, pb);
  }
  let foes = CBPactFoeNames(rule);
  let i = pb.Add(rule, now);
  let k = 0;
  while k < CBPactFoesMost() {
    let foe = CBPactFoe(rule, k);
    k += 1;
    if CBPactFoeReal(foe) {
      CBPactTurnOnV(sys, game, foe, now);
    }
  }
  CBPactStanding(sys, friend, CBConfig.PactAgreedStanding());
  CBCrewStandingShift(game, friend, CBConfig.CrewStandWarEnemy());
  CBFileLog(sys, n"PactAgreed", now, district, friend, 0.0);
  if StrLen(foes) > 0 {
    CBPactSays(sys, game, rule, CBTf(n"Cyberbane-Pact-AgreedWar", [foes]));
  } else {
    CBPactSays(sys, game, rule, CBTf(n"Cyberbane-Pact-AgreedQuiet", [CBDistrictLabel(district)]));
  }
  CBLog.Info(n"War", s"V's crew and \(NameToString(friend)) share \(NameToString(district)): \(CBPactPercent(CBPactCut(game, rule)))% for the crew, against: \(foes).");
  CBPactWatch(sys, game, pb, i, now);
  return true;
}

// Over, whoever ended it. A war the two were in together goes on as the crew's own.
public func CBPactOver(sys: ref<CyberbaneSystem>, game: GameInstance, pb: ref<CBPactBook>, i: Int32, how: Int32) -> Void {
  if !IsDefined(sys) || !IsDefined(pb) || i < 0 || i >= pb.Count() {
    return;
  }
  let rule = pb.RuleAt(i);
  let friend = CBPactFriend(rule);
  let district = CBPactDistrict(rule);
  let place = CBDistrictLabel(district);
  if pb.HelpRule() == rule {
    CBPactHelpClose(sys, game, pb);
  }
  pb.Remove(i);
  let fb = CBWarFrontBook.Get(game);
  if IsDefined(fb) && !pb.WithFriend(friend) {
    let w = 0;
    while w < fb.Count() {
      let f = fb.At(w);
      w += 1;
      if IsDefined(f) && Equals(f.ally, friend) && CBPactHasFoe(rule, f.gang) {
        f.ally = n"";
      }
    }
  }
  CBFileLog(sys, n"PactOver", CBGameSeconds(game), district, friend, Cast<Float>(how));
  if how == CBPactEndByV() {
    CBPactStanding(sys, friend, -CBConfig.PactEndedStanding());
    CBPactSays(sys, game, rule, CBTf(n"Cyberbane-Pact-OverByV", [place]));
  }
  // The crew at war with them has had its answer already (CBGangWarBetray).
  if how == CBPactEndTurned() && !CBCrewWarOn(game, friend) {
    CBPactSays(sys, game, rule, CBTf(n"Cyberbane-Pact-OverTurned", [place]));
  }
  if how == CBPactEndLost() {
    CBPactSays(sys, game, rule, CBTf(n"Cyberbane-Pact-OverLost", [place]));
  }
  if how == CBPactEndWalked() {
    CBPactStanding(sys, friend, -CBConfig.PactEndedStanding());
    CBPactSays(sys, game, rule, CBTf(n"Cyberbane-Pact-OverWalked", [place]));
  }
  if how == CBPactEndLetDown() {
    CBPactStanding(sys, friend, -CBConfig.PactEndedStanding());
    CBPactSays(sys, game, rule, CBTf(n"Cyberbane-Pact-OverLetDown", [place]));
  }
  if how == CBPactEndQuiet() && CBMessagesOn() {
    CBCrewText(sys, game, CBCrewSecond(game), CBTf(n"Cyberbane-Pact-OverQuiet", [place, CBFactionLabel(friend)]), true);
  }
  CBRefreshTurfHere(sys, game);
  CBLog.Info(n"War", s"The deal on \(NameToString(district)) with \(NameToString(friend)) is over (\(how)).");
}

// A war of the crew's has ended (Reactions/GangWar.reds, CBWarEnd): what it means for the districts it was fought for.
public func CBPactWarEnded(sys: ref<CyberbaneSystem>, game: GameInstance, gang: CName, how: Int32, now: Float) -> Void {
  let pb = CBPactBook.Get(game);
  if !IsDefined(pb) {
    return;
  }
  let i = pb.Count() - 1;
  while i >= 0 {
    let k = 0;
    let hit = -1;
    while k < CBPactFoesMost() {
      if Equals(CBPactFoe(pb.RuleAt(i), k), gang) && !pb.BeatenAt(i, k) {
        hit = k;
      }
      k += 1;
    }
    if hit >= 0 && pb.StateAt(i) == CBPactFighting() {
      if how == CBWarEndTerms() || how == CBWarEndBroken() {
        pb.SetBeaten(i, hit);
        pb.SetNextAt(i, now + CBConfig.PactWarGapHours() * CBConfig.SecondsPerHour());
      } else {
        let over = CBPactEndLost();
        if how == CBWarEndCalledOff() { over = CBPactEndWalked(); }
        if how == CBWarEndAllegiance() { over = CBPactEndQuiet(); }
        CBPactOver(sys, game, pb, i, over);
      }
    }
    i -= 1;
  }
}

// ---- On the tick --------------------------------------------------------------------------------------------------

public func CBPactTick(sys: ref<CyberbaneSystem>, game: GameInstance) -> Void {
  let pb = CBPactBook.Get(game);
  if !IsDefined(sys) || !IsDefined(pb) {
    return;
  }
  if pb.askShare > 0 {
    let share = pb.askShare - 1;
    pb.askShare = 0;
    CBPactAgree(sys, game, share);
  }
  if pb.askEnd > 0 {
    let end = pb.IndexOf(pb.askEnd - 1);
    pb.askEnd = 0;
    CBPactOver(sys, game, pb, end, CBPactEndByV());
  }
  if pb.askSend {
    pb.askSend = false;
    if pb.HelpState() == CBPactHelpAsked() {
      CBPactHelpAnswered(sys, game, pb, 1);
    }
  }
  let tick = sys.GetTickCount();
  if tick % 5 != 4 || !CBCrewTurfOn() {
    return;
  }
  let now = CBGameSeconds(game);
  let i = pb.Count() - 1;
  while i >= 0 {
    CBPactWatch(sys, game, pb, i, now);
    i -= 1;
  }
  CBPactHelpTick(sys, game, pb, now);
  if tick % 60 == 9 {
    CBPactOfferTick(sys, game, pb, now);
  }
}

// One pact: still standing, its wars one after the other, and settled once nobody is left in the way.
func CBPactWatch(sys: ref<CyberbaneSystem>, game: GameInstance, pb: ref<CBPactBook>, i: Int32, now: Float) -> Void {
  let rule = pb.RuleAt(i);
  let friend = CBPactFriend(rule);
  let district = CBPactDistrict(rule);
  let book = CBCrewBook.Get(game);
  let score = sys.GetScore();
  if !IsDefined(book) || !IsDefined(score) {
    return;
  }
  let fixed = CBApiFixedHolder(game, district);
  if book.Count() == 0 || (IsNameValid(fixed) && !Equals(fixed, friend)) {
    CBPactOver(sys, game, pb, i, CBPactEndQuiet());
    return;
  }
  let posture = score.GetPosture(friend);
  if Equals(posture, ECBPosture.Hostile) || Equals(posture, ECBPosture.Vendetta) || CBCrewWarOn(game, friend) {
    CBPactOver(sys, game, pb, i, CBPactEndTurned());
    return;
  }
  if pb.StateAt(i) != CBPactFighting() {
    return;
  }
  let next = n"";
  let left = 0;
  let atWar = false;
  let k = 0;
  while k < CBPactFoesMost() {
    let foe = CBPactFoe(rule, k);
    if IsNameValid(foe) && !pb.BeatenAt(i, k) {
      if CBPactFoeReal(foe) && CBStreetAllegianceHolds(foe) {
        CBPactOver(sys, game, pb, i, CBPactEndQuiet());
        return;
      }
      let f = CBGangWarFront(game, foe);
      if IsDefined(f) {
        atWar = true;
        left += 1;
        if !IsNameValid(f.ally) {
          f.ally = friend;
        }
      } else {
        // Switched off, broken by the crew already, or living by its terms: nobody to fight.
        if !CBPactFoeReal(foe) || CBGangBrokenByCrew(game, foe) || CBWarIsClient(game, foe) {
          pb.SetBeaten(i, k);
        } else {
          left += 1;
          if !IsNameValid(next) {
            next = foe;
          }
        }
      }
    }
    k += 1;
  }
  if left == 0 {
    CBPactShareOut(sys, game, pb, i, now);
    return;
  }
  // One war at a time for each district, inside what a crew this size can fight at once.
  if !atWar && IsNameValid(next) && now >= pb.NextAt(i) && CBGangWarDeclare(sys, game, next, false) {
    let started = CBGangWarFront(game, next);
    if IsDefined(started) && !IsNameValid(started.ally) {
      started.ally = friend;
    }
  }
}

// Nobody left in the way: shared from now.
func CBPactShareOut(sys: ref<CyberbaneSystem>, game: GameInstance, pb: ref<CBPactBook>, i: Int32, now: Float) -> Void {
  let rule = pb.RuleAt(i);
  let friend = CBPactFriend(rule);
  let district = CBPactDistrict(rule);
  let place = CBDistrictLabel(district);
  let cut = CBPactPercent(CBPactCut(game, rule));
  let fought = StrLen(CBPactFoeNames(rule)) > 0;
  pb.Settle(i, now, CBPactNextHelp(now));
  CBPactKeepsDistrict(game, district, now);
  CBCrewTurfRaise(sys, game, district, CBConfig.PactFoothold());
  CBFileLog(sys, n"PactShared", now, district, friend, 0.0);
  if fought {
    CBPactStanding(sys, friend, CBConfig.PactAgreedStanding());
    CBOweCelebration(game, friend);
    CBPactSays(sys, game, rule, CBTf(n"Cyberbane-Pact-SharedBoss", [place, cut]));
  }
  if CBMessagesOn() {
    CBCrewText(sys, game, CBCrewSecond(game), CBTf(n"Cyberbane-Pact-SharedCrew", [place, CBFactionLabel(friend), cut]), true);
  }
  CBRefreshTurfHere(sys, game);
  CBLog.Info(n"War", s"\(NameToString(district)) is shared with \(NameToString(friend)) now: \(cut)% for the crew.");
}

func CBPactNextHelp(now: Float) -> Float {
  return now + RandRangeF(CBConfig.PactHelpMinDays(), CBConfig.PactHelpMaxDays()) * CBConfig.SecondsPerDay();
}

// Is this a moment to text V something to answer: the world running, no scene, no fight.
func CBPactCalm(sys: ref<CyberbaneSystem>, game: GameInstance) -> Bool {
  let player = GetPlayer(game);
  return CBWorldStable(game) && IsDefined(player) && !player.IsInCombat() && sys.GetStoryHold() == CBStoryNone() && !CBPlayerInScene(game);
}

// ---- The offer ----------------------------------------------------------------------------------------------------

// Once for each deal, when it first becomes possible, never two close together. After that it waits on the Hub.
func CBPactOfferTick(sys: ref<CyberbaneSystem>, game: GameInstance, pb: ref<CBPactBook>, now: Float) -> Void {
  if pb.offerRule > 0 && now > pb.offerUntil {
    CBPactOfferClose(game, pb);   // the thread's other answers come back; the Hub still has it
  }
  if pb.offerRule > 0 || now < pb.NextOffer() || !CBMessagesOn() || !CBPactCalm(sys, game) {
    return;
  }
  let rule = 0;
  while rule < CBPactRules() {
    if !pb.Told(rule) && pb.IndexOf(rule) < 0 && CBPactFriendly(sys, CBPactFriend(rule)) && !CBPactThreadBusy(game, CBPactFriend(rule))
       && StrLen(CBPactWhyNot(sys, game, rule)) == 0 {
      CBPactOffer(sys, game, pb, rule, now);
      return;
    }
    rule += 1;
  }
}

func CBPactOffer(sys: ref<CyberbaneSystem>, game: GameInstance, pb: ref<CBPactBook>, rule: Int32, now: Float) -> Void {
  pb.SetTold(rule);
  pb.SetNextOffer(now + CBConfig.PactOfferGapDays() * CBConfig.SecondsPerDay());
  let place = CBDistrictLabel(CBPactDistrict(rule));
  let cut = CBPactPercent(CBPactCut(game, rule));
  let foes = CBPactFoeNames(rule);
  let cost = StrLen(foes) > 0 ? CBTf(n"Cyberbane-Pact-OfferWar", [foes]) : CBT(n"Cyberbane-Pact-OfferQuiet");
  CBPactSays(sys, game, rule, CBLineOf([CBTf(n"Cyberbane-Pact-Offer1", [place, cut, cost]), CBTf(n"Cyberbane-Pact-Offer2", [place, cut, cost])]));
  let asks = CBApiAsks.Get(game);
  if CBRealPhoneOn() && IsDefined(asks) {
    let options: array<String>;
    ArrayPush(options, CBT(n"Cyberbane-Pact-SayYes"));
    ArrayPush(options, CBT(n"Cyberbane-Pact-SayNotNow"));
    asks.Ask(CBPhoneGangSender(CBPactFriend(rule)), options, 0, rule, new CBPactOfferAnswer());
    pb.offerRule = rule + 1;
    pb.offerUntil = now + CBConfig.PactOfferOpenHours() * CBConfig.SecondsPerHour();
  }
  CBLog.Info(n"War", s"\(NameToString(CBPactFriend(rule))) offered to share \(NameToString(CBPactDistrict(rule))).");
}

// Is another question of theirs still waiting for V's answer in this gang's thread? One at a time there.
func CBPactThreadBusy(game: GameInstance, gang: CName) -> Bool {
  let asks = CBApiAsks.Get(game);
  return IsDefined(asks) && CBRealPhoneOn() && asks.Pending(CBPhoneGangSender(gang));
}

func CBPactOfferClose(game: GameInstance, pb: ref<CBPactBook>) -> Void {
  let asks = CBApiAsks.Get(game);
  if pb.offerRule > 0 && IsDefined(asks) {
    asks.Forget(CBPhoneGangSender(CBPactFriend(pb.offerRule - 1)));
  }
  pb.offerRule = 0;
  pb.offerUntil = 0.0;
}

public class CBPactOfferAnswer extends CBApiAnswerListener {
  public func OnAnswer(game: GameInstance, token: Int32, choice: Int32, paid: Bool) -> Void {
    let sys = CyberbaneSystem.Get(game);
    let pb = CBPactBook.Get(game);
    if !IsDefined(sys) || !IsDefined(pb) {
      return;
    }
    pb.offerRule = 0;
    if choice == 0 {
      CBPactAgree(sys, game, token);
      return;
    }
    CBPactSays(sys, game, token, CBT(n"Cyberbane-Pact-NotNowReply"));
  }
}

// ---- Help ---------------------------------------------------------------------------------------------------------

// Who comes for a shared district: one of those beaten for it, else anybody at odds with the friend, with people to send
// and nothing holding them back. n"" for nobody right now.
func CBPactAttacker(sys: ref<CyberbaneSystem>, game: GameInstance, pb: ref<CBPactBook>, rule: Int32) -> CName {
  let from: array<CName>;
  let k = 0;
  while k < CBPactFoesMost() {
    let foe = CBPactFoe(rule, k);
    if CBPactCanCome(sys, game, pb, foe) {
      ArrayPush(from, foe);
    }
    k += 1;
  }
  if ArraySize(from) == 0 {
    for g in CBGangRivalsOf(sys.GetContent(), CBPactFriend(rule)) {
      if CBPactCanCome(sys, game, pb, g) {
        ArrayPush(from, g);
      }
    }
  }
  return ArraySize(from) > 0 ? from[RandRange(0, ArraySize(from))] : n"";
}

func CBPactCanCome(sys: ref<CyberbaneSystem>, game: GameInstance, pb: ref<CBPactBook>, gang: CName) -> Bool {
  if !CBPactFoeReal(gang) || CBIsCorpFaction(gang) || pb.WithFriend(gang) || CBCrewWarOn(game, gang) || CBWarIsClient(game, gang)
     || CBGangBrokenByCrew(game, gang) || CBGangLeavesCrewBe(sys, gang) {
    return false;
  }
  let fs = sys.EnsureFaction(gang);
  let wb = CBWarBook.Get(game);
  return IsDefined(fs) && TDBID.IsValid(fs.sampleRecord) && (!IsDefined(wb) || wb.Men(gang) >= CBConfig.CounterMinMen());
}

func CBPactHelpTick(sys: ref<CyberbaneSystem>, game: GameInstance, pb: ref<CBPactBook>, now: Float) -> Void {
  let state = pb.HelpState();
  if state == CBPactHelpNone() {
    CBPactHelpAsk(sys, game, pb, now);
    return;
  }
  let rule = pb.HelpRule();
  let district = CBPactDistrict(rule);
  let gang = pb.HelpGang();
  let window = CBConfig.CrewCounterWindowHours() * CBConfig.SecondsPerHour();
  if pb.IndexOf(rule) < 0 {
    CBPactHelpClose(sys, game, pb);
    return;
  }
  // The crew V sent settles it when they are done (CBPactPartyBack). Not by the hour here: V asleep through all of it had
  // them written off as nobody before they could report. Nobody left out there at all, nobody held it.
  if state == CBPactHelpSent() {
    if !CBPactPartyOut(game) {
      CBPactHelpDone(sys, game, pb, false, true, now);
    }
    return;
  }
  // A load in the middle of the fight: it starts again while its hour lasts.
  if state == CBPactHelpHere() && !pb.helpFight {
    pb.SetHelpState(CBPactHelpAsked());
    state = CBPactHelpAsked();
  }
  if state == CBPactHelpHere() {
    let result = CBCrewCounterWatch(sys, game, gang);
    if result == 1 {
      CBPactHelpDone(sys, game, pb, true, true, now);
      return;
    }
    if result == 2 || now > pb.HelpAt() + window * 2.0 {
      CBPactHelpDone(sys, game, pb, false, true, now);
    }
    return;
  }
  // The answers are kept for a session: after a load they go back into the thread, without asking twice.
  if pb.HelpSaid() == 0 && !pb.helpOpen && now < pb.HelpAt() {
    CBPactHelpAnswers(game, pb);
  }
  let player = GetPlayer(game);
  let here = Equals(sys.GetCurrentDistrict(), district);
  if now < pb.HelpAt() {
    if here && IsDefined(player) && pb.HelpSaid() != 3 {
      CBSkipTimeOffer(game, n"Pact", pb.HelpAt(), CBTf(n"Cyberbane-Pact-SkipHelp", [CBCapFirst(CBFactionLabel(gang)), CBDistrictLabel(district)]),
                      player.GetWorldPosition(), 0.0);
    }
    return;
  }
  if here && CBWorldStable(game) && !CBArrivalsHeld(sys, game) && CBCrewCounterStart(sys, game, gang, CBPactFriend(rule)) {
    CBPactHelpHush(game, pb);
    pb.SetHelpState(CBPactHelpHere());
    pb.helpFight = true;
    if StrLen(CBCrewCallBlocked(sys, game, true)) == 0 {
      CBCrewCall(sys, game, true);
    }
    if CBMessagesOn() {
      CBCrewText(sys, game, CBCrewSecond(game), CBTf(n"Cyberbane-CrewLife-CounterHere", [CBFactionLabel(gang)]), true, true);
    }
    CBLog.Info(n"War", s"V is there to hold \(NameToString(district)) with \(NameToString(CBPactFriend(rule))).");
    return;
  }
  if now > pb.HelpAt() + window {
    CBPactHelpDone(sys, game, pb, false, false, now);
  }
}

// Somebody is coming for a shared district, and the friend asks V. One at a time, and never on top of a counterattack on
// the crew's own corners. With messages off nobody could tell V, so nobody comes.
func CBPactHelpAsk(sys: ref<CyberbaneSystem>, game: GameInstance, pb: ref<CBPactBook>, now: Float) -> Void {
  let due = -1;
  let i = 0;
  while i < pb.Count() {
    if due < 0 && pb.StateAt(i) == CBPactSettled() && now >= pb.NextAt(i) {
      due = i;
    }
    i += 1;
  }
  if due < 0 {
    return;
  }
  let lb = CBCrewLifeBook.Get(game);
  if !CBPactCalm(sys, game) || (IsDefined(lb) && (lb.CaState() == 1 || lb.CaState() == 2)) {
    return;
  }
  let rule = pb.RuleAt(due);
  let gang = CBMessagesOn() ? CBPactAttacker(sys, game, pb, rule) : n"";
  if !IsNameValid(gang) {
    pb.SetNextAt(due, now + CBConfig.SecondsPerDay());
    return;
  }
  let at = CBQuarterUp(now + CBConfig.CrewCounterAheadHours() * CBConfig.SecondsPerHour());
  pb.SetNextAt(due, CBPactNextHelp(at));
  pb.OpenHelp(rule, gang, at);
  let who = CBCapFirst(CBFactionLabel(gang));
  let place = CBDistrictLabel(CBPactDistrict(rule));
  let hour = CBClockWord(at);
  CBPactSays(sys, game, rule, CBLineOf([CBTf(n"Cyberbane-Pact-Help1", [who, place, hour]), CBTf(n"Cyberbane-Pact-Help2", [who, place, hour])]));
  CBPactHelpAnswers(game, pb);
  CBLog.Info(n"War", s"\(NameToString(gang)) are coming for \(NameToString(CBPactDistrict(rule))), shared with \(NameToString(CBPactFriend(rule))), at \(hour).");
}

func CBPactHelpAnswers(game: GameInstance, pb: ref<CBPactBook>) -> Void {
  let asks = CBApiAsks.Get(game);
  let friend = CBPactFriend(pb.HelpRule());
  // Their offer of another district waits on the Hub; anybody else's question is answered first (CBPactHelpTick tries again).
  if pb.offerRule > 0 && Equals(CBPactFriend(pb.offerRule - 1), friend) {
    CBPactOfferClose(game, pb);
  }
  if CBPactThreadBusy(game, friend) {
    return;
  }
  pb.helpOpen = true;
  if !CBRealPhoneOn() || !IsDefined(asks) {
    return;
  }
  let options: array<String>;
  ArrayPush(options, CBT(n"Cyberbane-Pact-HelpGo"));
  ArrayPush(options, CBT(n"Cyberbane-Pact-HelpSend"));
  ArrayPush(options, CBT(n"Cyberbane-Pact-HelpNo"));
  asks.Ask(CBPhoneGangSender(friend), options, 0, pb.HelpRule(), new CBPactHelpAnswer());
}

// The answers out of the thread: given, or too late for them.
func CBPactHelpHush(game: GameInstance, pb: ref<CBPactBook>) -> Void {
  let asks = CBApiAsks.Get(game);
  if pb.HelpRule() >= 0 && pb.HelpSaid() == 0 && pb.helpOpen && IsDefined(asks) {
    asks.Forget(CBPhoneGangSender(CBPactFriend(pb.HelpRule())));
  }
}

func CBPactHelpClose(sys: ref<CyberbaneSystem>, game: GameInstance, pb: ref<CBPactBook>) -> Void {
  if pb.HelpState() == CBPactHelpHere() && pb.helpFight {
    CBCrewCounterStop(game);
  }
  if pb.HelpState() == CBPactHelpSent() {
    CBPactPartyHome(game);
  }
  CBPactHelpHush(game, pb);
  CBSkipTimeWithdraw(game, n"Pact");
  pb.CloseHelp();
}

// Anybody of the crew out holding a shared district?
func CBPactPartyOut(game: GameInstance) -> Bool {
  let jb = CBCrewJobBook.Get(game);
  let i = 0;
  while IsDefined(jb) && i < jb.Count() {
    if jb.KindAt(i) == CBCrewJobHold() {
      return true;
    }
    i += 1;
  }
  return false;
}

// Nothing left to hold: whoever is still out for it comes home.
func CBPactPartyHome(game: GameInstance) -> Void {
  let jb = CBCrewJobBook.Get(game);
  let i = IsDefined(jb) ? jb.Count() - 1 : -1;
  while i >= 0 {
    if jb.KindAt(i) == CBCrewJobHold() {
      jb.RemoveAt(i);
    }
    i -= 1;
  }
}

public class CBPactHelpAnswer extends CBApiAnswerListener {
  public func OnAnswer(game: GameInstance, token: Int32, choice: Int32, paid: Bool) -> Void {
    let sys = CyberbaneSystem.Get(game);
    let pb = CBPactBook.Get(game);
    if IsDefined(sys) && IsDefined(pb) && pb.HelpState() == CBPactHelpAsked() && pb.HelpRule() == token {
      CBPactHelpAnswered(sys, game, pb, choice);
    }
  }
}

// V's answer, from the phone or the Hub: 0 coming, 1 sending people, 2 no.
public func CBPactHelpAnswered(sys: ref<CyberbaneSystem>, game: GameInstance, pb: ref<CBPactBook>, choice: Int32) -> Void {
  let rule = pb.HelpRule();
  let place = CBDistrictLabel(CBPactDistrict(rule));
  if choice == 1 {
    let names = CBPactSendParty(sys, game, pb);
    if StrLen(names) == 0 {
      if CBMessagesOn() {
        CBCrewText(sys, game, CBCrewSecond(game), CBT(n"Cyberbane-Pact-HelpNobodyFree"), true, true);
      }
      if pb.HelpSaid() == 0 {
        CBPactHelpAnswers(game, pb);   // asked still: V can go, or say no
      }
      return;
    }
    CBPactHelpHush(game, pb);
    CBSkipTimeWithdraw(game, n"Pact");
    pb.SetHelpSaid(2);
    pb.SetHelpState(CBPactHelpSent());
    if CBMessagesOn() {
      CBCrewText(sys, game, CBCrewSecond(game), CBTf(n"Cyberbane-Pact-HelpOnTheWay", [names, place]), true, true);
    }
    CBPactSays(sys, game, rule, CBT(n"Cyberbane-Pact-HelpSendReply"));
    return;
  }
  CBPactHelpHush(game, pb);
  pb.SetHelpSaid(choice == 0 ? 1 : 3);
  if choice == 0 {
    CBPactSays(sys, game, rule, CBTf(n"Cyberbane-Pact-HelpGoReply", [place, CBClockWord(pb.HelpAt())]));
  } else {
    CBPactSays(sys, game, rule, CBT(n"Cyberbane-Pact-HelpNoReply"));
  }
}

// The best the crew has free, up to four: away until it is done. Their names, "" when nobody could go.
func CBPactSendParty(sys: ref<CyberbaneSystem>, game: GameInstance, pb: ref<CBPactBook>) -> String {
  let book = CBCrewBook.Get(game);
  let jb = CBCrewJobBook.Get(game);
  if !IsDefined(book) || !IsDefined(jb) {
    return "";
  }
  let now = CBGameSeconds(game);
  let party: array<Int32>;
  let power: array<Float>;
  let i = 0;
  while i < book.Count() {
    let m = book.At(i);
    i += 1;
    if CBCrewWarEligible(game, book, m, now) && !CBGuardPosted(game, m.id) {
      let p = CBCrewMemberWarPower(game, m);
      let k = 0;
      while k < ArraySize(power) && power[k] >= p {
        k += 1;
      }
      ArrayInsert(party, k, m.id);
      ArrayInsert(power, k, p);
    }
  }
  if ArraySize(party) == 0 {
    return "";
  }
  while ArraySize(party) > CBConfig.PactPartyMost() {
    ArrayPop(party);
  }
  let gang = pb.HelpGang();
  // Their corners' worth of the gang against the party, with the friend's own people beside it.
  let ours = CBCrewPartyWarPower(sys, game, party, gang) + CBConfig.WarAllyShare() * CBGangWarWeight(sys, game, CBPactFriend(pb.HelpRule()), true);
  let theirs = CBConfig.WarMeetCorners() * CBGangWarWeight(sys, game, gang, true);
  let odds = ClampF(CBWarWinChance(ours / MaxF(theirs, 1.0)), CBConfig.PactPartyOddsLeast(), CBConfig.PactPartyOddsMost());
  let until = MaxF(pb.HelpAt(), now) + CBConfig.SecondsPerHour();
  for id in party {
    jb.Add(id, CBCrewJobHold(), 0, gang, until, odds);
  }
  CBLog.Info(n"Crew", s"\(ArraySize(party)) of the crew went to hold \(NameToString(CBPactDistrict(pb.HelpRule()))) (odds \(odds)).");
  return CBCrewNamesList(sys, book, party);
}

// The party is back (Reactions/CrewJobs.reds, CBCrewJobsTick): the first of them is off the books already, the rest come
// off with them and the fight is settled once for all of them.
public func CBPactPartyBack(sys: ref<CyberbaneSystem>, game: GameInstance, jb: ref<CBCrewJobBook>, book: ref<CBCrewBook>,
                            first: ref<CBCrewMember>, odds: Float, now: Float) -> Void {
  let party: array<ref<CBCrewMember>>;
  ArrayPush(party, first);
  let i = jb.Count() - 1;
  while i >= 0 {
    if jb.KindAt(i) == CBCrewJobHold() {
      ArrayPush(party, book.Find(jb.MemberAt(i)));
      jb.RemoveAt(i);
    }
    i -= 1;
  }
  let won = RandF() < odds;
  for m in party {
    if IsDefined(m) {
      if won {
        m.wins += 1;
      }
      if RandF() < (won ? CBConfig.PactHurtWon() : CBConfig.PactHurtLost()) {
        m.hurtUntil = now + CBConfig.CrewJobHurtHours() * CBConfig.SecondsPerHour() * 0.5;
      }
    }
  }
  let pb = CBPactBook.Get(game);
  if IsDefined(pb) && pb.HelpState() == CBPactHelpSent() {
    CBPactHelpDone(sys, game, pb, won, true, now);
  }
}

// How it went. `came`: V or the crew was there for it.
func CBPactHelpDone(sys: ref<CyberbaneSystem>, game: GameInstance, pb: ref<CBPactBook>, won: Bool, came: Bool, now: Float) -> Void {
  let rule = pb.HelpRule();
  let i = pb.IndexOf(rule);
  let friend = CBPactFriend(rule);
  let district = CBPactDistrict(rule);
  let place = CBDistrictLabel(district);
  let gang = pb.HelpGang();
  let who = CBCapFirst(CBFactionLabel(gang));
  let sent = pb.HelpState() == CBPactHelpSent();
  let said = pb.HelpSaid();
  CBPactHelpClose(sys, game, pb);
  if i < 0 {
    return;
  }
  if won {
    pb.SetMissed(i, 0);
    CBPactStanding(sys, friend, sent ? CBConfig.PactHeldStanding() * 0.5 : CBConfig.PactHeldStanding());
    CBWeakenGang(sys, game, gang, CBConfig.FrontLineLoss(), district);
    CBCrewTurfRaise(sys, game, district, CBConfig.CrewCounterHeldFoot());
    CBFileLog(sys, n"PactHeld", now, district, gang, 0.0);
    if sent && CBMessagesOn() {
      CBCrewText(sys, game, CBCrewSecond(game), CBTf(n"Cyberbane-Pact-HeldCrew", [place, who]), true);
    }
    CBPactSays(sys, game, rule, CBLineOf([CBTf(n"Cyberbane-Pact-Held1", [place]), CBTf(n"Cyberbane-Pact-Held2", [place])]));
    return;
  }
  // Ground lost: they stand on it until it is held again.
  pb.SetMissed(i, pb.MissedAt(i) + 1);
  CBFileLog(sys, n"PactLostGround", now, district, gang, 0.0);
  // There for it: no hard feelings, and it never ends the deal.
  if came {
    if pb.MissedAt(i) >= CBConfig.PactMissesMost() {
      pb.SetMissed(i, CBConfig.PactMissesMost() - 1);
    }
    if sent && CBMessagesOn() {
      CBCrewText(sys, game, CBCrewSecond(game), CBTf(n"Cyberbane-Pact-LostCrew", [place, who]), true);
    }
    CBPactSays(sys, game, rule, CBTf(n"Cyberbane-Pact-LostTogether", [place]));
    return;
  }
  // Said no, and it was known; said nothing; or said they were coming and never did, which is worst.
  CBPactStanding(sys, friend, -CBConfig.PactMissedStanding() * (said == 1 ? 2.0 : (said == 3 ? 0.5 : 1.0)));
  if pb.MissedAt(i) >= CBConfig.PactMissesMost() {
    CBPactOver(sys, game, pb, i, CBPactEndLetDown());
    return;
  }
  CBPactSays(sys, game, rule, CBTf(said == 1 ? n"Cyberbane-Pact-LostPromised" : n"Cyberbane-Pact-LostAlone", [place]));
}

// ---- Words for the Hub and the map --------------------------------------------------------------------------------

// The deals a gang could make or has made, by rule, two at most: what its page on the Hub shows, in this order.
public func CBPactRulesOf(sys: ref<CyberbaneSystem>, game: GameInstance, gang: CName) -> array<Int32> {
  let out: array<Int32>;
  let pb = CBPactBook.Get(game);
  if !IsDefined(pb) || !CBCrewTurfOn() || !CBFactionFieldsSquads(gang) {
    return out;
  }
  let friendly = CBPactFriendly(sys, gang);
  let rule = 0;
  while rule < CBPactRules() {
    if Equals(CBPactFriend(rule), gang) && ArraySize(out) < 2 && (friendly || pb.IndexOf(rule) >= 0) {
      ArrayPush(out, rule);
    }
    rule += 1;
  }
  return out;
}

// One deal on a gang's page: where it stands, or what it would be, or why not.
public func CBPactHubLine(sys: ref<CyberbaneSystem>, game: GameInstance, rule: Int32) -> String {
  let pb = CBPactBook.Get(game);
  if !IsDefined(pb) {
    return "";
  }
  let place = CBDistrictLabel(CBPactDistrict(rule));
  let cut = CBPactPercent(CBPactCut(game, rule));
  let i = pb.IndexOf(rule);
  if i < 0 {
    let why = CBPactWhyNot(sys, game, rule);
    if StrLen(why) > 0 {
      return CBTf(n"Cyberbane-Pact-HubClosed", [place, why]);
    }
    let foes = CBPactFoeNames(rule);
    return CBTf(n"Cyberbane-Pact-HubOpen", [place, cut]) + CBPactThirdLine(game, rule) + " "
         + (StrLen(foes) > 0 ? CBTf(n"Cyberbane-Pact-HubWar", [foes]) : CBT(n"Cyberbane-Pact-HubNoWar"));
  }
  if pb.StateAt(i) == CBPactFighting() {
    return CBTf(n"Cyberbane-Pact-HubFighting", [place, cut, CBPactFoesLeft(pb, i)]);
  }
  let out = CBTf(n"Cyberbane-Pact-HubShared", [place, cut]) + CBPactThirdLine(game, rule);
  if pb.MissedAt(i) > 0 {
    out += " " + CBTf(n"Cyberbane-Pact-HubSlipping", [CBPactPercent(CBPactSlipped(pb, i))]);
  }
  if pb.HelpRule() == rule && (pb.HelpState() == CBPactHelpAsked() || pb.HelpState() == CBPactHelpSent()) {
    out += " " + CBTf(pb.HelpState() == CBPactHelpSent() ? n"Cyberbane-Pact-HubHelpSent" : n"Cyberbane-Pact-HubHelp",
                      [CBCapFirst(CBFactionLabel(pb.HelpGang())), CBClockWord(pb.HelpAt())]);
  }
  return out;
}

func CBPactThirdLine(game: GameInstance, rule: Int32) -> String {
  let third = CBPactThird(game, rule);
  return IsNameValid(third) ? " " + CBTf(n"Cyberbane-Pact-HubThird", [CBCapFirst(CBFactionLabel(third)), CBPactPercent(CBPactThirdShare(game, rule))]) : "";
}

// Is this district's call for help still open, so the crew can be sent from the friend's page?
public func CBPactHelpOpenFor(game: GameInstance, rule: Int32) -> Bool {
  let pb = CBPactBook.Get(game);
  return IsDefined(pb) && pb.HelpState() == CBPactHelpAsked() && pb.HelpRule() == rule && CBGameSeconds(game) < pb.HelpAt();
}

// A district on the Hub's map: shared, or being fought for (UI/HubCrew.reds, CBCrewMapLines).
public func CBPactMapLine(game: GameInstance, district: CName) -> String {
  let pb = CBPactBook.Get(game);
  let i = IsDefined(pb) && CBCrewTurfOn() ? pb.InDistrict(district) : -1;
  if i < 0 {
    return "";
  }
  let rule = pb.RuleAt(i);
  let friend = CBFactionLabel(CBPactFriend(rule));
  if pb.StateAt(i) == CBPactFighting() {
    return CBTf(n"Cyberbane-Pact-MapFighting", [friend, CBPactFoesLeft(pb, i)]) + "\n";
  }
  return CBTf(n"Cyberbane-Pact-MapShared", [friend, CBPactPercent(CBPactCut(game, rule))]) + "\n";
}

// The Standing page's "right now": help asked for and not settled yet; "" when there is none.
public func CBPactNowLine(game: GameInstance) -> String {
  let pb = CBPactBook.Get(game);
  if !IsDefined(pb) || pb.HelpState() != CBPactHelpAsked() || !pb.HelpWantsV() {
    return "";
  }
  return CBTf(n"Cyberbane-Pact-NowHelp", [CBCapFirst(CBFactionLabel(CBPactFriend(pb.HelpRule()))), CBDistrictLabel(CBPactDistrict(pb.HelpRule())), CBClockWord(pb.HelpAt())]);
}

// A line of History, the district beside it already; "" for any other entry.
public func CBPactLogLine(kind: CName, gang: String) -> String {
  if Equals(kind, n"PactAgreed") { return CBTf(n"Cyberbane-Pact-LogAgreed", [gang]); }
  if Equals(kind, n"PactShared") { return CBTf(n"Cyberbane-Pact-LogShared", [gang]); }
  if Equals(kind, n"PactOver") { return CBTf(n"Cyberbane-Pact-LogOver", [gang]); }
  if Equals(kind, n"PactHeld") { return CBTf(n"Cyberbane-Pact-LogHeld", [gang]); }
  if Equals(kind, n"PactLostGround") { return CBTf(n"Cyberbane-Pact-LogLost", [gang]); }
  return "";
}
