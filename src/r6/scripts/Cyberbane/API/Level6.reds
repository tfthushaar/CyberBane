// Cyberbane - extension API level 6
//
// For add-ons: Rivals of their own and strongholds at their places, the crew (who is in it, their cars, jobs, offers from
// outside), intel from the people V leans on, a district held by somebody fixed, headlines, goods, the corporations'
// middleman, pins with their own line, the one health bar, and the street-level test for a place. The statics are on
// CyberbaneAPI; guard each call with `@if(ModuleExists("Cyberbane.Api6"))`. Saved where the thing it is about is saved
// (a base, a crew member's car); the rest lasts the session and is asked for again on OnSettled.

// Somebody V leaned on, stood over or scanned (RegisterIntel). Asked before Cyberbane gives its own intel: true when the
// add-on gave V something of its own, and Cyberbane then gives nothing more this time.
public abstract class CBIntelListener extends IScriptable {
  // how: CBApiIntelSqueezed (V's grip), CBApiIntelDowned (crouched over them, alive), CBApiIntelScanned.
  public func OnIntel(game: GameInstance, faction: CName, how: Int32, person: EntityID) -> Bool { return false; }
}

public func CBApiIntelSqueezed() -> Int32 = 0
public func CBApiIntelDowned() -> Int32 = 1
public func CBApiIntelScanned() -> Int32 = 2

// An add-on base's name and a member's own car: saved, beside the base and the member they belong to.
public class CBApiLevel6Book extends ScriptableSystem {
  private persistent let m_baseHash: array<Int32>;
  private persistent let m_baseName: array<CName>;
  private persistent let m_carMember: array<Int32>;
  private persistent let m_carRecord: array<TweakDBID>;
  // Session only: fixed district holders, intel listeners.
  private let m_holdDistrict: array<CName>;
  private let m_holdBy: array<CName>;
  private let m_holdLabel: array<CName>;
  private let m_intelFaction: array<CName>;
  private let m_intelListener: array<ref<CBIntelListener>>;
  // The last kills of V's, for an add-on asking how one body went (KillReport).
  private let m_killBody: array<EntityID>;
  private let m_killWitnessed: array<Bool>;
  private let m_killStealth: array<Bool>;
  private let m_killLethal: array<Bool>;
  private let m_killMethod: array<Int32>;

  public static func Get(game: GameInstance) -> ref<CBApiLevel6Book> {
    let c = GameInstance.GetScriptableSystemsContainer(game);
    return IsDefined(c) ? c.Get(n"CBApiLevel6Book") as CBApiLevel6Book : null;
  }

  // ---- Bases
  public func NameBase(hash: Int32, key: CName) -> Void {
    let i = ArrayFindFirst(this.m_baseHash, hash);
    if i >= 0 && i < ArraySize(this.m_baseName) {
      this.m_baseName[i] = key;
      return;
    }
    ArrayPush(this.m_baseHash, hash);
    ArrayPush(this.m_baseName, key);
  }

  public func IsAddOnBase(hash: Int32) -> Bool {
    return ArrayContains(this.m_baseHash, hash);
  }

  public func BaseName(hash: Int32) -> CName {
    let i = ArrayFindFirst(this.m_baseHash, hash);
    return i >= 0 && i < ArraySize(this.m_baseName) ? this.m_baseName[i] : n"";
  }

  // ---- A member's own car
  public func SetCar(member: Int32, record: TweakDBID) -> Void {
    let i = ArrayFindFirst(this.m_carMember, member);
    if i >= 0 && i < ArraySize(this.m_carRecord) {
      if TDBID.IsValid(record) {
        this.m_carRecord[i] = record;
      } else {
        ArrayErase(this.m_carMember, i);
        ArrayErase(this.m_carRecord, i);
      }
      return;
    }
    if TDBID.IsValid(record) {
      ArrayPush(this.m_carMember, member);
      ArrayPush(this.m_carRecord, record);
    }
  }

  // Start over: crew ids begin again at 1, and the old crew's cars went to whoever got their numbers.
  public func ForgetCars() -> Void {
    ArrayClear(this.m_carMember);
    ArrayClear(this.m_carRecord);
  }

