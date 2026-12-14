// Cyberbane - How V treats the crew
//
// How each of the crew feels about V past loyalty. Time V gives them warms them and earns loyalty, once a game day each:
// sitting down to talk, a drink at home, a thank-you, a check-in by text. Being hard on them costs loyalty and leaves a
// grudge, and a grudge brings the day they would sell V out closer (Reactions/Crew.reds, CBCrewWillBetray). The warmer
// they are, the more of themselves they tell.

public func CBTalkActHeartSit() -> Int32 = 73
public func CBTalkActHeartDrink() -> Int32 = 74
public func CBTalkActHeartThanks() -> Int32 = 75
public func CBTalkActHeartPush() -> Int32 = 76      // "Shut up and pull yourself together."
public func CBTalkActHeartBelittle() -> Int32 = 77  // "You talk too much."
public func CBTalkActHeartWarn() -> Int32 = 78      // "Don't make me repeat myself."

// Once a game day each.
public func CBHeartDidSit() -> Int32 = 1
public func CBHeartDidDrink() -> Int32 = 2
public func CBHeartDidThanks() -> Int32 = 4
public func CBHeartDidTextCheck() -> Int32 = 16
public func CBHeartDidPush() -> Int32 = 32
public func CBHeartDidBelittle() -> Int32 = 64
public func CBHeartDidWarn() -> Int32 = 128

// Warmth or a grudge going up, by the title V goes by (Head of the Family, Blood Is Thicker, Iron Hand, Under One Roof).
// Only a rise: what cools them or eases a grudge is never changed. A rise is never rounded away to nothing.
func CBTitledGain(game: GameInstance, delta: Int32, warmth: Bool) -> Int32 {
  let sys = CyberbaneSystem.Get(game);
  if delta <= 0 || !IsDefined(sys) {
    return delta;
  }
  let perk = sys.WornPerk();
  let mult = warmth ? perk.crewWarmthMult : perk.crewGrudgeMult;
  return AbsF(mult - 1.0) < 0.001 ? delta : Max(1, RoundF(Cast<Float>(delta) * mult));
}

public class CBCrewHeartBook extends ScriptableSystem {
  private persistent let m_id: array<Int32>;
  private persistent let m_warmth: array<Int32>;
  private persistent let m_grudge: array<Int32>;   // 0..100: how much of V's treatment they hold against V
  private persistent let m_day: array<Int32>;      // the game day m_done is for, one up
  private persistent let m_done: array<Int32>;

  public static func Get(game: GameInstance) -> ref<CBCrewHeartBook> {
    let c = GameInstance.GetScriptableSystemsContainer(game);
    return IsDefined(c) ? c.Get(n"CBCrewHeartBook") as CBCrewHeartBook : null;
  }

  private func OnRestored(saveVersion: Int32, gameVersion: Int32) -> Void {
    this.TrimTo(this.Count());
  }

  public func Count() -> Int32 {
    return Min(Min(Min(ArraySize(this.m_id), ArraySize(this.m_warmth)), ArraySize(this.m_grudge)),
               Min(ArraySize(this.m_day), ArraySize(this.m_done)));
  }

  private func TrimTo(n: Int32) -> Void {
    ArrayResize(this.m_id, n);
    ArrayResize(this.m_warmth, n);
    ArrayResize(this.m_grudge, n);
    ArrayResize(this.m_day, n);
    ArrayResize(this.m_done, n);
  }

  private func Find(id: Int32) -> Int32 {
    let i = 0;
    let n = this.Count();
    while i < n {
      if this.m_id[i] == id {
        return i;
      }
      i += 1;
    }
    return -1;
  }

  // Their row, made when first asked for.
  private func Row(id: Int32) -> Int32 {
    let k = this.Find(id);
    if k >= 0 || id <= 0 {
      return k;
    }
    let n = this.Count();
    this.TrimTo(n);
    ArrayPush(this.m_id, id);
    ArrayPush(this.m_warmth, 0);
    ArrayPush(this.m_grudge, 0);
    ArrayPush(this.m_day, 0);
    ArrayPush(this.m_done, 0);
    return n;
  }

  public func Warmth(id: Int32) -> Int32 {
    let k = this.Find(id);
    return k >= 0 ? this.m_warmth[k] : 0;
  }

