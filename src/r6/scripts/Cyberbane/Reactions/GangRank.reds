// Cyberbane - In the gang: a rank, the gang's one rule, its dues, and what turning on them costs
//
// V's membership is still the one in CBWarBook (Reactions/Allies.reds, [66]). This book keeps only V's place in it, and
// follows the membership: whenever the two differ, the book starts again for the gang V is in now (CBRankSync). So every
// way of leaving (quitting, their posture dropping, a rule broken twice, a betrayal, a new game) clears the rank without
// any of them having to.
//
// What V earns or breaks comes in through the History door (CBFileLog, CBRankHears): a duty done, their people saved or
// stood with in a fight, a district they took, a street they guard hurt, a surrender shot, a deal with their enemies.
// Two more doors: a Rival's death (CBHierarchyOnSlain) and a witnessed kill (Signals/CombatSignals.reds).
// "Freeze reputation" in Mod Settings keeps the rules and the betrayal out of it, as it keeps every standing change out.

public func CBRankProspect() -> Int32 = 0
public func CBRankSoldier() -> Int32 = 1
public func CBRankLieutenant() -> Int32 = 2
public func CBRankRightHand() -> Int32 = 3

// The gang's one rule, from its code (Data/GangCodes.reds): the people of the district they guard, a surrender they
// would never shoot, or, for every other gang, no deals with their enemies.
public func CBRuleGuards() -> Int32 = 1
public func CBRuleSurrender() -> Int32 = 2
public func CBRuleDeals() -> Int32 = 3

// The right hand's word in a fight for their chair (CBRankStruggleLines).
public func CBTalkActBackHeir() -> Int32 = 89
public func CBTalkActBackClaimant() -> Int32 = 90

public class CBRankBook extends ScriptableSystem {
  private persistent let m_gang: CName;
  private persistent let m_points: Int32;
  private persistent let m_rank: Int32;
  private persistent let m_warnedAt: Float;
  private persistent let m_duesAt: Float;
  private persistent let m_traitorOf: CName;
  private persistent let m_traitorAt: Float;

  public static func Get(game: GameInstance) -> ref<CBRankBook> {
    let container = GameInstance.GetScriptableSystemsContainer(game);
    if !IsDefined(container) {
      return null;
    }
    return container.Get(n"CBRankBook") as CBRankBook;
  }

  public func Gang() -> CName { return this.m_gang; }
  public func Points() -> Int32 { return this.m_points; }
  public func Rank() -> Int32 { return this.m_rank; }
  public func WarnedAt() -> Float { return this.m_warnedAt; }
  public func DuesAt() -> Float { return this.m_duesAt; }
  public func TraitorOf() -> CName { return this.m_traitorOf; }
  public func TraitorAt() -> Float { return this.m_traitorAt; }

  public func Start(gang: CName, points: Int32, rank: Int32, now: Float) -> Void {
    this.m_gang = gang;
    this.m_points = points;
    this.m_rank = rank;
    this.m_warnedAt = 0.0;
    this.m_duesAt = now;
  }

  public func Earn(points: Int32) -> Void {
    this.m_points += points;
  }

  public func SetRank(rank: Int32) -> Void {
    this.m_rank = rank;
  }

  public func Warn(now: Float) -> Void {
    this.m_warnedAt = now;
  }

  public func DuesDone(now: Float) -> Void {
    this.m_duesAt = now;
  }

  public func Traitor(gang: CName, now: Float) -> Void {
    this.m_traitorOf = gang;
    this.m_traitorAt = now;
  }
}

// ---- Reading it ----------------------------------------------------------------------------------------------------

// V's rank in the gang V is one of, -1 for none (or with "One of theirs" off). Reads only: the Hub asks it.
public func CBRankOf(game: GameInstance) -> Int32 {
  let mine = CBOneOfTheirsGang(game);
  let book = CBRankBook.Get(game);
  if Equals(mine, n"") || !IsDefined(book) {
    return -1;
  }
  return Equals(book.Gang(), mine) ? book.Rank() : CBRankProspect();
}

public func CBRankForPoints(points: Int32) -> Int32 {
  if points >= CBConfig.RankRightHandPoints() { return CBRankRightHand(); }
  if points >= CBConfig.RankLieutenantPoints() { return CBRankLieutenant(); }
  if points >= CBConfig.RankSoldierPoints() { return CBRankSoldier(); }
  return CBRankProspect();
}