  public func CarOf(member: Int32) -> TweakDBID {
    let i = ArrayFindFirst(this.m_carMember, member);
    return i >= 0 && i < ArraySize(this.m_carRecord) ? this.m_carRecord[i] : TDBID.None();
  }

  // ---- Fixed holders
  public func SetHolder(district: CName, by: CName, label: CName) -> Void {
    let i = ArrayFindFirst(this.m_holdDistrict, district);
    if i >= 0 && i < Min(ArraySize(this.m_holdBy), ArraySize(this.m_holdLabel)) {
      this.m_holdBy[i] = by;
      this.m_holdLabel[i] = label;
      return;
    }
    ArrayPush(this.m_holdDistrict, district);
    ArrayPush(this.m_holdBy, by);
    ArrayPush(this.m_holdLabel, label);
  }

  public func ClearHolder(district: CName) -> Bool {
    let i = ArrayFindFirst(this.m_holdDistrict, district);
    if i < 0 {
      return false;
    }
    ArrayErase(this.m_holdDistrict, i);
    if i < ArraySize(this.m_holdBy) {
      ArrayErase(this.m_holdBy, i);
    }
    if i < ArraySize(this.m_holdLabel) {
      ArrayErase(this.m_holdLabel, i);
    }
    return true;
  }

  public func HolderOf(district: CName) -> CName {
    let i = ArrayFindFirst(this.m_holdDistrict, district);
    return i >= 0 && i < ArraySize(this.m_holdBy) ? this.m_holdBy[i] : n"";
  }

  public func HolderLabel(district: CName) -> CName {
    let i = ArrayFindFirst(this.m_holdDistrict, district);
    return i >= 0 && i < ArraySize(this.m_holdLabel) ? this.m_holdLabel[i] : n"";
  }

  // ---- Intel
  public func AddIntel(faction: CName, listener: ref<CBIntelListener>) -> Bool {
    let i = 0;
    while i < Min(ArraySize(this.m_intelFaction), ArraySize(this.m_intelListener)) {
      if Equals(this.m_intelFaction[i], faction) && this.m_intelListener[i] == listener {
        return true;
      }
      i += 1;
    }
    ArrayPush(this.m_intelFaction, faction);
    ArrayPush(this.m_intelListener, listener);
    return true;
  }

  public func AskIntel(game: GameInstance, faction: CName, how: Int32, person: EntityID) -> Bool {
    let i = 0;
    while i < Min(ArraySize(this.m_intelFaction), ArraySize(this.m_intelListener)) {
      let l = this.m_intelListener[i];
      if IsDefined(l) && (Equals(this.m_intelFaction[i], faction) || Equals(this.m_intelFaction[i], n"")) {
        if l.OnIntel(game, faction, how, person) {
          return true;
        }
      }
      i += 1;
    }
    return false;
  }

  // ---- Kills
  public func NoteKill(body: EntityID, witnessed: Bool, stealth: Bool, lethal: Bool, method: Int32) -> Void {
    ArrayPush(this.m_killBody, body);
    ArrayPush(this.m_killWitnessed, witnessed);
    ArrayPush(this.m_killStealth, stealth);
    ArrayPush(this.m_killLethal, lethal);
    ArrayPush(this.m_killMethod, method);
    while ArraySize(this.m_killBody) > CBConfig.ApiKillsKept() {
      ArrayErase(this.m_killBody, 0);
      ArrayErase(this.m_killWitnessed, 0);
      ArrayErase(this.m_killStealth, 0);
      ArrayErase(this.m_killLethal, 0);
      ArrayErase(this.m_killMethod, 0);
    }
  }

  public func FindKill(body: EntityID, out witnessed: Bool, out stealth: Bool, out lethal: Bool, out method: Int32) -> Bool {
    let i = ArraySize(this.m_killBody) - 1;
    while i >= 0 {
      if Equals(this.m_killBody[i], body) && i < ArraySize(this.m_killMethod) {
        witnessed = this.m_killWitnessed[i];
        stealth = this.m_killStealth[i];
        lethal = this.m_killLethal[i];
        method = this.m_killMethod[i];
        return true;
      }
      i -= 1;
    }
    return false;
  }

