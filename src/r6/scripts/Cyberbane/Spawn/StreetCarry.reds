// Cyberbane - What the street had going, kept in the save
//
// The street's jobs lived only as long as the session: a sit-down V had been texted the time and place of, a debt V had
// agreed to collect, a corporation's contract, safe passage V had paid for. A save and a load wiped them, the pin went
// from the map and the text in the phone pointed at nothing. This keeps what each one is (never its people, which the
// game does not save either: they are put at the place again when V comes to it) and hands it back on the first steady
// tick after a load. Its own book: fields on the system that holds the street would wipe what that system saves.

public class CBCarryBook extends ScriptableSystem {
  // The street event announced and not over: what, who, where and when.
  private persistent let m_evOn: Bool;
  private persistent let m_evKind: CName;
  private persistent let m_evA: CName;
  private persistent let m_evB: CName;
  private persistent let m_evX: Float;
  private persistent let m_evY: Float;
  private persistent let m_evZ: Float;
  private persistent let m_evFrom: Float;
  private persistent let m_evUntil: Float;
  private persistent let m_evDistrict: CName;
  private persistent let m_evReason: Int32;
  private persistent let m_evInvitedBy: CName;
  private persistent let m_evByV: Bool;
  private persistent let m_evInformant: Bool;
  private persistent let m_evInformantRival: Int32;
  private persistent let m_evLate: Int32;
  // A favour of the kinds that wait at a place: a debt to collect (2) or a corporation's contract (3).
  private persistent let m_favOn: Bool;
  private persistent let m_favKind: Int32;
  private persistent let m_favFaction: CName;
  private persistent let m_favX: Float;
  private persistent let m_favY: Float;
  private persistent let m_favZ: Float;
  private persistent let m_favDistrict: CName;
  private persistent let m_favMark: CName;
  private persistent let m_favPay: Int32;
  private persistent let m_favChain: Int32;
  private persistent let m_favTicksLeft: Int32;   // the favour's clock runs on ticks, which start again each session
  private persistent let m_favProtection: Bool;   // work a gang gave V in place of a protection payment (Economy/Protection.reds)
  // Safe passage bought from a gang's street people, until a game time.
  private persistent let m_tollGang: array<CName>;
  private persistent let m_tollUntil: array<Float>;

  public static func Get(game: GameInstance) -> ref<CBCarryBook> {
    let c = GameInstance.GetScriptableSystemsContainer(game);
    return IsDefined(c) ? c.Get(n"CBCarryBook") as CBCarryBook : null;
  }

  // ---- The street event ----

  public func KeepEvent(ev: ref<CBStreetEvent>) -> Void {
    if !IsDefined(ev) || !CBEventCarried(ev) {
      this.m_evOn = false;
      return;
    }
    this.m_evOn = true;
    this.m_evKind = ev.kind;
    this.m_evA = ev.a;
    this.m_evB = ev.b;
    this.m_evX = ev.at.X;
    this.m_evY = ev.at.Y;
    this.m_evZ = ev.at.Z;
    this.m_evFrom = ev.from;
    this.m_evUntil = ev.until;
    this.m_evDistrict = ev.district;
    this.m_evReason = ev.reason;
    this.m_evInvitedBy = ev.invitedBy;
    this.m_evByV = ev.byV;
    this.m_evInformant = ev.informant;
    this.m_evInformantRival = ev.informantRival;
    this.m_evLate = ev.lateCount;
  }

  // The event as it was announced, nobody placed yet; null when none was kept.
  public func TakeEvent() -> ref<CBStreetEvent> {
    if !this.m_evOn || !IsNameValid(this.m_evKind) {
      return null;
    }
    let ev = new CBStreetEvent();
    ev.kind = this.m_evKind;
    ev.a = this.m_evA;
    ev.b = this.m_evB;
    ev.at = new Vector4(this.m_evX, this.m_evY, this.m_evZ, 1.0);
    ev.from = this.m_evFrom;
    ev.until = this.m_evUntil;
    ev.district = this.m_evDistrict;
    ev.reason = this.m_evReason;
    ev.invitedBy = this.m_evInvitedBy;
    ev.byV = this.m_evByV;
    ev.informant = this.m_evInformant;
    ev.informantRival = this.m_evInformantRival;
    ev.lateCount = this.m_evLate;
    return ev;
  }

