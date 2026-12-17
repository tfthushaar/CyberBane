// Cyberbane - Crew bonds
//
// What V has settled with each of the crew beyond orders, kept in a book of its own so no older book's save changes:
// the nickname they go by, a bonus out of V's pocket, the crew fund shared out, and a party at the stronghold owed after
// a win.
//
// A nickname is earned by default: the street gives them one at rank 3 (CBCrewNickname), a Rival who came over keeps
// the one they earned against V. V can give them one of V's own, or take it away, from Rename on their file. The
// "Crew nicknames" setting switches every one of them off.

public func CBCrewNickEarned() -> Int32 = 0
public func CBCrewNickOwn() -> Int32 = 1
public func CBCrewNickNone() -> Int32 = 2

public class CBCrewNick {
  public persistent let member: Int32;
  public persistent let mode: Int32;
  public persistent let letters: array<Int32>;   // places in CBCrewNameAlphabet, one up; only for CBCrewNickOwn
}

public class CBCrewBonus {
  public persistent let member: Int32;
  public persistent let day: Int32;      // the game day of their last bonus, one up
  public persistent let streak: Int32;   // bonuses close together: each counts for less
}

// What a party at the stronghold is for.
public func CBPartyNone() -> Int32 = 0
public func CBPartyDistrict() -> Int32 = 1
public func CBPartyWar() -> Int32 = 2

public class CBCrewBondBook extends ScriptableSystem {
  private persistent let m_nicks: array<ref<CBCrewNick>>;
  private persistent let m_bonuses: array<ref<CBCrewBonus>>;
  // The game day the crew fund was last shared out, one up.
  private persistent let m_shareDay: Int32;
  // A party owed: what for (CBPartyDistrict, CBPartyWar), the district or gang, the game day it was won, one up, and
  // whether it has been held.
  private persistent let m_partyKind: Int32;
  private persistent let m_partyWhat: CName;
  private persistent let m_partyDay: Int32;
  private persistent let m_partyHeld: Bool;

  public static func Get(game: GameInstance) -> ref<CBCrewBondBook> {
    let c = GameInstance.GetScriptableSystemsContainer(game);
    return IsDefined(c) ? c.Get(n"CBCrewBondBook") as CBCrewBondBook : null;
  }

  public func Clear() -> Void {
    ArrayClear(this.m_nicks);
    ArrayClear(this.m_bonuses);
    this.m_shareDay = 0;
    this.m_partyKind = CBPartyNone();
    this.m_partyWhat = n"";
    this.m_partyDay = 0;
    this.m_partyHeld = false;
  }

  // ---- Bonuses ----

  private func BonusEntry(member: Int32) -> ref<CBCrewBonus> {
    for b in this.m_bonuses {
      if IsDefined(b) && b.member == member {
        return b;
      }
    }
    return null;
  }

  // The last bonus's game day, -1 for none.
  public func BonusDay(member: Int32) -> Int32 {
    let b = this.BonusEntry(member);
    return IsDefined(b) ? b.day - 1 : -1;
  }

  public func BonusStreak(member: Int32) -> Int32 {
    let b = this.BonusEntry(member);
    return IsDefined(b) ? b.streak : 0;
  }

  public func NoteBonus(member: Int32, day: Int32, streak: Int32) -> Void {
    let b = this.BonusEntry(member);
    if !IsDefined(b) {
      b = new CBCrewBonus();
      b.member = member;
      ArrayPush(this.m_bonuses, b);
    }
    b.day = day + 1;
    b.streak = streak;
  }

  // Off the roster: their bonuses go. Their nickname stays, for the memorial.
  public func Drop(member: Int32) -> Void {
    let keep: array<ref<CBCrewBonus>>;
    for b in this.m_bonuses {
      if IsDefined(b) && b.member != member {
        ArrayPush(keep, b);
      }
    }
    this.m_bonuses = keep;
  }

  // ---- The crew fund shared out ----

  public func ShareDay() -> Int32 { return this.m_shareDay - 1; }
  public func NoteShare(day: Int32) -> Void { this.m_shareDay = day + 1; }

  // ---- A party ----