  private func OnRestored(saveVersion: Int32, gameVersion: Int32) -> Void {
    ArrayClear(this.m_killBody);
    ArrayClear(this.m_killWitnessed);
    ArrayClear(this.m_killStealth);
    ArrayClear(this.m_killLethal);
    ArrayClear(this.m_killMethod);
    ArrayClear(this.m_holdDistrict);
    ArrayClear(this.m_holdBy);
    ArrayClear(this.m_holdLabel);
    ArrayClear(this.m_intelFaction);
    ArrayClear(this.m_intelListener);
  }
}

// ---- Hooks the rest of Cyberbane asks (one each, so every path goes through the same answer) ------------------------

// The fixed holder of a district an add-on set, or n"".
public func CBApiFixedHolder(game: GameInstance, district: CName) -> CName {
  let book = CBApiLevel6Book.Get(game);
  return IsDefined(book) && IsNameValid(district) ? book.HolderOf(district) : n"";
}

// One of an add-on's bases (HoldPlace): its hold is the add-on's to end, and it is not one of Cyberbane's own.
public func CBApiIsAddOnBase(game: GameInstance, hash: Int32) -> Bool {
  let book = CBApiLevel6Book.Get(game);
  return IsDefined(book) && book.IsAddOnBase(hash);
}

// What the Streets page calls a district's holder: the name an add-on set for a fixed holder (SetDistrictHolder's
// labelKey), else the gang's own name (CBHolderName) or its label in a sentence (CBHolderLabel).
public func CBHolderName(game: GameInstance, district: CName, holder: CName) -> String {
  let fixed = CBApiFixedLabel(game, district, holder);
  return StrLen(fixed) > 0 ? fixed : CBPhoneGangSender(holder);
}

public func CBHolderLabel(game: GameInstance, district: CName, holder: CName) -> String {
  let fixed = CBApiFixedLabel(game, district, holder);
  return StrLen(fixed) > 0 ? fixed : CBFactionLabel(holder);
}

func CBApiFixedLabel(game: GameInstance, district: CName, holder: CName) -> String {
  let book = CBApiLevel6Book.Get(game);
  if !IsDefined(book) || !IsNameValid(district) || !Equals(book.HolderOf(district), holder) {
    return "";
  }
  let key = book.HolderLabel(district);
  return IsNameValid(key) ? CBT(key) : "";
}

// The name an add-on gave one of its bases, "" for Cyberbane's own.
public func CBApiBaseName(game: GameInstance, hash: Int32) -> String {
  let book = CBApiLevel6Book.Get(game);
  let key = IsDefined(book) ? book.BaseName(hash) : n"";
  return IsNameValid(key) ? CBT(key) : "";
}

// A crew member's own car, set by an add-on (TDBID.None() for none).
public func CBApiCrewCarOf(game: GameInstance, member: Int32) -> TweakDBID {
  let book = CBApiLevel6Book.Get(game);
  return IsDefined(book) ? book.CarOf(member) : TDBID.None();
}

// Asked before Cyberbane's own intel: true when an add-on gave V something instead.
public func CBApiIntelTaken(game: GameInstance, faction: CName, how: Int32, person: ref<ScriptedPuppet>) -> Bool {
  let book = CBApiLevel6Book.Get(game);
  if !IsDefined(book) || !IsNameValid(faction) {
    return false;
  }
  return book.AskIntel(game, faction, how, IsDefined(person) ? person.GetEntityID() : CBNoEntity());
}

// ---- Rivals -------------------------------------------------------------------------------------------------------