// The rank as a word, in lower case, for a sentence.
public func CBRankWord(rank: Int32) -> String {
  if rank == CBRankRightHand() { return CBT(n"Cyberbane-GangRank-RightHand"); }
  if rank == CBRankLieutenant() { return CBT(n"Cyberbane-GangRank-Lieutenant"); }
  if rank == CBRankSoldier() { return CBT(n"Cyberbane-GangRank-Soldier"); }
  return CBT(n"Cyberbane-GangRank-Prospect");
}

// Their Rivals come first, for a while after V turned on them (Spawn/Queue.reds, CBLanePick). n"" for nobody.
public func CBTraitorHunters(game: GameInstance) -> CName {
  let book = CBRankBook.Get(game);
  if !IsDefined(book) || Equals(book.TraitorOf(), n"") {
    return n"";
  }
  return CBGameSeconds(game) - book.TraitorAt() < CBConfig.TraitorDays() * CBConfig.SecondsPerDay() ? book.TraitorOf() : n"";
}

// The gangs that guard a district's ordinary people, the one list CBGuardiansHear (Model/Reputation.reds) and the
// guards rule both read: a gang whose rule is its district's people is a gang whose hurt people are noticed.
public func CBGuardingGangs() -> array<CName> {
  return [n"SixthStreet", n"Mox"];
}

public func CBGangRule(gang: CName) -> Int32 {
  let c = CBCodeOf(gang);
  if CBGangCodesOn() && IsDefined(c) {
    let guarding = CBGuardingGangs();
    if NotEquals(c.guards, n"") && ArrayContains(guarding, gang) {
      return CBRuleGuards();
    }
    if c.shotHands > 1.0 {
      return CBRuleSurrender();
    }
  }
  return CBRuleDeals();
}

// The rule as they say it: a whole sentence.
public func CBGangRuleLine(gang: CName) -> String {
  let rule = CBGangRule(gang);
  if rule == CBRuleGuards() {
    let c = CBCodeOf(gang);
    return CBTf(n"Cyberbane-GangRank-RuleGuards", [IsDefined(c) ? CBDistrictLabel(c.guards) : ""]);
  }
  if rule == CBRuleSurrender() {
    return CBT(n"Cyberbane-GangRank-RuleSurrender");
  }
  return CBT(n"Cyberbane-GangRank-RuleDeals");
}

func CBGangFoeOf(sys: ref<CyberbaneSystem>, gang: CName, other: CName) -> Bool {
  let content = sys.GetContent();
  if !IsDefined(content) || Equals(other, n"") {
    return false;
  }
  let foes = CBGangRivalsOf(content, gang);
  return ArrayContains(foes, other);
}

// ---- Keeping it ----------------------------------------------------------------------------------------------------

// The book against the membership; the gang V is in now. A member from before the ranks starts with what their History
// already shows: every duty they came through for since they joined counts.
func CBRankSync(sys: ref<CyberbaneSystem>, game: GameInstance, book: ref<CBRankBook>) -> CName {
  let war = CBWarBook.Get(game);
  let member = IsDefined(war) ? war.OneOfTheirs() : n"";
  if NotEquals(book.Gang(), member) {
    let points = NotEquals(member, n"") ? CBRankPastDuties(sys, member) * CBConfig.RankDutyPoints() : 0;
    book.Start(member, points, CBRankForPoints(points), CBGameSeconds(game));
  }
  return member;
}

func CBRankPastDuties(sys: ref<CyberbaneSystem>, gang: CName) -> Int32 {
  let joined = CBLastLogOf(sys, n"OneOfTheirs");
  let since = IsDefined(joined) && Equals(joined.faction, gang) ? joined.at : 0.0;
  let n = 0;
  for e in sys.GetLog() {
    if IsDefined(e) && Equals(e.kind, n"DutySettled") && Equals(e.faction, gang) && e.value > 0.5 && e.at >= since {
      n += 1;
    }
  }
  return n;
}

// Just joined (Reactions/Allies.reds): a prospect, whatever V was to them before leaving them once, and they say what
// their one rule is.
public func CBRankJoined(sys: ref<CyberbaneSystem>, game: GameInstance, gang: CName) -> Void {
  let book = CBRankBook.Get(game);
  if IsDefined(book) {
    book.Start(gang, 0, CBRankProspect(), CBGameSeconds(game));
  }
  if CBMessagesOn() {
    CBAllyAnswerLater(game, gang, CBTf(n"Cyberbane-GangRank-RuleTold", [CBGangRuleLine(gang)]));
  }
}