  public func PartyKind() -> Int32 { return this.m_partyKind; }
  public func PartyWhat() -> CName { return this.m_partyWhat; }
  public func PartyDay() -> Int32 { return this.m_partyDay - 1; }
  public func PartyHeld() -> Bool { return this.m_partyHeld; }

  public func OweParty(kind: Int32, what: CName, day: Int32) -> Void {
    this.m_partyKind = kind;
    this.m_partyWhat = what;
    this.m_partyDay = day + 1;
    this.m_partyHeld = false;
  }

  public func SetPartyHeld() -> Void { this.m_partyHeld = true; }

  private func NickEntry(member: Int32) -> ref<CBCrewNick> {
    for n in this.m_nicks {
      if IsDefined(n) && n.member == member {
        return n;
      }
    }
    return null;
  }

  public func NickMode(member: Int32) -> Int32 {
    let n = this.NickEntry(member);
    return IsDefined(n) ? n.mode : CBCrewNickEarned();
  }

  // The one V gave them, "" for none.
  public func OwnNick(member: Int32) -> String {
    let n = this.NickEntry(member);
    if !IsDefined(n) || n.mode != CBCrewNickOwn() {
      return "";
    }
    let a = CBCrewNameAlphabet();
    let out = "";
    for c in n.letters {
      if c > 0 && c <= StrLen(a) {
        out += StrMid(a, c - 1, 1);
      }
    }
    return out;
  }

  // What V typed for their nickname: nothing takes it away, the street's own (`earned`) gives that back, anything else
  // is V's own, letters from the name set only. Nothing kept from what was typed changes nothing.
  public func SetNick(member: Int32, text: String, earned: String) -> Bool {
    if member <= 0 {
      return false;
    }
    let trimmed = CBCrewNameTrim(text);
    let entry = new CBCrewNick();
    entry.member = member;
    if StrLen(trimmed) == 0 {
      entry.mode = CBCrewNickNone();
    } else {
      if StrLen(earned) > 0 && Equals(trimmed, earned) {
        entry.mode = CBCrewNickEarned();
      } else {
        entry.mode = CBCrewNickOwn();
        let a = CBCrewNameAlphabet();
        let i = 0;
        while i < StrLen(trimmed) && ArraySize(entry.letters) < CBConfig.CrewNickMaxLength() {
          let at = StrFindFirst(a, StrMid(trimmed, i, 1));
          if at >= 0 {
            ArrayPush(entry.letters, at + 1);
          }
          i += 1;
        }
        if ArraySize(entry.letters) == 0 {
          return false;
        }
      }
    }
    let keep: array<ref<CBCrewNick>>;
    for n in this.m_nicks {
      if IsDefined(n) && n.member != member {
        ArrayPush(keep, n);
      }
    }
    if entry.mode != CBCrewNickEarned() {
      ArrayPush(keep, entry);
    }
    this.m_nicks = keep;
    return true;
  }
}

// The "Crew nicknames" setting.
public func CBCrewNicknamesOn() -> Bool {
  let rt = CyberbaneRuntime.Get();
  return !IsDefined(rt) || !rt.HasSettings() || rt.GetSettings().crewNicknames;
}

// The nickname somebody of the crew goes by, "" for none. `earned` is the street's for them, "" before they earn it.
public func CBCrewNickFor(member: Int32, earned: String) -> String {
  if !CBCrewNicknamesOn() {
    return "";
  }
  let book = CBCrewBondBook.Get(GetGameInstance());
  if !IsDefined(book) {
    return earned;
  }
  let mode = book.NickMode(member);
  if mode == CBCrewNickNone() {
    return "";
  }
  return mode == CBCrewNickOwn() ? book.OwnNick(member) : earned;
}

// The street's nickname for them: from rank 3, or a Rival's own once they had earned it against V.
public func CBCrewEarnedNick(sys: ref<CyberbaneSystem>, m: ref<CBCrewMember>) -> String {
  if !IsDefined(m) {
    return "";
  }
  if m.rival > 0 && IsDefined(sys) {
    let r = sys.FindRivalById(m.rival);
    if IsDefined(r) {
      return CBRivalEarnedNickname(r) ? CBEpithetText(CBRivalEpithet(sys.GetContent(), r)) : "";
    }
  }
  return CBCrewRankOf(GetGameInstance(), m) >= 3 ? CBCrewNickname(m.seat, m.seed) : "";
}