public func CBApiMakeRival(game: GameInstance, faction: CName, record: TweakDBID, rank: Int32) -> Int32 {
  let sys = CyberbaneSystem.Get(game);
  if !IsDefined(sys) || !TDBID.IsValid(record) {
    return 0;
  }
  let r = CBCreateRival(sys, game, faction, record, n"", ECBRivalSource.Survivor, CBEventDistrict(sys, game), CBGameSeconds(game));
  if !IsDefined(r) {
    return 0;
  }
  let content = sys.GetContent();
  while r.rank < Clamp(rank, 1, 4) {
    CBPromoteRival(r, content, CBGameSeconds(game));
  }
  return r.id;
}

public func CBApiPromoteRival(game: GameInstance, id: Int32) -> Bool {
  let sys = CyberbaneSystem.Get(game);
  let r = IsDefined(sys) ? sys.FindRivalById(id) : null;
  if !IsDefined(r) || !CBRivalStillAround(r) || r.rank >= 4 {
    return false;
  }
  CBPromoteRival(r, sys.GetContent(), CBGameSeconds(game));
  return true;
}

// Out of the life for good, alive: their book closes, as a Rival run out of town does.
public func CBApiRetireRival(game: GameInstance, id: Int32) -> Bool {
  let sys = CyberbaneSystem.Get(game);
  let r = IsDefined(sys) ? sys.FindRivalById(id) : null;
  if !IsDefined(r) || !CBRivalStillAround(r) || id == sys.GetActiveRivalId() {
    return false;
  }
  r.state = EnumInt(ECBRivalState.Retired);
  CBApiRivalEvent(r, n"Retired");
  return true;
}

public func CBApiRivalBody(game: GameInstance, id: Int32) -> EntityID {
  let sys = CyberbaneSystem.Get(game);
  let r = IsDefined(sys) ? sys.FindRivalById(id) : null;
  return IsDefined(r) ? r.spawnedEntityId : CBNoEntity();
}

// ---- Strongholds --------------------------------------------------------------------------------------------------

// An add-on's place as a base, held by one of the Rivals (Cyberbane's or the add-on's own): its garrison, pin and stash
// work as any stronghold's. The base is kept in the save; the hold lasts `days`.
public func CBApiHoldPlace(game: GameInstance, rivalId: Int32, at: Vector4, nameKey: CName, days: Float) -> Bool {
  let sys = CyberbaneSystem.Get(game);
  let book = CBBaseBook.Get(game);
  let names = CBApiLevel6Book.Get(game);
  let r = IsDefined(sys) ? sys.FindRivalById(rivalId) : null;
  if !IsDefined(book) || !IsDefined(names) || !IsDefined(r) || !CBRivalStillAround(r) || !CBStrongholdsOn()
     || (at.X == 0.0 && at.Y == 0.0) || book.HoldIndexOfRival(rivalId) >= 0 {
    return false;
  }
  let hash = CBApiBaseHash(rivalId);
  book.PutBase(hash, at, CBDistrictAtPoint(sys, game, at));
  names.NameBase(hash, nameKey);
  let now = CBGameSeconds(game);
  book.AddHold(hash, rivalId, r.faction, now + ClampF(days, 0.25, 30.0) * CBConfig.SecondsPerDay());
  CBStrongholdPin(sys, game, hash, at, r);
  CBLog.Info(n"Api", s"An add-on set Rival \(rivalId) up in a stronghold of its own.");
  return true;
}

public func CBApiReleaseHold(game: GameInstance, rivalId: Int32) -> Bool {
  let book = CBBaseBook.Get(game);
  let h = IsDefined(book) ? book.HoldIndexOfRival(rivalId) : -1;
  if h < 0 {
    return false;
  }
  CBStrongholdUnpin(game, rivalId);
  book.EndHold(h);
  return true;
}

// An add-on base's key in the base book: below every value a journal hash for a gig can take in this range.
public func CBApiBaseHash(rivalId: Int32) -> Int32 {
  return -2000000000 + rivalId;
}

// ---- The crew -----------------------------------------------------------------------------------------------------

func CBApiMember(game: GameInstance, id: Int32) -> ref<CBCrewMember> {
  let book = CBCrewBook.Get(game);
  return IsDefined(book) ? book.Find(id) : null;
}

