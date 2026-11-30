// Cyberbane - Protection money
//
// A gang V can buy off (Economy/Peace.reds) will also take money by the week instead: less than the price of peace each
// time, and nothing settled. While V pays, the gang sends nobody after V, its Rivals stay home and its people on the
// street let V pass. The money goes into the gang's war chest, and the street thinks a little less of V each time. Miss
// a payment and they may want a job done instead (a debt of theirs to collect); refuse that, or come up short with no
// work going, and the deal is off and they remember why.
//
// The gates are the shared ones, so every way a gang moves on V honours the deal: CBGangMaySend (crews, apex squads,
// hit squads, set-ups), the grudge clock (CBGangMovesIn, CBRivalMovesIn), the street's toll (CyberbaneSystem.TollActive,
// read by the Director), and the bounty board.

public class CBProtectionBook extends ScriptableSystem {
  private persistent let m_gang: array<CName>;
  private persistent let m_price: array<Int32>;
  private persistent let m_paidUntil: array<Float>;   // game seconds
  private persistent let m_paid: array<Int32>;        // collections made
  private persistent let m_working: array<Bool>;      // short on a collection, doing their job instead (Spawn/LivingStreet.reds)
  // Asked on the Hub: started or stopped on the next settled tick. Session only.
  public let askStart: CName;
  public let askStop: CName;

  public static func Get(game: GameInstance) -> ref<CBProtectionBook> {
    let c = GameInstance.GetScriptableSystemsContainer(game);
    return IsDefined(c) ? c.Get(n"CBProtectionBook") as CBProtectionBook : null;
  }

  private func OnRestored(saveVersion: Int32, gameVersion: Int32) -> Void {
    this.askStart = n"";
    this.askStop = n"";
  }

  public func Count() -> Int32 {
    return Min(Min(ArraySize(this.m_gang), ArraySize(this.m_price)),
               Min(Min(ArraySize(this.m_paidUntil), ArraySize(this.m_paid)), ArraySize(this.m_working)));
  }

  public func IndexOf(gang: CName) -> Int32 {
    let i = 0;
    while i < this.Count() {
      if Equals(this.m_gang[i], gang) {
        return i;
      }
      i += 1;
    }
    return -1;
  }

  public func Has(gang: CName) -> Bool { return this.IndexOf(gang) >= 0; }
  public func GangAt(i: Int32) -> CName { return i >= 0 && i < this.Count() ? this.m_gang[i] : n""; }
  public func PriceOf(gang: CName) -> Int32 { let i = this.IndexOf(gang); return i >= 0 ? this.m_price[i] : 0; }
  public func PaidUntil(gang: CName) -> Float { let i = this.IndexOf(gang); return i >= 0 ? this.m_paidUntil[i] : 0.0; }
  public func Payments(gang: CName) -> Int32 { let i = this.IndexOf(gang); return i >= 0 ? this.m_paid[i] : 0; }
  public func Working(gang: CName) -> Bool { let i = this.IndexOf(gang); return i >= 0 && this.m_working[i]; }

  // Covered right now: paid up, or doing the job they asked for in place of a payment.
  public func Covered(gang: CName, now: Float) -> Bool {
    let i = this.IndexOf(gang);
    return i >= 0 && (now < this.m_paidUntil[i] || this.m_working[i]);
  }

  public func Begin(gang: CName, price: Int32, until: Float) -> Void {
    this.End(gang);
    ArrayPush(this.m_gang, gang);
    ArrayPush(this.m_price, price);
    ArrayPush(this.m_paidUntil, until);
    ArrayPush(this.m_paid, 1);
    ArrayPush(this.m_working, false);
  }

  public func Collected(gang: CName, until: Float) -> Void {
    let i = this.IndexOf(gang);
    if i >= 0 {
      this.m_paidUntil[i] = until;
      this.m_paid[i] = this.m_paid[i] + 1;
      this.m_working[i] = false;
    }
  }