// The nickname this member goes by now, "" for none. Every name of theirs is built from this.
public func CBCrewNickOf(sys: ref<CyberbaneSystem>, m: ref<CBCrewMember>) -> String {
  return IsDefined(m) ? CBCrewNickFor(m.id, CBCrewEarnedNick(sys, m)) : "";
}

// The street's nickname for them whether earned yet or not: what Rename offers to give back.
public func CBCrewStreetNick(sys: ref<CyberbaneSystem>, m: ref<CBCrewMember>) -> String {
  if !IsDefined(m) {
    return "";
  }
  if m.rival > 0 && IsDefined(sys) {
    let r = sys.FindRivalById(m.rival);
    if IsDefined(r) {
      return CBEpithetText(CBRivalEpithet(sys.GetContent(), r));
    }
  }
  return CBCrewNickname(m.seat, m.seed);
}

// What the nickname box holds when Rename opens it: so saving it untouched changes nothing.
public func CBCrewNickToEdit(sys: ref<CyberbaneSystem>, m: ref<CBCrewMember>) -> String {
  let book = CBCrewBondBook.Get(GetGameInstance());
  if !IsDefined(m) || !IsDefined(book) {
    return "";
  }
  let mode = book.NickMode(m.id);
  if mode == CBCrewNickNone() {
    return "";
  }
  return mode == CBCrewNickOwn() ? book.OwnNick(m.id) : CBCrewStreetNick(sys, m);
}

// A name with a nickname in it: First "Nick" Last.
// Where the nickname goes is the translator's call (Cyberbane-CrewBonds-NameWithNick): a Korean player asked for it in
// front of the name. The HUD's short forms find the quotes wherever they are (UI/Hud.reds, CBHudBoxName).
public func CBNameWithNick(given: String, nick: String, family: String) -> String {
  let first = StrLen(given) > 0 ? given : family;
  let last = StrLen(given) > 0 ? family : "";
  let name = StrLen(last) > 0 ? first + " " + last : first;
  if StrLen(nick) == 0 {
    return name;
  }
  if StrLen(name) == 0 {
    return "\"" + nick + "\"";
  }
  let key = StrLen(last) > 0 ? n"Cyberbane-CrewBonds-NameWithNick" : n"Cyberbane-CrewBonds-NameWithNickShort";
  // Named before the game's text has loaded: the English order, never the key as somebody's name.
  if StrLen(GetLocalizedTextByKey(key)) == 0 {
    return StrLen(last) > 0 ? first + " \"" + nick + "\" " + last : first + " \"" + nick + "\"";
  }
  return CBTf(key, [first, nick, last]);
}

// ---- Talking about old jobs ------------------------------------------------------------------------------------------

// Brought up when V sits down to talk (Reactions/CrewHeart.reds), not as a line of its own: the list with one of V's crew
// is long enough already.
public func CBHeartDidRecall() -> Int32 = 8

// Something they lived through with V, that they can bring up: anything in their story past the day they joined.
public func CBCrewHasPast(game: GameInstance, id: Int32) -> Bool {
  let lb = CBCrewLifeBook.Get(game);
  if !IsDefined(lb) {
    return false;
  }
  let i = 0;
  while i < lb.HistCount() {
    if lb.HistId(i) == id && lb.HistKind(i) != CBLifeJoined() && NotEquals(CBCrewRecallKey(lb.HistKind(i), lb.HistValue(i)), n"") {
      return true;
    }
    i += 1;
  }
  return false;
}