// From CBFileLog, for every History entry: what V earns, or breaks, in the gang V is one of.
public func CBRankHears(sys: ref<CyberbaneSystem>, kind: CName, faction: CName, value: Float) -> Void {
  let game = sys.GetGameInstance();
  let mine = CBOneOfTheirsGang(game);
  if Equals(mine, n"") {
    return;
  }
  if Equals(faction, mine) {
    if Equals(kind, n"DutySettled") {
      if value > 0.5 {
        CBRankEarn(sys, game, mine, CBConfig.RankDutyPoints());
      }
      return;
    }
    if Equals(kind, n"StoodWith") || Equals(kind, n"PrisonerSaved") || Equals(kind, n"FugitiveSheltered") {
      CBRankEarn(sys, game, mine, CBConfig.RankSavedPoints());
      return;
    }
    if Equals(kind, n"TurfTaken") {
      CBRankEarn(sys, game, mine, CBConfig.RankTurfPoints());
      return;
    }
  }
  let rule = CBGangRule(mine);
  let broke = (rule == CBRuleGuards() && Equals(kind, n"GuardedHurt") && Equals(faction, mine))
           || (rule == CBRuleSurrender() && Equals(kind, n"ShotSurrendered"))
           || (rule == CBRuleDeals() && (Equals(kind, n"Peace") || Equals(kind, n"PeaceFavour") || Equals(kind, n"PactAgreed"))
               && CBGangFoeOf(sys, mine, faction));
  if broke {
    CBRankStrike(sys, game, mine, false, CBTf(n"Cyberbane-GangRank-RuleWarn", [CBGangRuleLine(mine)]), CBT(n"Cyberbane-GangRank-RuleOut"));
  }
}

// Points, and a step up when they come to one: a text from the gang, a gathering for a new lieutenant, and the crew who
// came from them rising with V.
func CBRankEarn(sys: ref<CyberbaneSystem>, game: GameInstance, gang: CName, points: Int32) -> Void {
  let book = CBRankBook.Get(game);
  if !IsDefined(book) || points <= 0 || NotEquals(CBRankSync(sys, game, book), gang) {
    return;
  }
  book.Earn(points);
  let target = CBRankForPoints(book.Points());
  if target <= book.Rank() {
    return;
  }
  book.SetRank(target);
  CBFileLog(sys, n"RankUp", CBGameSeconds(game), CBEventDistrict(sys, game), gang, Cast<Float>(target));
  let risen = CBRankCrewMoved(game, gang, CBConfig.RankCrewLoyalty());
  let party = target == CBRankLieutenant() && CBGatheringsOn();
  if party {
    CBOweCelebration(game, gang);   // the gathering (Spawn/StreetEvents.reds), which sends its own word of where
  }
  if !CBMessagesOn() {
    return;
  }
  let text = "";
  if target == CBRankSoldier() {
    text = CBT(n"Cyberbane-GangRank-UpSoldier");
  } else {
    if target == CBRankLieutenant() {
      text = party ? CBT(n"Cyberbane-GangRank-UpLieutenantParty") : CBT(n"Cyberbane-GangRank-UpLieutenant");
    } else {
      text = CBT(n"Cyberbane-GangRank-UpRightHand");
    }
  }
  if risen > 0 {
    text += " " + CBT(n"Cyberbane-GangRank-UpCrew");
  }
  CBPhoneFromAlly(game, gang, text);
}

// The crew who came from that gang: moved with V, up or down. How many there were.
func CBRankCrewMoved(game: GameInstance, gang: CName, delta: Int32) -> Int32 {
  let book = CBCrewBook.Get(game);
  if !IsDefined(book) || Equals(gang, n"") {
    return 0;
  }
  let n = 0;
  let i = 0;
  while i < book.Count() {
    let m = book.At(i);
    if IsDefined(m) && Equals(m.faction, gang) {
      CBCrewLoyalty(m, delta, delta < 0 ? CBCrewWhyOldGang() : CBCrewWhyNone());
      n += 1;
    }
    i += 1;
  }
  return n;
}