  public func AddWarmth(id: Int32, delta: Int32) -> Void {
    let k = this.Row(id);
    if k >= 0 {
      this.m_warmth[k] = Clamp(this.m_warmth[k] + CBTitledGain(this.GetGameInstance(), delta, true), 0, 100);
    }
  }

  public func Grudge(id: Int32) -> Int32 {
    let k = this.Find(id);
    return k >= 0 ? this.m_grudge[k] : 0;
  }

  public func AddGrudge(id: Int32, delta: Int32) -> Void {
    let k = this.Row(id);
    if k >= 0 {
      this.m_grudge[k] = Clamp(this.m_grudge[k] + CBTitledGain(this.GetGameInstance(), delta, false), 0, 100);
    }
  }

  // Done today: the mask starts over on a new game day.
  public func Did(id: Int32, bit: Int32, day: Int32) -> Bool {
    let k = this.Find(id);
    return k >= 0 && this.m_day[k] == day + 1 && (this.m_done[k] & bit) != 0;
  }

  public func SetDid(id: Int32, bit: Int32, day: Int32) -> Void {
    let k = this.Row(id);
    if k < 0 {
      return;
    }
    if this.m_day[k] != day + 1 {
      this.m_day[k] = day + 1;
      this.m_done[k] = 0;
    }
    this.m_done[k] = this.m_done[k] | bit;
  }

  // Off the roster: nothing of theirs is kept.
  public func Drop(id: Int32) -> Void {
    let k = this.Find(id);
    if k < 0 {
      return;
    }
    this.TrimTo(this.Count());
    ArrayErase(this.m_id, k);
    ArrayErase(this.m_warmth, k);
    ArrayErase(this.m_grudge, k);
    ArrayErase(this.m_day, k);
    ArrayErase(this.m_done, k);
  }

  public func Clear() -> Void {
    this.TrimTo(0);
  }
}

// How they feel about V, in a word, for the Crew page: a grudge speaks louder than warmth.
public func CBHeartWord(game: GameInstance, m: ref<CBCrewMember>) -> String {
  let hb = CBCrewHeartBook.Get(game);
  if !IsDefined(hb) || !IsDefined(m) {
    return "";
  }
  let g = hb.Grudge(m.id);
  if g >= 60 { return CBT(n"Cyberbane-CrewHeart-WordBitter"); }
  if g >= 30 { return CBT(n"Cyberbane-CrewHeart-WordSore"); }
  let w = hb.Warmth(m.id);
  if w >= 75 { return CBT(n"Cyberbane-CrewHeart-WordFamily"); }
  if w >= 50 { return CBT(n"Cyberbane-CrewHeart-WordClose"); }
  if w >= 25 { return CBT(n"Cyberbane-CrewHeart-WordWarm"); }
  return CBT(n"Cyberbane-CrewHeart-WordCrew");
}

// How much nearer selling V out their grudge brings them: loyalty they would betray at, on top of the usual line.
public func CBHeartBetrayLift(game: GameInstance, id: Int32) -> Int32 {
  let hb = CBCrewHeartBook.Get(game);
  return IsDefined(hb) ? hb.Grudge(id) / CBConfig.HeartGrudgePerBetrayPoint() : 0;
}

// Off the roster (CBCrewBook.Remove): how they felt and their two bodies are forgotten, and they are no longer at home.
public func CBHeartMemberLeaves(game: GameInstance, id: Int32) -> Void {
  let hb = CBCrewHeartBook.Get(game);
  if IsDefined(hb) {
    hb.Drop(id);
  }
  let bodies = CBCrewBodyBook.Get(game);
  if IsDefined(bodies) {
    bodies.Drop(id);
  }
  let bonds = CBCrewBondBook.Get(game);
  if IsDefined(bonds) {
    bonds.Drop(id);
  }
  CBHQMemberLeaves(game, id);
}

// Kindness, once a day of each kind: warmer, more loyal, and a little of any grudge let go.
func CBHeartKind(hb: ref<CBCrewHeartBook>, m: ref<CBCrewMember>, bit: Int32, day: Int32, warmth: Int32) -> Bool {
  if hb.Did(m.id, bit, day) {
    return false;
  }
  hb.SetDid(m.id, bit, day);
  hb.AddWarmth(m.id, warmth);
  hb.AddGrudge(m.id, -CBConfig.HeartKindEasesGrudge());
  CBCrewLoyalty(m, 1, CBCrewWhyNone());
  return true;
}