// Their line for one kind of moment in their story, n"" for a kind they don't bring up.
func CBCrewRecallKey(kind: Int32, value: Int32) -> CName {
  if kind == CBLifeScar() { return value > 0 ? n"Cyberbane-CrewBonds-RecallScarBy" : n"Cyberbane-CrewBonds-RecallScar"; }
  if kind == CBLifePromoted() { return n"Cyberbane-CrewBonds-RecallPromoted"; }
  if kind == CBLifeWar() { return value > 0 ? n"Cyberbane-CrewBonds-RecallWarWon" : n"Cyberbane-CrewBonds-RecallWarLost"; }
  if kind == CBLifeKills() { return n"Cyberbane-CrewBonds-RecallKills"; }
  if kind == CBLifeMourned() { return n"Cyberbane-CrewBonds-RecallMourned"; }
  if kind == CBLifeTrained() { return n"Cyberbane-CrewBonds-RecallTrained"; }
  if kind == CBLifeChrome() { return n"Cyberbane-CrewBonds-RecallChrome"; }
  return n"";
}

// One moment of their story, a different one each day, in their own words.
public func CBCrewRecall(sys: ref<CyberbaneSystem>, game: GameInstance, m: ref<CBCrewMember>) -> String {
  let lb = CBCrewLifeBook.Get(game);
  let picks: array<Int32>;
  if IsDefined(lb) && IsDefined(m) {
    let i = 0;
    while i < lb.HistCount() {
      if lb.HistId(i) == m.id && lb.HistKind(i) != CBLifeJoined() && NotEquals(CBCrewRecallKey(lb.HistKind(i), lb.HistValue(i)), n"") {
        ArrayPush(picks, i);
      }
      i += 1;
    }
  }
  if ArraySize(picks) == 0 {
    return CBT(n"Cyberbane-CrewBonds-RecallNothing");
  }
  let k = picks[Abs(m.seed + CBGameDay(game)) % ArraySize(picks)];
  let kind = lb.HistKind(k);
  let value = lb.HistValue(k);
  let place = lb.HistPlace(k);
  let label = CBDistrictLabel(place);
  let where = StrLen(label) > 0 ? CBTf(n"Cyberbane-CrewLife-InPlace", [label]) : CBT(n"Cyberbane-CrewBonds-OutThere");
  let key = CBCrewRecallKey(kind, value);
  if kind == CBLifeScar() && value > 0 && IsDefined(sys) {
    let r = sys.FindRivalById(value);
    return IsDefined(r) ? CBTf(key, [CBRivalDisplayName(sys.GetContent(), r)]) : CBTf(n"Cyberbane-CrewBonds-RecallScar", [where]);
  }
  if kind == CBLifePromoted() { return CBTf(key, [CBCrewRankWord(value)]); }
  if kind == CBLifeWar() { return CBTf(key, [CBFactionLabel(place)]); }
  if kind == CBLifeKills() { return CBTf(key, [s"\(value)"]); }
  if kind == CBLifeScar() || kind == CBLifeMourned() {
    return CBTf(key, [where]);
  }
  return CBT(key);
}

// ---- A bonus out of V's pocket ---------------------------------------------------------------------------------------

// What their share of the weekly cut is: what a bonus is sized by.
public func CBCrewMemberCut(game: GameInstance, m: ref<CBCrewMember>) -> Int32 {
  if !IsDefined(m) {
    return 0;
  }
  let base = m.kind == CBCrewPaid() ? CBConfig.MyCrewCutPaid() : CBConfig.MyCrewCutBase();
  return Max(1, RoundF(Cast<Float>(base + CBConfig.MyCrewCutPerRank() * (CBCrewRankOf(game, m) - 1)) * CBCrewCutMult()));
}

// The three bonuses on offer: their cut once, twice, four times.
public func CBCrewBonusAmount(game: GameInstance, m: ref<CBCrewMember>, size: Int32) -> Int32 {
  let times = size <= 0 ? 1 : (size == 1 ? 2 : 4);
  return CBCrewMemberCut(game, m) * times;
}

// Why no bonus can be given now, "" when one can.
public func CBCrewBonusBlocked(game: GameInstance, m: ref<CBCrewMember>, size: Int32) -> String {
  let book = CBCrewBondBook.Get(game);
  if !IsDefined(book) || !IsDefined(m) {
    return CBT(n"Cyberbane-CrewBonds-NotNow");
  }
  let last = book.BonusDay(m.id);
  let day = CBGameDay(game);
  if last >= 0 && day - last < CBConfig.CrewBonusEveryDays() {
    return CBTf(n"Cyberbane-CrewBonds-BonusInDays", [s"\(CBConfig.CrewBonusEveryDays() - (day - last))"]);
  }
  if CBPlayerMoney(game) < CBCrewBonusAmount(game, m, size) {
    return CBT(n"Cyberbane-Hud-NotEnoughEddies");
  }
  return "";
}