  public func SetWorking(gang: CName, on: Bool) -> Void {
    let i = this.IndexOf(gang);
    if i >= 0 {
      this.m_working[i] = on;
    }
  }

  public func End(gang: CName) -> Void {
    let i = this.IndexOf(gang);
    if i >= 0 {
      ArrayErase(this.m_gang, i);
      ArrayErase(this.m_price, i);
      ArrayErase(this.m_paidUntil, i);
      ArrayErase(this.m_paid, i);
      ArrayErase(this.m_working, i);
    }
  }

  public func Clear() -> Void {
    ArrayClear(this.m_gang);
    ArrayClear(this.m_price);
    ArrayClear(this.m_paidUntil);
    ArrayClear(this.m_paid);
    ArrayClear(this.m_working);
    this.askStart = n"";
    this.askStop = n"";
  }
}

// Is this gang paid to stay away from V right now? A war V's crew is fighting with them overrides it: that was V's call.
public func CBPaidToStayAway(game: GameInstance, gang: CName) -> Bool {
  if !IsNameValid(gang) {
    return false;
  }
  let book = CBProtectionBook.Get(game);
  return IsDefined(book) && book.Covered(gang, CBGameSeconds(game)) && !CBCrewWarOn(game, gang);
}

// What they take each time, or -1 when they would take nothing: a gang that cannot be bought off, or is not after V, or
// one V's crew is at war with.
public func CBProtectionPrice(sys: ref<CyberbaneSystem>, game: GameInstance, gang: CName) -> Int32 {
  if CBCrewWarOn(game, gang) {
    return -1;
  }
  let quote = CBPeaceQuote(sys, game, gang);
  if quote < 0 {
    return -1;
  }
  let price = RoundF(Cast<Float>(quote) * CBConfig.PaidOffShare() / 50.0) * 50;
  return Max(price, CBConfig.PaidOffMin());
}

public func CBProtectionDays() -> Float = CBConfig.PaidOffDays()

// A payment taken: out of V's pocket, into their chest, and a little off V's name.
func CBProtectionTake(sys: ref<CyberbaneSystem>, game: GameInstance, gang: CName, price: Int32) -> Bool {
  let player = GetPlayer(game);
  let ts = GameInstance.GetTransactionSystem(game);
  let money = ItemID.FromTDBID(t"Items.money");
  if !IsDefined(player) || !IsDefined(ts) || ts.GetItemQuantity(player, money) < price {
    return false;
  }
  ts.RemoveItem(player, money, price);
  let war = CBWarBook.Get(game);
  if IsDefined(war) {
    war.AddChest(gang, Cast<Float>(price));
  }
  sys.AddRenownPoints(-CBConfig.PaidOffRenownCost());
  return true;
}

// The Hub's ask, carried out on the settled tick.
public func CBProtectionStart(sys: ref<CyberbaneSystem>, game: GameInstance, gang: CName) -> Bool {
  let book = CBProtectionBook.Get(game);
  let price = CBProtectionPrice(sys, game, gang);
  if !IsDefined(book) || price < 0 || book.Has(gang) {
    return false;
  }
  if !CBProtectionTake(sys, game, gang, price) {
    CBMenuNote(game, CBT(n"Cyberbane-Hud-NotEnoughEddies"), 4.0);
    return false;
  }
  let now = CBGameSeconds(game);
  book.Begin(gang, price, now + CBProtectionDays() * CBConfig.SecondsPerDay());
  CBFileLog(sys, n"PaidOff", now, CBEventDistrict(sys, game), gang, Cast<Float>(price));
  // Whatever they already had on its way is called off, as a pay-off does (CBCallOffGang).
  CBCallOffGang(sys, game, gang);
  if CBToastsOn() {
    let days = s"\(RoundF(CBProtectionDays()))";
    CBPhoneFromGangFinal(game, gang, CBLineOf([CBTf(n"Cyberbane-Protection-Deal1", [s"\(price)", days]),
                                               CBTf(n"Cyberbane-Protection-Deal2", [s"\(price)", days])]));
  }
  CBLog.Info(n"Economy", s"V pays \(NameToString(gang)) \(price)eb every \(CBProtectionDays()) days to stay away.");
  return true;
}