// ---- Face to face ----------------------------------------------------------------------------------------------------

// Their lines in a talk with V (Reactions/CrewHome.reds, CBCrewTalkLines): before "What next".
public func CBHeartTalkLines(sys: ref<CyberbaneSystem>, game: GameInstance, t: ref<CBTalkTarget>, m: ref<CBCrewMember>,
                             out lines: array<ref<CBTalkLine>>) -> Void {
  let hb = CBCrewHeartBook.Get(game);
  if !IsDefined(hb) || !IsDefined(m) {
    return;
  }
  let day = CBGameDay(game);
  let sit = CBTalkMakeLine(CBT(n"Cyberbane-CrewHeart-SaySit"), CBTalkActHeartSit(), t"ChoiceCaptionParts.SitIcon");
  sit.said = CBTalkDid(t.npc, CBTalkActHeartSit());
  ArrayPush(lines, sit);
  if CBOnHomeGround(game) {
    let drink = CBTalkMakeLine(CBT(n"Cyberbane-CrewHeart-SayDrink"), CBTalkActHeartDrink(), t"ChoiceCaptionParts.DrinkIcon");
    drink.said = CBTalkDid(t.npc, CBTalkActHeartDrink());
    ArrayPush(lines, drink);
  }
  if CBAtHQ(game) && CBCrewAtHQ(game, m.id) {
    let life = CBTalkMakeLine(CBT(n"Cyberbane-Stronghold-AskHowIsThePlace"), CBTalkActHomeLife(), t"ChoiceCaptionParts.TalkIcon");
    life.said = CBTalkDid(t.npc, CBTalkActHomeLife());
    ArrayPush(lines, life);
  }
  // Thanks once a day: said, it waits for tomorrow rather than crowding the list.
  if !hb.Did(m.id, CBHeartDidThanks(), day) {
    ArrayPush(lines, CBTalkMakeLine(CBT(n"Cyberbane-CrewHeart-SayThanks"), CBTalkActHeartThanks(), t"ChoiceCaptionParts.TalkIcon"));
  }
  // Being hard on them: one of the three a day, and gone once said.
  if !hb.Did(m.id, CBHeartDidPush() | CBHeartDidBelittle() | CBHeartDidWarn(), day) {
    ArrayPush(lines, CBTalkMakeLine(CBT(n"Cyberbane-CrewHeart-SayPush"), CBTalkActHeartPush(), t"ChoiceCaptionParts.HitIcon"));
    ArrayPush(lines, CBTalkMakeLine(CBT(n"Cyberbane-CrewHeart-SayBelittle"), CBTalkActHeartBelittle(), t"ChoiceCaptionParts.HitIcon"));
    ArrayPush(lines, CBTalkMakeLine(CBT(n"Cyberbane-CrewHeart-SayWarn"), CBTalkActHeartWarn(), t"ChoiceCaptionParts.HitIcon"));
  }
}

public func CBHeartIsAct(choice: Int32) -> Bool {
  return choice == CBTalkActHeartSit() || choice == CBTalkActHeartDrink() || choice == CBTalkActHeartThanks()
      || choice == CBTalkActHeartPush() || choice == CBTalkActHeartBelittle() || choice == CBTalkActHeartWarn()
      || choice == CBTalkActHomeLife();
}