// A bonus: warmer and more loyal, by how big; one soon after the last counts for half, and half again.
public func CBCrewGiveBonus(sys: ref<CyberbaneSystem>, game: GameInstance, m: ref<CBCrewMember>, size: Int32) -> Bool {
  let book = CBCrewBondBook.Get(game);
  let hb = CBCrewHeartBook.Get(game);
  let player = GetPlayer(game);
  let amount = CBCrewBonusAmount(game, m, size);
  if !IsDefined(book) || !IsDefined(hb) || StrLen(CBCrewBonusBlocked(game, m, size)) > 0
     || !CBTalkTakeMoney(game, player, amount) {
    return false;
  }
  let day = CBGameDay(game);
  let last = book.BonusDay(m.id);
  let streak = last >= 0 && day - last <= CBConfig.CrewBonusStreakDays() ? book.BonusStreak(m.id) + 1 : 0;
  book.NoteBonus(m.id, day, streak);
  let scale = 1.0 / PowF(2.0, Cast<Float>(Min(streak, 3)));
  let loyalty = Max(1, RoundF(Cast<Float>(size <= 0 ? 2 : (size == 1 ? 4 : 7)) * scale));
  let warmth = Max(1, RoundF(Cast<Float>(size <= 0 ? CBConfig.CrewBonusWarmth() : (size == 1 ? 2 : 3) * CBConfig.CrewBonusWarmth()) * scale));
  CBCrewLoyalty(m, loyalty, CBCrewWhyNone());
  hb.AddWarmth(m.id, warmth);
  hb.AddGrudge(m.id, -CBConfig.HeartKindEasesGrudge());
  if CBMessagesOn() {
    let key = streak > 0 ? "Cyberbane-CrewBonds-BonusAgain" : "Cyberbane-CrewBonds-Bonus" + IntToString(Clamp(size, 0, 2));
    CBCrewText(sys, game, m, CBT(StringToName(key + CBHeartTemperTag(CBCrewTemper(m)))));
  }
  CBLog.Info(n"Crew", s"V gave one of the crew a bonus of \(amount): loyalty +\(loyalty), warmth +\(warmth) (streak \(streak)).");
  return true;
}

// ---- The crew fund shared out ----------------------------------------------------------------------------------------

// That share of the fund, in eddies. Divided first: a big fund times the percent ran past what an Int32 holds.
public func CBCrewShareOf(kitty: Int32, size: Int32) -> Int32 {
  let pct = CBCrewSharePercent(size);
  return kitty / 100 * pct + (kitty % 100) * pct / 100;
}

public func CBCrewSharePercent(size: Int32) -> Int32 {
  return size <= 0 ? 5 : (size == 1 ? 10 : 20);
}

// Why the fund can't be shared out now, "" when it can.
public func CBCrewShareBlocked(game: GameInstance) -> String {
  let book = CBCrewBondBook.Get(game);
  let jb = CBCrewJobBook.Get(game);
  let crew = CBCrewBook.Get(game);
  if !IsDefined(book) || !IsDefined(jb) || !IsDefined(crew) || crew.Count() == 0 {
    return CBT(n"Cyberbane-CrewBonds-NotNow");
  }
  if !CBKittyReachable(game) {
    return CBT(n"Cyberbane-CrewJobs-AtHomeOnly");
  }
  if jb.Kitty() <= 0 {
    return CBT(n"Cyberbane-CrewJobs-KittyEmpty");
  }
  let last = book.ShareDay();
  let day = CBGameDay(game);
  if last >= 0 && day - last < CBConfig.CrewShareEveryDays() {
    return CBTf(n"Cyberbane-CrewBonds-ShareInDays", [s"\(CBConfig.CrewShareEveryDays() - (day - last))"]);
  }
  return "";
}