public func CBApiCrewIds(game: GameInstance) -> array<Int32> {
  let out: array<Int32>;
  let book = CBCrewBook.Get(game);
  if !IsDefined(book) {
    return out;
  }
  let i = 0;
  while i < book.Count() {
    let m = book.At(i);
    if IsDefined(m) {
      ArrayPush(out, m.id);
    }
    i += 1;
  }
  return out;
}

// Ready to be asked for something: on the roster, not out with V, hurt, away, posted or held.
public func CBApiCrewFree(game: GameInstance, id: Int32) -> Bool {
  let book = CBCrewBook.Get(game);
  let m = CBApiMember(game, id);
  let now = CBGameSeconds(game);
  return CBCrewCanTakeJob(game, book, m, now);
}

public func CBApiAdjustCrewLoyalty(game: GameInstance, id: Int32, delta: Int32) -> Bool {
  let m = CBApiMember(game, id);
  if !IsDefined(m) || delta == 0 {
    return false;
  }
  CBCrewLoyalty(m, delta, CBCrewWhyAddOn());
  return true;
}

public func CBApiSetCrewCar(game: GameInstance, id: Int32, record: TweakDBID) -> Bool {
  let book = CBApiLevel6Book.Get(game);
  if !IsDefined(book) || !IsDefined(CBApiMember(game, id)) {
    return false;
  }
  if TDBID.IsValid(record) {
    let seatNames = CBVehicleSeatNames(record);   // a local, never a temporary (crash rules)
    if ArraySize(seatNames) == 0 {
      return false;   // not a car anybody can sit in
    }
  }
  book.SetCar(id, record);
  return true;
}

// Somebody's offer for one of V's people: 1 they take it and leave the crew, 0 they turn it down, -1 nobody to ask.
// The most loyal never go; below that, the lower their loyalty and the better the price against what they are worth, the
// likelier.
public func CBApiHeadhunt(game: GameInstance, id: Int32, faction: CName, price: Int32) -> Int32 {
  let sys = CyberbaneSystem.Get(game);
  let book = CBCrewBook.Get(game);
  let m = CBApiMember(game, id);
  if !IsDefined(sys) || !IsDefined(book) || !IsDefined(m) || book.IsOut(id) || price <= 0 {
    return -1;
  }
  let worth = Cast<Float>(CBConfig.MyCrewMercBase() + CBConfig.MyCrewMercPerTier() * CBCrewRankOf(game, m));
  let stay = Cast<Float>(m.loyalty) / Cast<Float>(CBConfig.ApiHeadhuntNeverLoyalty());
  let chance = (1.0 - ClampF(stay, 0.0, 1.0)) * ClampF(Cast<Float>(price) / MaxF(worth * CBConfig.ApiHeadhuntWorthMult(), 1.0), 0.0, 1.0);
  let label = CBFactionLabel(faction);
  if m.loyalty >= CBConfig.ApiHeadhuntNeverLoyalty() || RandF() >= chance {
    CBCrewLoyalty(m, CBConfig.ApiHeadhuntRefusedLoyalty(), CBCrewWhyAddOn());
    if CBMessagesOn() {
      CBCrewText(sys, game, m, CBTf(n"Cyberbane-Api6-HeadhuntRefused", [label]));
    }
    return 0;
  }
  let now = CBGameSeconds(game);
  if CBMessagesOn() {
    CBCrewText(sys, game, m, CBTf(n"Cyberbane-Api6-HeadhuntTaken", [label]));
  }
  book.Remove(m, CBCrewEndWalked(), 0, sys.GetCurrentDistrict(), now);
  CBLog.Info(n"Api", s"One of V's crew took an offer from \(NameToString(faction)) and left.");
  return 1;
}