public func CBHeartTalkAnswer(sys: ref<CyberbaneSystem>, game: GameInstance, t: ref<CBTalkTarget>, m: ref<CBCrewMember>,
                              choice: Int32) -> ref<CBTalkAnswer> {
  let hb = CBCrewHeartBook.Get(game);
  if !IsDefined(hb) || !IsDefined(m) {
    return null;
  }
  let day = CBGameDay(game);
  let temper = CBCrewTemper(m);
  if choice == CBTalkActHomeLife() {
    return CBTalkSay(CBHQLifeLine(sys, game, m), n"");
  }
  if choice == CBTalkActHeartSit() {
    let story = CBHeartStory(game, hb, m);
    if !CBHeartKind(hb, m, CBHeartDidSit(), day, CBConfig.HeartSitWarmth()) {
      return CBTalkSay(CBLineOf([CBT(n"Cyberbane-CrewHeart-SitAgain1"), CBT(n"Cyberbane-CrewHeart-SitAgain2")]), n"");
    }
    // Every other day, somebody with a past with V brings up an old job instead (Reactions/CrewBonds.reds): it warms
    // them a little more than the usual talk.
    if (m.seed + day) % 2 == 0 && !hb.Did(m.id, CBHeartDidRecall(), day) && CBCrewHasPast(game, m.id) {
      hb.SetDid(m.id, CBHeartDidRecall(), day);
      hb.AddWarmth(m.id, CBConfig.HeartRecallWarmth());
      return CBTalkSay(CBCrewRecall(sys, game, m), n"");
    }
    return CBTalkSay(story, n"");
  }
  if choice == CBTalkActHeartDrink() {
    if !CBHeartKind(hb, m, CBHeartDidDrink(), day, CBConfig.HeartDrinkWarmth()) {
      return CBTalkSay(CBLineOf([CBT(n"Cyberbane-CrewHeart-DrinkAgain1"), CBT(n"Cyberbane-CrewHeart-DrinkAgain2")]), n"");
    }
    // A drink is a drink: the game's own, as a bottle from V's pocket would give it.
    let player = GetPlayer(game);
    if IsDefined(player) {
      StatusEffectHelper.ApplyStatusEffect(player, t"BaseStatusEffect.Drunk");
    }
    return CBTalkSay(CBHeartToast(temper, m.seed + day), n"");
  }
  if choice == CBTalkActHeartThanks() {
    if !CBHeartKind(hb, m, CBHeartDidThanks(), day, CBConfig.HeartThanksWarmth()) {
      return CBTalkSay(CBLineOf([CBT(n"Cyberbane-CrewHeart-ThanksAgain1"), CBT(n"Cyberbane-CrewHeart-ThanksAgain2")]), n"");
    }
    return CBTalkSay(CBT(StringToName("Cyberbane-CrewHeart-Thanks" + CBHeartTemperTag(temper) + IntToString(Abs(m.seed + day) % 2))), n"");
  }
  if choice == CBTalkActHeartPush() || choice == CBTalkActHeartBelittle() || choice == CBTalkActHeartWarn() {
    return CBHeartHarsh(sys, game, hb, m, choice, day);
  }
  return null;
}

// Hard words: loyalty lost and a grudge kept, each temperament taking it its own way. The one in it for the money
// shrugs off most of it; the hothead takes it worst; a warning frightens the careful one into line, and they resent it.
func CBHeartHarsh(sys: ref<CyberbaneSystem>, game: GameInstance, hb: ref<CBCrewHeartBook>, m: ref<CBCrewMember>, choice: Int32,
                  day: Int32) -> ref<CBTalkAnswer> {
  let temper = CBCrewTemper(m);
  let tag = CBHeartTemperTag(temper);
  let kind = "";
  let bit = 0;
  let loyalty = 0;
  let grudge = 0;
  if choice == CBTalkActHeartPush() {
    kind = "Push";
    bit = CBHeartDidPush();
    loyalty = temper == CBTemperHothead() ? -5 : (temper == CBTemperMoney() ? -1 : -3);
    grudge = 10;
  }
  if choice == CBTalkActHeartBelittle() {
    kind = "Belittle";
    bit = CBHeartDidBelittle();
    loyalty = temper == CBTemperHothead() ? -6 : (temper == CBTemperMoney() ? -2 : -4);
    grudge = 15;
  }
  if choice == CBTalkActHeartWarn() {
    kind = "Warn";
    bit = CBHeartDidWarn();
    loyalty = temper == CBTemperCareful() ? -1 : (temper == CBTemperHothead() ? -5 : -3);
    grudge = temper == CBTemperCareful() ? 20 : 12;
  }
  hb.SetDid(m.id, bit, day);
  hb.AddWarmth(m.id, -CBConfig.HeartHarshCoolsWarmth());
  hb.AddGrudge(m.id, grudge);
  m.loyalty = Clamp(m.loyalty + loyalty, 0, 100);
  CBFileLog(sys, n"CrewHarsh", CBGameSeconds(game), sys.GetCurrentDistrict(), m.faction, Cast<Float>(loyalty));
  CBLog.Info(n"Crew", s"V was hard on one of the crew: loyalty \(loyalty), grudge now \(hb.Grudge(m.id)).");
  // Their voice, annoyed: the game's own line for being shoved, whatever their voice says in it.
  return CBTalkSay(CBT(StringToName("Cyberbane-CrewHeart-" + kind + tag)), n"bump");
}