  // ---- The favour ----

  public func KeepFavour(kind: Int32, faction: CName, at: Vector4, district: CName, mark: CName, pay: Int32, chain: Int32,
                         ticksLeft: Int32, protection: Bool) -> Void {
    if (kind != 2 && kind != 3) || !IsNameValid(faction) {
      this.m_favOn = false;
      return;
    }
    this.m_favOn = true;
    this.m_favKind = kind;
    this.m_favFaction = faction;
    this.m_favX = at.X;
    this.m_favY = at.Y;
    this.m_favZ = at.Z;
    this.m_favDistrict = district;
    this.m_favMark = mark;
    this.m_favPay = pay;
    this.m_favChain = chain;
    this.m_favTicksLeft = Max(ticksLeft, 0);
    this.m_favProtection = protection;
  }

  public func HasFavour() -> Bool { return this.m_favOn && IsNameValid(this.m_favFaction); }
  public func FavKind() -> Int32 { return this.m_favKind; }
  public func FavFaction() -> CName { return this.m_favFaction; }
  public func FavAt() -> Vector4 { return new Vector4(this.m_favX, this.m_favY, this.m_favZ, 1.0); }
  public func FavDistrict() -> CName { return this.m_favDistrict; }
  public func FavMark() -> CName { return this.m_favMark; }
  public func FavPay() -> Int32 { return this.m_favPay; }
  public func FavChain() -> Int32 { return this.m_favChain; }
  public func FavTicksLeft() -> Int32 { return this.m_favTicksLeft; }
  public func FavProtection() -> Bool { return this.m_favProtection; }

  public func ClearFavour() -> Void {
    this.m_favOn = false;
    this.m_favProtection = false;
  }

  // ---- Safe passage ----

  public func KeepTolls(gangs: array<CName>, untils: array<Float>, now: Float) -> Void {
    ArrayClear(this.m_tollGang);
    ArrayClear(this.m_tollUntil);
    let i = 0;
    while i < ArraySize(gangs) && i < ArraySize(untils) {
      if untils[i] > now {
        ArrayPush(this.m_tollGang, gangs[i]);
        ArrayPush(this.m_tollUntil, untils[i]);
      }
      i += 1;
    }
  }

  public func TollCount() -> Int32 { return Min(ArraySize(this.m_tollGang), ArraySize(this.m_tollUntil)); }
  public func TollGang(i: Int32) -> CName { return i >= 0 && i < this.TollCount() ? this.m_tollGang[i] : n""; }
  public func TollUntil(i: Int32) -> Float { return i >= 0 && i < this.TollCount() ? this.m_tollUntil[i] : 0.0; }

  // Start over: the street of the old playthrough.
  public func Clear() -> Void {
    this.m_evOn = false;
    this.m_favOn = false;
    this.m_favProtection = false;
    ArrayClear(this.m_tollGang);
    ArrayClear(this.m_tollUntil);
  }
}

// The street's own events V was told of, kept across a load. Not an ambush (unannounced, round V's job of the moment),
// not a war's fight (its war keeps its own book) and not an add-on's kind, which is the add-on's to keep.
public func CBEventCarried(ev: ref<CBStreetEvent>) -> Bool {
  if !IsDefined(ev) || ev.apiHandle != 0 {
    return false;
  }
  let k = ev.kind;
  return Equals(k, CBEvSitDown()) || Equals(k, CBEvFuneral()) || Equals(k, CBEvCelebration()) || Equals(k, CBEvInitiation())
      || Equals(k, CBEvRecruitment()) || Equals(k, CBEvArmsDeal()) || Equals(k, CBEvExecution()) || Equals(k, CBEvFrontLine())
      || Equals(k, CBEvRacket()) || Equals(k, CBEvFugitive());
}