// V stops paying. Nothing else is owed; their grudge simply runs again.
public func CBProtectionStop(sys: ref<CyberbaneSystem>, game: GameInstance, gang: CName) -> Void {
  let book = CBProtectionBook.Get(game);
  if !IsDefined(book) || !book.Has(gang) {
    return;
  }
  book.End(gang);
  CBProtectionStopWork(game, gang);
  if CBToastsOn() {
    CBPhoneFromGangFinal(game, gang, CBLineOf([CBT(n"Cyberbane-Protection-Stopped1"), CBT(n"Cyberbane-Protection-Stopped2")]));
  }
  CBLog.Info(n"Economy", s"V stopped paying \(NameToString(gang)) to stay away.");
}

// Short on a collection with no job given, or a job not done: the deal is off, and they are quicker and angrier for it.
public func CBProtectionBreak(sys: ref<CyberbaneSystem>, game: GameInstance, gang: CName, why: String, opt killed: Bool) -> Void {
  let book = CBProtectionBook.Get(game);
  if !IsDefined(book) || !book.Has(gang) {
    return;
  }
  book.End(gang);
  CBFileLog(sys, n"PaidOffBroken", CBGameSeconds(game), CBEventDistrict(sys, game), gang, 0.0);
  let fs = sys.FindFaction(gang);
  if IsDefined(fs) {
    fs.lastIncidentAt = CBGameSeconds(game);   // a fresh wound: the grudge clock runs fast again (Spawn/Grudge.reds)
    if !CBReputationFrozen() {
      fs.standing = ClampF(fs.standing - CBConfig.PaidOffBreakStanding(), -100.0, 100.0);
    }
  }
  if CBToastsOn() {
    if killed {
      CBPhoneFromGangFinal(game, gang, CBLineOf([CBT(n"Cyberbane-Protection-Killed1"), CBT(n"Cyberbane-Protection-Killed2")]));
    } else {
      CBPhoneFromGangFinal(game, gang, CBLineOf([CBT(n"Cyberbane-Protection-Broken1"), CBT(n"Cyberbane-Protection-Broken2")]));
    }
  }
  CBLog.Info(n"Economy", s"The protection deal with \(NameToString(gang)) is off: \(why).");
}

// The job they gave in place of a payment is done (or taken off V's hands): square until the next collection.
public func CBProtectionWorked(sys: ref<CyberbaneSystem>, game: GameInstance, gang: CName) -> Void {
  let book = CBProtectionBook.Get(game);
  if !IsDefined(book) || !book.Has(gang) {
    return;
  }
  book.Collected(gang, CBGameSeconds(game) + CBProtectionDays() * CBConfig.SecondsPerDay());
  if CBToastsOn() {
    CBPhoneFromGangFinal(game, gang, CBLineOf([CBT(n"Cyberbane-Protection-Worked1"), CBT(n"Cyberbane-Protection-Worked2")]));
  }
  CBLog.Info(n"Economy", s"V did a job for \(NameToString(gang)) in place of a protection payment.");
}

// The job given for a payment, dropped with the deal (V stopped paying).
func CBProtectionStopWork(game: GameInstance, gang: CName) -> Void {
  let life = CBStreetLifeFor(game);
  if IsDefined(life) {
    life.DropProtectionWork(game, gang);
  }
}