// Something about themselves: closer the warmer they are, a different one each day.
func CBHeartStory(game: GameInstance, hb: ref<CBCrewHeartBook>, m: ref<CBCrewMember>) -> String {
  let w = hb.Warmth(m.id);
  let tier = w >= 75 ? "Family" : (w >= 35 ? "Close" : "");
  let n = Abs(m.seed + CBGameDay(game)) % 3;
  return CBT(StringToName("Cyberbane-CrewHeart-Story" + CBHeartTemperTag(CBCrewTemper(m)) + tier + IntToString(n)));
}

func CBHeartToast(t: Int32, seed: Int32) -> String {
  return CBT(StringToName("Cyberbane-CrewHeart-Toast" + CBHeartTemperTag(t) + IntToString(Abs(seed) % 3)));
}

func CBHeartTemperTag(t: Int32) -> String {
  if t == CBTemperHothead() { return "Hothead"; }
  if t == CBTemperCareful() { return "Careful"; }
  if t == CBTemperOldGang() { return "OldGang"; }
  return "Money";
}

// ---- By text ---------------------------------------------------------------------------------------------------------

public func CBPhoneRowCheckIn() -> Int32 = 31
public func CBPhoneRowMeetHome() -> Int32 = 32
public func CBPhoneRowThanks() -> Int32 = 33

// Their own thread's extra rows (Reactions/Crew.reds, CBCrewPhoneRows).
public func CBHeartPhoneRows(game: GameInstance, m: ref<CBCrewMember>, out rows: array<Int32>) -> Void {
  let book = CBCrewBook.Get(game);
  if !IsDefined(m) || !IsDefined(book) {
    return;
  }
  ArrayPush(rows, CBPhoneRowCheckIn());
  if CBHQHome(game) >= 0 && !book.IsOut(m.id) && !CBCrewAtHQ(game, m.id) {
    ArrayPush(rows, CBPhoneRowMeetHome());
  }
  ArrayPush(rows, CBPhoneRowThanks());
}

public func CBHeartIsPhoneRow(row: Int32) -> Bool {
  return row >= CBPhoneRowCheckIn() && row <= CBPhoneRowThanks();
}

public func CBHeartPhoneRowText(game: GameInstance, m: ref<CBCrewMember>, row: Int32) -> String {
  if row == CBPhoneRowCheckIn() { return CBT(n"Cyberbane-CrewHeart-TextCheckIn"); }
  if row == CBPhoneRowMeetHome() { return CBT(n"Cyberbane-CrewHeart-TextMeetHome"); }
  if row == CBPhoneRowThanks() { return CBT(n"Cyberbane-CrewHeart-TextThanks"); }
  return "";
}

// Their reply, as their own text.
public func CBHeartPhoneReply(sys: ref<CyberbaneSystem>, game: GameInstance, m: ref<CBCrewMember>, row: Int32) -> Void {
  let hb = CBCrewHeartBook.Get(game);
  if !IsDefined(hb) || !IsDefined(m) {
    return;
  }
  let day = CBGameDay(game);
  let tag = CBHeartTemperTag(CBCrewTemper(m));
  let reply = "";
  if row == CBPhoneRowCheckIn() {
    CBHeartKind(hb, m, CBHeartDidTextCheck(), day, 1);
    reply = CBCrewHurt(m, CBGameSeconds(game)) ? CBT(n"Cyberbane-CrewHeart-ReplyHurt")
          : CBT(StringToName("Cyberbane-CrewHeart-ReplyCheckIn" + tag + (m.loyalty >= 60 ? "Good" : "Low")));
  }
  if row == CBPhoneRowMeetHome() {
    let why = CBHQInvite(sys, game, m);
    reply = StrLen(why) > 0 ? why : CBLineOf([CBT(n"Cyberbane-CrewHeart-ReplyMeet1"), CBT(n"Cyberbane-CrewHeart-ReplyMeet2")]);
  }
  if row == CBPhoneRowThanks() {
    // One thanks a day counts, said or texted.
    CBHeartKind(hb, m, CBHeartDidThanks(), day, 1);
    reply = CBT(StringToName("Cyberbane-CrewHeart-ReplyThanks" + tag));
  }
  if StrLen(reply) > 0 {
    CBCrewText(sys, game, m, reply);
  }
}