// Won something lately: a district or a war, its party not long ago. A share then counts for more.
public func CBCrewRecentWin(game: GameInstance) -> Bool {
  let book = CBCrewBondBook.Get(game);
  return IsDefined(book) && book.PartyKind() != CBPartyNone() && book.PartyDay() >= 0
      && CBGameDay(game) - book.PartyDay() <= CBConfig.CrewPartyDays();
}

// A share of the crew fund to everybody on the roster: loyalty by how big, more after a win.
public func CBCrewShareProfits(sys: ref<CyberbaneSystem>, game: GameInstance, size: Int32) -> Int32 {
  let book = CBCrewBondBook.Get(game);
  let jb = CBCrewJobBook.Get(game);
  let crew = CBCrewBook.Get(game);
  if StrLen(CBCrewShareBlocked(game)) > 0 {
    return 0;
  }
  let total = Max(1, CBCrewShareOf(jb.Kitty(), size));
  jb.AddKitty(-total);
  book.NoteShare(CBGameDay(game));
  let won = CBCrewRecentWin(game);
  let loyalty = (size <= 0 ? 1 : (size == 1 ? 2 : 4)) + (won ? 2 : 0);
  let hb = CBCrewHeartBook.Get(game);
  let i = 0;
  while i < crew.Count() {
    let m = crew.At(i);
    i += 1;
    if IsDefined(m) {
      CBCrewLoyalty(m, loyalty, CBCrewWhyNone());
      if IsDefined(hb) {
        hb.AddWarmth(m.id, won ? 4 : 2);
      }
    }
  }
  if CBMessagesOn() {
    let each = Max(1, total / Max(1, crew.Count()));
    CBCrewText(sys, game, CBCrewSecond(game), won ? CBTf(n"Cyberbane-CrewBonds-SharedAfterWin", [s"\(each)"])
                                                   : CBTf(n"Cyberbane-CrewBonds-Shared", [s"\(each)"]));
  }
  CBLog.Info(n"Crew", s"V shared \(total) of the crew fund out: loyalty +\(loyalty) each\(won ? ", after a win" : "").");
  return total;
}

// ---- A party at the stronghold ---------------------------------------------------------------------------------------

// The crew won something: a party is owed, held the next time V is at the stronghold with any of them there.
public func CBCrewOweParty(game: GameInstance, kind: Int32, what: CName) -> Void {
  let book = CBCrewBondBook.Get(game);
  if IsDefined(book) && CBMyCrewOn() {
    book.OweParty(kind, what, CBGameDay(game));
  }
}

// With the stronghold's own look (Reactions/CrewHQ.reds, CBHQTick), V there.
public func CBCrewPartyTick(sys: ref<CyberbaneSystem>, game: GameInstance) -> Void {
  let book = CBCrewBondBook.Get(game);
  let hq = CBCrewHQBook.Get(game);
  let crew = CBCrewBook.Get(game);
  if !IsDefined(book) || !IsDefined(hq) || !IsDefined(crew) || book.PartyHeld() || book.PartyKind() == CBPartyNone() {
    return;
  }
  if CBGameDay(game) - book.PartyDay() > CBConfig.CrewPartyDays() {
    book.SetPartyHeld();   // too long ago: the moment passed
    return;
  }
  if ArraySize(hq.members) == 0 || !CBWorldStable(game) {
    return;
  }
  book.SetPartyHeld();
  let hb = CBCrewHeartBook.Get(game);
  for id in hq.members {
    let m = crew.Find(id);
    if IsDefined(m) {
      CBCrewLoyalty(m, 1, CBCrewWhyNone());
      if IsDefined(hb) {
        hb.AddWarmth(m.id, CBConfig.CrewPartyWarmth());
      }
    }
  }
  let what = book.PartyKind() == CBPartyDistrict() ? CBDistrictLabel(book.PartyWhat()) : CBFactionLabel(book.PartyWhat());
  if CBMessagesOn() {
    CBSystemNote(game, CBTf(book.PartyKind() == CBPartyDistrict() ? n"Cyberbane-CrewBonds-PartyDistrict" : n"Cyberbane-CrewBonds-PartyWar", [what]), 8.0);
  }
  CBLog.Info(n"Crew", s"The crew threw a party at the stronghold (\(NameToString(book.PartyWhat()))).");
}