// A job of the add-on's for one of the crew (0: the best free one), done off screen like the crew's own: the pay goes
// into the crew fund when it comes off, a miss hurts them. The member's id, or 0 when nobody could go.
public func CBApiSendCrewOnJob(game: GameInstance, id: Int32, client: CName, hours: Float, pay: Int32, odds: Float) -> Int32 {
  let sys = CyberbaneSystem.Get(game);
  let book = CBCrewBook.Get(game);
  let jb = CBCrewJobBook.Get(game);
  if !IsDefined(sys) || !IsDefined(book) || !IsDefined(jb) || !CBCrewJobsOn() || pay < 0 {
    return 0;
  }
  let m: ref<CBCrewMember>;
  if id > 0 {
    m = CBApiFree(game, id) ? book.Find(id) : null;
  } else {
    let best = -1;
    let i = 0;
    while i < book.Count() {
      let c = book.At(i);
      if IsDefined(c) && CBApiFree(game, c.id) && CBCrewRankOf(game, c) > best {
        m = c;
        best = CBCrewRankOf(game, c);
      }
      i += 1;
    }
  }
  if !IsDefined(m) {
    return 0;
  }
  let now = CBGameSeconds(game);
  jb.Add(m.id, CBCrewJobAddOn(), pay, client, now + ClampF(hours, 0.5, 48.0) * CBConfig.SecondsPerHour(), ClampF(odds, 0.05, 0.95));
  if CBMessagesOn() {
    CBCrewText(sys, game, m, CBTf(n"Cyberbane-Api6-JobGoing", [CBFactionLabel(client)]));
  }
  CBLog.Info(n"Api", s"One of the crew went on an add-on's job for \(NameToString(client)).");
  return m.id;
}

func CBApiFree(game: GameInstance, id: Int32) -> Bool {
  return CBApiCrewFree(game, id);
}

// The crew fund: money in, or out when there is that much.
public func CBApiCrewFundAdd(game: GameInstance, amount: Int32) -> Bool {
  let jb = CBCrewJobBook.Get(game);
  if !IsDefined(jb) || amount == 0 || (amount < 0 && jb.Kitty() < -amount) {
    return false;
  }
  jb.AddKitty(amount);
  return true;
}

// ---- Intel, word and goods ----------------------------------------------------------------------------------------

public func CBApiRegisterIntel(game: GameInstance, faction: CName, listener: ref<CBIntelListener>) -> Bool {
  let book = CBApiLevel6Book.Get(game);
  return IsDefined(book) && IsDefined(listener) && book.AddIntel(faction, listener);
}

// News the street spreads: heard as word gets round (How much you hear), and kept in the History. {0} in the key's text
// is the faction's label.
public func CBApiFileHeadline(game: GameInstance, key: CName, faction: CName) -> Bool {
  if !IsNameValid(key) {
    return false;
  }
  let text = IsNameValid(faction) ? CBTf(key, [CBFactionLabel(faction)]) : CBT(key);
  if StrLen(text) == 0 {
    return false;
  }
  if CBMessagesOn() {
    CBHearsayFromStreet(game, text, n"");
  }
  CBApiFileHistory(game, faction, key);
  return true;
}

// Said out loud by somebody in the world, as Cyberbane's own people say things (Overheard).
public func CBApiSayAloud(game: GameInstance, speaker: EntityID, text: String) -> Bool {
  let sys = CyberbaneSystem.Get(game);
  let p = GameInstance.FindEntityByID(game, speaker) as ScriptedPuppet;
  if !CBNpcSafe(sys, p) || StrLen(text) == 0 || !CBMessagesOn() {
    return false;
  }
  CBOverheard(game, p.GetDisplayName(), text);
  return true;
}

// Goods V carries, sold through Cyberbane's own talk with a gang's people (their enemies pay more, the owner half).
public func CBApiGiveGoods(game: GameInstance, owner: CName, worth: Int32) -> Bool {
  let goods = CBGoodsBook.Get(game);
  if !CBGoodsOn() || !IsDefined(goods) || !IsNameValid(owner) || worth <= 0 {
    return false;
  }
  goods.Add(owner, worth, CBGoodsQuiet(), CBGameSeconds(game));
  return true;
}

public func CBApiGoodsWorth(game: GameInstance, owner: CName) -> Int32 {
  let goods = CBGoodsBook.Get(game);
  if !IsDefined(goods) {
    return 0;
  }
  let now = CBGameSeconds(game);
  let total = 0;
  let i = 0;
  while i < goods.Count() {
    if !IsNameValid(owner) || Equals(goods.GangAt(i), owner) {
      total += goods.WorthAt(i, now);
    }
    i += 1;
  }
  return total;
}