// On the settled tick: the Hub's asks, then each deal's collection when it falls due.
public func CBProtectionTick(sys: ref<CyberbaneSystem>, game: GameInstance) -> Void {
  let book = CBProtectionBook.Get(game);
  if !IsDefined(sys) || !IsDefined(book) {
    return;
  }
  if IsNameValid(book.askStart) {
    let gang = book.askStart;
    book.askStart = n"";
    CBProtectionStart(sys, game, gang);
  }
  if IsNameValid(book.askStop) {
    let gang = book.askStop;
    book.askStop = n"";
    CBProtectionStop(sys, game, gang);
  }
  if book.Count() == 0 || sys.GetTickCount() % 10 != 3 {
    return;
  }
  let life = CBStreetLifeFor(game);
  // Not before the street has had its jobs handed back after a load (Spawn/StreetCarry.reds): a job in hand would read
  // as no job at all.
  if !IsDefined(life) || !life.Carried() {
    return;
  }
  let now = CBGameSeconds(game);
  let score = sys.GetScore();
  let i = book.Count() - 1;
  while i >= 0 {
    let gang = book.GangAt(i);
    i -= 1;
    // Square with V some other way (peace bought, a stance set by hand, come round): nothing left to pay for.
    let posture = IsDefined(score) ? score.GetPosture(gang) : ECBPosture.Neutral;
    // Or at war with V's crew now: V chose the war over the deal, and pays nothing more for it.
    if CBCrewWarOn(game, gang) || (!Equals(posture, ECBPosture.Hostile) && !Equals(posture, ECBPosture.Vendetta)) {
      book.End(gang);
      CBProtectionStopWork(game, gang);
      CBLog.Info(n"Economy", s"\(NameToString(gang)) are at war with V's crew or not after V any more; the protection deal lapses.");
    } else {
      if book.Working(gang) {
        // The job went with the world somehow (a Start over, another mod): it counts as not done.
        if !life.HasProtectionWork(gang) {
          CBProtectionBreak(sys, game, gang, "the job they gave is gone");
        }
      } else {
        if now >= book.PaidUntil(gang) {
          CBProtectionCollect(sys, game, life, book, gang, now);
        }
      }
    }
  }
}

func CBProtectionCollect(sys: ref<CyberbaneSystem>, game: GameInstance, life: ref<CBStreetLife>, book: ref<CBProtectionBook>,
                         gang: CName, now: Float) -> Void {
  let price = book.PriceOf(gang);
  if CBProtectionTake(sys, game, gang, price) {
    book.Collected(gang, now + CBProtectionDays() * CBConfig.SecondsPerDay());
    CBFileLog(sys, n"PaidOff", now, CBEventDistrict(sys, game), gang, Cast<Float>(price));
    if CBToastsOn() {
      let days = s"\(RoundF(CBProtectionDays()))";
      CBPhoneFromGang(game, gang, CBLineOf([CBTf(n"Cyberbane-Protection-Collected1", [s"\(price)"]),
                                            CBTf(n"Cyberbane-Protection-Collected2", [s"\(price)", days]),
                                            CBTf(n"Cyberbane-Protection-Collected3", [s"\(price)"])]));
    }
    CBLog.Info(n"Economy", s"\(NameToString(gang)) collected \(price)eb of protection (payment \(book.Payments(gang))).");
    return;
  }
  // Short: they may want something done instead.
  let player = GetPlayer(game);
  if IsDefined(player) && RandF() < CBConfig.PaidOffWorkChance() {
    let place = life.StartProtectionWork(sys, game, player, gang);
    if StrLen(place) > 0 {
      book.SetWorking(gang, true);
      if CBToastsOn() {
        CBPhoneFromGang(game, gang, CBLineOf([CBTf(n"Cyberbane-Protection-Work1", [place]), CBTf(n"Cyberbane-Protection-Work2", [place])]));
      }
      CBLog.Info(n"Economy", s"V was short on \(NameToString(gang))'s protection; they gave V a debt to collect in \(place) instead.");
      return;
    }
  }
  CBProtectionBreak(sys, game, gang, "V could not pay");
}