// A strike: the first is a warning, a second inside a week of it ends it. A second for one of theirs killed is a
// betrayal, not a parting. One deed is one strike: a surrender shot that was one of theirs, killed in cold blood, comes
// in through two doors in the same moment, and the second is the same deed.
func CBRankStrike(sys: ref<CyberbaneSystem>, game: GameInstance, gang: CName, killed: Bool, warnLine: String, outLine: String) -> Void {
  let book = CBRankBook.Get(game);
  if !IsDefined(book) || CBReputationFrozen() || NotEquals(CBRankSync(sys, game, book), gang) {
    return;
  }
  let now = CBGameSeconds(game);
  if book.WarnedAt() > 0.0 && now - book.WarnedAt() < CBConfig.StrikeSameSeconds() {
    return;
  }
  if book.WarnedAt() <= 0.0 || now - book.WarnedAt() >= CBConfig.GangWarnDays() * CBConfig.SecondsPerDay() {
    book.Warn(now);
    CBFileLog(sys, n"GangWarned", now, CBEventDistrict(sys, game), gang, 0.0);
    if CBMessagesOn() {
      CBGangAnswerLater(game, gang, warnLine);
    }
    return;
  }
  if killed {
    CBRankBetrayed(sys, game, gang);
    return;
  }
  let war = CBWarBook.Get(game);
  if IsDefined(war) {
    war.SetOneOfTheirs(n"");
  }
  CBTalkSlight(sys, game, gang, CBConfig.LeaveGangStanding());
  CBFileLog(sys, n"LeftGang", now, CBEventDistrict(sys, game), gang, 0.0);
  if CBMessagesOn() {
    CBGangAnswerLater(game, gang, outLine);
  }
}

// V turned on them: out, marked, hated, and their Rivals first in line for a week.
func CBRankBetrayed(sys: ref<CyberbaneSystem>, game: GameInstance, gang: CName) -> Void {
  if CBReputationFrozen() {
    return;
  }
  let now = CBGameSeconds(game);
  let war = CBWarBook.Get(game);
  if IsDefined(war) {
    war.SetOneOfTheirs(n"");
  }
  let book = CBRankBook.Get(game);
  if IsDefined(book) {
    book.Traitor(gang, now);
  }
  let fs = sys.FindFaction(gang);
  if IsDefined(fs) {
    fs.standing = ClampF(fs.standing - CBConfig.BetrayalStanding(), -100.0, 100.0);
    fs.lastIncidentAt = now;
  }
  CBProvoke(sys, game, gang);
  CBRankCrewMoved(game, gang, -CBConfig.BetrayalCrewLoyalty());
  CBFileLog(sys, n"GangBetrayed", now, CBEventDistrict(sys, game), gang, 0.0);
  CBLog.Info(n"Allies", s"V turned on \(NameToString(gang)).");
  if CBMessagesOn() {
    CBGangAnswerLater(game, gang, CBT(n"Cyberbane-GangRank-Betrayed"));
  }
}

// One of their Rivals is dead by V's hand (Rivals/Hierarchy.reds, before the chair is filled again). One of their
// enemies' is a step towards the next rank; one of their own is a betrayal, unless V took a side in their own fight for
// the chair, which is the answer that fight asks for (Spawn/StreetEvents.reds, CBPowerStruggleOnSlain).
public func CBRankOnRivalSlain(sys: ref<CyberbaneSystem>, game: GameInstance, r: ref<CBRival>) -> Void {
  let mine = CBOneOfTheirsGang(game);
  if Equals(mine, n"") || !IsDefined(r) || !sys.RivalDeathByV() {
    return;
  }
  if Equals(r.faction, mine) {
    let life = CBGangLifeBook.Get(game);
    if IsDefined(life) && Equals(life.Gang(), mine) && life.Winner() == 0 && CBGameSeconds(game) <= life.Until()
       && (r.id == life.Heir() || r.id == life.Rival()) {
      return;
    }
    CBRankBetrayed(sys, game, mine);
    return;
  }
  if CBGangFoeOf(sys, mine, r.faction) {
    CBRankEarn(sys, game, mine, CBConfig.RankRivalPoints());
  }
}

// One of theirs killed by V where people saw it, and in cold blood: not in a fight V was already in, where somebody
// of theirs may have come at V first (a guarded door, a job against them), only a killing nobody can call anything
// else. A Rival's death is CBRankOnRivalSlain's.
public func CBRankOnVKill(sys: ref<CyberbaneSystem>, game: GameInstance, info: ref<CBKillInfo>) -> Void {
  if !IsDefined(info) || !info.lethal || !info.witnessed || info.loud || info.victimIsUnique
     || info.victimClass == EnumInt(ECBVictimClass.Rival) {
    return;
  }
  let mine = CBOneOfTheirsGang(game);
  if Equals(mine, n"") || NotEquals(info.faction, mine) {
    return;
  }
  CBRankStrike(sys, game, mine, true, CBT(n"Cyberbane-GangRank-OwnKilledWarn"), "");
}