// ---- The map, the bar and places ----------------------------------------------------------------------------------

public func CBApiPinPlaceWith(game: GameInstance, captionKey: CName, lineKey: CName, pos: Vector4, until: Float) -> Int32 {
  let reg = CBApiRequests.Get(game);
  let ms = GameInstance.GetMappinSystem(game);
  if !IsDefined(reg) || !IsDefined(ms) || !CBMapMarkersOn() {
    return 0;
  }
  let line = IsNameValid(lineKey) ? CBT(lineKey) : " ";
  let pin = ms.RegisterMappin(CBPlacePinData(CBEventPinCaption(CBT(captionKey), line)), pos);
  return reg.AddPin(pin, until);
}

// One of the add-on's people on the health bar while V fights them, as a Rival or an apex fighter is.
public func CBApiTrackOnBar(game: GameInstance, body: EntityID, labelKey: CName) -> Bool {
  let sys = CyberbaneSystem.Get(game);
  let des = GameInstance.GetDynamicEntitySystem();
  let p = GameInstance.FindEntityByID(game, body) as ScriptedPuppet;
  if !IsDefined(sys) || !IsDefined(des) || !CBNpcSafe(sys, p) || !CBStillStanding(p) {
    return false;
  }
  if !des.IsTagged(body, n"CB_ApiBoss") {
    des.AssignTag(body, n"CB_ApiBoss");
    // And marked over the head and on the map as the one V is after, not as one more of their crew.
    CBUntrackOnMap(game, p);
    CBTrackOnMap(game, p);
  }
  if !CBThreatBarOn() {
    return true;
  }
  let name = IsNameValid(labelKey) ? CBT(labelKey) : p.GetDisplayName();
  sys.GetThreatBar().Track(p, name, name);
  return true;
}

public func CBApiPlaceOnStreet(game: GameInstance, at: Vector4, out ground: Vector4) -> Bool {
  let sys = CyberbaneSystem.Get(game);
  if !IsDefined(sys) {
    return false;
  }
  return CBWarPlaceOnStreet(sys, game, CBDistrictAtPoint(sys, game, at), at, ground);
}

// ---- Kills, money -------------------------------------------------------------------------------------------------

// From the kill report every one of V's kills and knockdowns makes (Signals/CombatSignals.reds, CBBuildKillInfo).
public func CBApiNoteKill(game: GameInstance, info: ref<CBKillInfo>, method: Int32) -> Void {
  let book = CBApiLevel6Book.Get(game);
  if IsDefined(book) && IsDefined(info) {
    book.NoteKill(info.victimEntityId, info.witnessed, info.stealth, info.lethal, method);
  }
}

public func CBApiKillReport(game: GameInstance, body: EntityID, out witnessed: Bool, out stealth: Bool, out lethal: Bool,
                            out method: Int32) -> Bool {
  let book = CBApiLevel6Book.Get(game);
  return IsDefined(book) && book.FindKill(body, witnessed, stealth, lethal, method);
}

// Eddies to V, with the game's own notice; an add-on's pay goes through CBReward, as Cyberbane's does.
public func CBApiPayV(game: GameInstance, amount: Int32) -> Int32 {
  if amount <= 0 {
    return 0;
  }
  let paid = CBReward(amount);
  CBStreetGiveMoney(game, paid);
  return paid;
}

// Eddies from V, all of it or none: false when V does not have that much.
public func CBApiChargeV(game: GameInstance, amount: Int32) -> Bool {
  let player = GetPlayer(game);
  let ts = GameInstance.GetTransactionSystem(game);
  let money = ItemID.FromTDBID(t"Items.money");
  if amount <= 0 || !IsDefined(player) || !IsDefined(ts) || ts.GetItemQuantity(player, money) < amount {
    return false;
  }
  ts.RemoveItem(player, money, amount);
  return true;
}