// Once a week, from the daily round (Reactions/Allies.reds): their dues, less at every rank and none at right hand,
// into their war chest. Short of it, a strike. Only with messages on: money taken without a word is a theft.
public func CBRankDues(sys: ref<CyberbaneSystem>, game: GameInstance, gang: CName, now: Float) -> Void {
  let book = CBRankBook.Get(game);
  if !IsDefined(book) || !CBMessagesOn() || NotEquals(CBRankSync(sys, game, book), gang)
     || now - book.DuesAt() < CBConfig.DuesDays() * CBConfig.SecondsPerDay() {
    return;
  }
  let player = GetPlayer(game);
  if !IsDefined(player) {
    return;   // no V to ask yet: asked again on the next round, never counted as short
  }
  book.DuesDone(now);
  let share = CBRankDuesShare(book.Rank());
  if share <= 0.0 {
    return;
  }
  let amount = CBReward(Max(50, RoundF(CBConfig.DuesBase() * share * CBLootLevelScale(game) / 50.0) * 50));
  if CBTalkTakeMoney(game, player, amount) {
    CBWarEarn(game, gang, Cast<Float>(amount));
    CBFileLog(sys, n"DuesPaid", now, CBEventDistrict(sys, game), gang, Cast<Float>(amount));
    CBPhoneFromAlly(game, gang, CBTf(n"Cyberbane-GangRank-DuesPaid", [s"\(amount)"]));
    return;
  }
  CBRankStrike(sys, game, gang, false, CBTf(n"Cyberbane-GangRank-DuesWarn", [s"\(amount)"]), CBT(n"Cyberbane-GangRank-DuesOut"));
}

func CBRankDuesShare(rank: Int32) -> Float {
  if rank >= CBRankRightHand() { return 0.0; }
  if rank == CBRankLieutenant() { return 0.3; }
  if rank == CBRankSoldier() { return 0.6; }
  return 1.0;
}

// ---- The right hand's word -----------------------------------------------------------------------------------------

// Their chair is fought over (Spawn/StreetEvents.reds, CBGangLifeBook) and V is their right hand: V can name who takes
// it, to any of their people, without a shot. The same struggle a death settles, settled by word.
func CBRankStruggleOpen(sys: ref<CyberbaneSystem>, game: GameInstance, gang: CName) -> ref<CBGangLifeBook> {
  let life = CBGangLifeBook.Get(game);
  if !IsDefined(life) || Equals(gang, n"") || NotEquals(life.Gang(), gang) || life.Winner() > 0
     || CBGameSeconds(game) > life.Until() || NotEquals(CBOneOfTheirsGang(game), gang) || CBRankOf(game) < CBRankRightHand()
     || !CBRivalStillAround(sys.FindRivalById(life.Heir())) || !CBRivalStillAround(sys.FindRivalById(life.Rival())) {
    return null;
  }
  return life;
}

public func CBRankStruggleLines(sys: ref<CyberbaneSystem>, game: GameInstance, t: ref<CBTalkTarget>) -> array<ref<CBTalkLine>> {
  let out: array<ref<CBTalkLine>>;
  let life = IsDefined(t) ? CBRankStruggleOpen(sys, game, t.faction) : null;
  if !IsDefined(life) {
    return out;
  }
  let content = sys.GetContent();
  ArrayPush(out, CBTalkMakeLine(CBTf(n"Cyberbane-GangRank-BackClaimant", [CBRivalDisplayName(content, sys.FindRivalById(life.Heir()))]), CBTalkActBackHeir(), TDBID.None()));
  ArrayPush(out, CBTalkMakeLine(CBTf(n"Cyberbane-GangRank-BackClaimant", [CBRivalDisplayName(content, sys.FindRivalById(life.Rival()))]), CBTalkActBackClaimant(), TDBID.None()));
  return out;
}

public func CBRankBackAnswer(sys: ref<CyberbaneSystem>, game: GameInstance, t: ref<CBTalkTarget>, choice: Int32) -> ref<CBTalkAnswer> {
  let life = IsDefined(t) ? CBRankStruggleOpen(sys, game, t.faction) : null;
  let fs = IsDefined(t) ? sys.FindFaction(t.faction) : null;
  if !IsDefined(life) || !IsDefined(fs) {
    return CBTalkSay(CBT(n"Cyberbane-GangRank-BackTooLate"), n"");
  }
  let w = sys.FindRivalById(choice == CBTalkActBackHeir() ? life.Heir() : life.Rival());
  CBStruggleSeat(sys, game, fs, w);
  return CBTalkSay(CBTf(n"Cyberbane-GangRank-BackSaid", [CBRivalDisplayName(sys.GetContent(), w)]), n"");
}
