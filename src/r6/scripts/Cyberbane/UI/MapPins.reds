// Cyberbane - Cyberbane's map pins
//
// With TweakXL, Cyberbane's place pins get their own pin type and a CYBERBANE filter box on the map. Places where
// something big happened stay pinned for a day.

public func CBMapRemembersOn() -> Bool {
  let rt = CyberbaneRuntime.Get();
  return CBMapMarkersOn() && (!IsDefined(rt) || !rt.HasSettings() || rt.GetSettings().mapRemembers);
}

// Has TweakXL put Cyberbane's records in? Asked whenever a pin is made, so a game without TweakXL simply never
// uses them.
public func CBMapFilterReady() -> Bool {
  return IsDefined(TweakDBInterface.GetMappinUIFilterGroupRecord(t"WorldMap.CBFilterGroup"));
}

// The filter type our box is kept under (see map.yaml for why this one).
public func CBMapFilterType() -> gamedataWorldMapFilter = gamedataWorldMapFilter.Courier

// Every place pin Cyberbane puts down: our own definition and variant with TweakXL, the variant the game files under
// Your Property without. `mapOnly` for a place that is remembered rather than live (CBMapMemoryTick): on the map, never
// in the world or on the minimap, where a pin left at a fight already over read as the fight still being there.
public func CBPlacePinData(caption: String, opt mapOnly: Bool) -> MappinData {
  let data: MappinData;
  if CBMapFilterReady() {
    data.mappinType = mapOnly && IsDefined(TweakDBInterface.GetMappinDefinitionRecord(t"Mappins.CBMemoryDefinition"))
                    ? t"Mappins.CBMemoryDefinition" : t"Mappins.CBPinDefinition";
    data.variant = gamedataMappinVariant.CPO_PingLootVariant;
  } else {
    data.mappinType = t"Mappins.DefaultStaticMappin";
    data.variant = gamedataMappinVariant.ApartmentVariant;
  }
  data.active = true;
  // Without TweakXL a remembered place still shows in the world, but never through walls from across the district.
  data.visibleThroughWalls = !mapOnly;
  data.debugCaption = caption;
  return data;
}

// Our variant has no profile of its own for the pin in the world: it borrows the one the game gives an apartment,
// which is what our pins wore before. Decided by the variant handed over, never by reading the pin (crash rule 19):
// nothing in the game puts a pin down with this one, and with TweakXL every pin of ours wears it.
@wrapMethod(WorldMappinsContainerController)
public func CreateMappinUIProfile(mappin: wref<IMappin>, mappinVariant: gamedataMappinVariant,
                                  customData: ref<MappinControllerCustomData>) -> MappinUIProfile {
  if Equals(mappinVariant, gamedataMappinVariant.CPO_PingLootVariant) {
    return wrappedMethod(mappin, gamedataMappinVariant.ApartmentVariant, customData);
  }
  return wrappedMethod(mappin, mappinVariant, customData);
}

// On the minimap a fast travel point is drawn above ours. Work V is sent to is often at a fast travel point, so the pins
// that mean something to do are drawn above the rest (map.yaml has the height). What the map only remembers stays with the
// rest. On the world map every pin of ours goes on top (below), since that one may not read the pin.
public func CBPinOnTop(mappin: wref<IMappin>) -> Bool {
  if !CBIsRivalPin(mappin) {
    return false;
  }
  if !CBIsMemoryPin(mappin) {
    return true;
  }
  let book = CBMapBook.Get(GetGameInstance());
  let m = IsDefined(book) ? book.Find(CBMemoryPinId(mappin)) : null;
  return IsDefined(m) && CBMemoryStays(m.kind);
}

// Not on the map a fast travel terminal opens: there the point under one of ours is what V is picking.
// The world map makes its pins in parallel jobs while the game goes on adding and taking pins away, so nothing here
// reads the pin (crash rule 19): reading every pin's name here ended the game in 3.0.9. It goes by the variant it is
// handed, which with TweakXL (the only way this profile exists) every pin of ours wears and nothing of the game's does.
@wrapMethod(WorldMapMenuGameController)
public func CreateMappinUIProfile(mappin: wref<IMappin>, mappinVariant: gamedataMappinVariant,
                                  customData: ref<MappinControllerCustomData>) -> MappinUIProfile {
  let profile = wrappedMethod(mappin, mappinVariant, customData);
  if Equals(mappinVariant, gamedataMappinVariant.CPO_PingLootVariant) && !this.IsFastTravelEnabled()
     && IsDefined(TweakDBInterface.GetMappinUIRuntimeProfileRecord(t"MapMappinUIProfile.CBPlace")) {
    return MappinUIProfile.Create(r"base\\gameplay\\gui\\fullscreen\\world_map\\mappins\\default_mappin.inkwidget",
                                  t"MappinUISpawnProfile.Always", t"MapMappinUIProfile.CBPlace");
  }
  return profile;
}

// The box ticked once, the first time this playthrough's map is opened, so the pins are there without the player
// having to find the box first. Never on the fast travel map, which keeps its own filters.
@wrapMethod(WorldMapMenuGameController)
protected cb func OnInitialize() -> Bool {
  wrappedMethod();   // as a statement: never typed off what the game's event returns
  let book = CBMapBook.Get(GetGameInstance());
  if IsDefined(book) && !book.FilterSeeded() && CBMapFilterReady() && !this.IsFastTravelEnabled() {
    this.SetCustomFilter(CBMapFilterType());
    book.MarkFilterSeeded();
    CBLog.Info(n"UI", "The map's CYBERBANE box was ticked for this playthrough.");
  }
  return true;
}

// ---- The map remembering ([85]) -------------------------------------------------------------------------------------

// Kept until what they mark is done with, never faded by time or pushed out by newer ones: a gang's home, a stronghold,
// and the spoils of a war (a war chest to collect, a hidden stash the crew marked).
public func CBMemoryStays(kind: Int32) -> Bool {
  return kind == CBMemGangHome() || kind == CBMemStronghold() || CBMemoryIsSpoils(kind);
}

// A war's spoils are shown whatever Night City remembers is set to: they are what V won, not a memory.
public func CBMemoryIsSpoils(kind: Int32) -> Bool {
  return kind == CBMemWarChest() || kind == CBMemSecretStash();
}

public func CBMemRivalFell() -> Int32 = 0
public func CBMemEventCrashed() -> Int32 = 1
public func CBMemTakeover() -> Int32 = 2
public func CBMemCrewFell() -> Int32 = 3

public class CBMapMemory {
  public persistent let id: Int32;
  public persistent let kind: Int32;
  public persistent let x: Float;
  public persistent let y: Float;
  public persistent let z: Float;
  public persistent let at: Float;
  public persistent let subject: Int32;   // the Rival, or the crew member
  public persistent let a: CName;         // the event's first side, or the gang that took a district
  public persistent let b: CName;         // the event's second side, or the gang that lost it
  public persistent let what: CName;      // the event's kind
  public persistent let district: CName;
  public persistent let byV: Bool;
}

public class CBMapBook extends ScriptableSystem {
  private persistent let m_memories: array<ref<CBMapMemory>>;
  private persistent let m_nextId: Int32;
  private persistent let m_filterSeeded: Bool;
  private let m_checked: Bool;
  // Session only: the pin on each memory. Pins are not kept in a save; they are put back as the session starts.
  private let m_pinFor: array<Int32>;
  private let m_pinId: array<NewMappinID>;
  // Session only: the takeovers V's crew still holds, set by CBMapMemoryTick. Kept like a gang's home while held.
  private let m_heldIds: array<Int32>;

  public func SetHeld(ids: array<Int32>) -> Void {
    this.m_heldIds = ids;
  }

  // Kept until what it marks is done with: what always stays (CBMemoryStays), and a district V's crew still holds.
  public func Stays(m: ref<CBMapMemory>) -> Bool {
    return IsDefined(m) && (CBMemoryStays(m.kind) || ArrayContains(this.m_heldIds, m.id));
  }

  public static func Get(game: GameInstance) -> ref<CBMapBook> {
    let container = GameInstance.GetScriptableSystemsContainer(game);
    if !IsDefined(container) {
      return null;
    }
    return container.Get(n"CBMapBook") as CBMapBook;
  }

  private func OnRestored(saveVersion: Int32, gameVersion: Int32) -> Void {
    this.m_checked = false;
    ArrayClear(this.m_pinFor);
    ArrayClear(this.m_pinId);
  }

  private func Check() -> Void {
    if this.m_checked {
      return;
    }
    this.m_checked = true;
    let i = ArraySize(this.m_memories) - 1;
    while i >= 0 {
      let m = this.m_memories[i];
      if !IsDefined(m) || m.id <= 0 {
        ArrayErase(this.m_memories, i);
      } else {
        if m.id >= this.m_nextId {
          this.m_nextId = m.id + 1;
        }
      }
      i -= 1;
    }
  }

  public func FilterSeeded() -> Bool { return this.m_filterSeeded; }
  public func MarkFilterSeeded() -> Void { this.m_filterSeeded = true; }

  public func Count() -> Int32 {
    this.Check();
    return ArraySize(this.m_memories);
  }

  public func At(i: Int32) -> ref<CBMapMemory> {
    this.Check();
    return i >= 0 && i < ArraySize(this.m_memories) ? this.m_memories[i] : null;
  }

  public func Find(id: Int32) -> ref<CBMapMemory> {
    this.Check();
    for m in this.m_memories {
      if IsDefined(m) && m.id == id {
        return m;
      }
    }
    return null;
  }

  // A new memory, the oldest let go past the cap. A memory close to one already kept, of the same kind, replaces it.
  public func Add(kind: Int32, at: Vector4, now: Float, subject: Int32, a: CName, b: CName, what: CName,
                  district: CName, byV: Bool) -> Void {
    this.Check();
    let i = ArraySize(this.m_memories) - 1;
    while i >= 0 {
      let old = this.m_memories[i];
      // Two of a war's spoils a few metres apart are two things to find, never one taking the other's place.
      if IsDefined(old) && old.kind == kind && !CBMemoryIsSpoils(kind)
         && Vector4.Distance(at, new Vector4(old.x, old.y, old.z, 1.0)) < CBConfig.MapMemoryMerge() {
        this.Forget(old);
      }
      i -= 1;
    }
    // The oldest goes by its place in the list. Check above has already let go of any empty entry, and erasing by place
    // means this loop cannot spin whatever the list holds.
    if !CBMemoryStays(kind) {
      let fading = 0;
      for f in this.m_memories {
        if IsDefined(f) && !this.Stays(f) {
          fading += 1;
        }
      }
      while fading >= CBConfig.MapMemoryKept() {
        let oldest = 0;
        while oldest < ArraySize(this.m_memories) && IsDefined(this.m_memories[oldest]) && this.Stays(this.m_memories[oldest]) {
          oldest += 1;
        }
        if oldest >= ArraySize(this.m_memories) {
          break;
        }
        ArrayErase(this.m_memories, oldest);
        fading -= 1;
      }
    }
    if this.m_nextId <= 0 {
      this.m_nextId = 1;
    }
    let m = new CBMapMemory();
    m.id = this.m_nextId;
    this.m_nextId += 1;
    m.kind = kind;
    m.x = at.X;
    m.y = at.Y;
    m.z = at.Z;
    m.at = now;
    m.subject = subject;
    m.a = a;
    m.b = b;
    m.what = what;
    m.district = district;
    m.byV = byV;
    ArrayPush(this.m_memories, m);
  }

  // Out of the book; its pin, if any, is left for the tick to take down (Unpinned below).
  public func Forget(m: ref<CBMapMemory>) -> Void {
    if IsDefined(m) {
      ArrayRemove(this.m_memories, m);
    }
  }

  public func PinIndex(id: Int32) -> Int32 {
    let i = 0;
    while i < Min(ArraySize(this.m_pinFor), ArraySize(this.m_pinId)) {
      if this.m_pinFor[i] == id {
        return i;
      }
      i += 1;
    }
    return -1;
  }

  public func IsPinned(id: Int32) -> Bool {
    return this.PinIndex(id) >= 0;
  }

  public func SetPin(id: Int32, pin: NewMappinID) -> Void {
    ArrayPush(this.m_pinFor, id);
    ArrayPush(this.m_pinId, pin);
  }

  public func Unpin(ms: ref<MappinSystem>, id: Int32) -> Void {
    let k = this.PinIndex(id);
    if k < 0 {
      return;
    }
    if IsDefined(ms) {
      ms.UnregisterMappin(this.m_pinId[k]);
    }
    ArrayErase(this.m_pinFor, k);
    ArrayErase(this.m_pinId, k);
  }

  // Pins whose memory is no longer in the book, taken down.
  public func DropStrays(ms: ref<MappinSystem>) -> Void {
    let k = Min(ArraySize(this.m_pinFor), ArraySize(this.m_pinId)) - 1;
    while k >= 0 {
      if !IsDefined(this.Find(this.m_pinFor[k])) {
        if IsDefined(ms) {
          ms.UnregisterMappin(this.m_pinId[k]);
        }
        ArrayErase(this.m_pinFor, k);
        ArrayErase(this.m_pinId, k);
      }
      k -= 1;
    }
  }

  public func UnpinAll(ms: ref<MappinSystem>) -> Void {
    let k = Min(ArraySize(this.m_pinFor), ArraySize(this.m_pinId)) - 1;
    while k >= 0 {
      if IsDefined(ms) {
        ms.UnregisterMappin(this.m_pinId[k]);
      }
      k -= 1;
    }
    ArrayClear(this.m_pinFor);
    ArrayClear(this.m_pinId);
  }

  public func PinnedCount() -> Int32 {
    return Min(ArraySize(this.m_pinFor), ArraySize(this.m_pinId));
  }

  // Start over (Core/CyberbaneSystem.reds, HardReset). The tick takes the pins down. Start over
  // (Core/CyberbaneSystem.reds, HardReset, from the settled tick).
  public func Clear() -> Void {
    this.UnpinAll(GameInstance.GetMappinSystem(this.GetGameInstance()));
    ArrayClear(this.m_memories);
    this.m_nextId = 1;
  }
}

// Something big happened here: remembered for a day.
public func CBMapRemember(sys: ref<CyberbaneSystem>, game: GameInstance, kind: Int32, at: Vector4, subject: Int32, a: CName,
                          b: CName, what: CName, byV: Bool) -> Void {
  let book = CBMapBook.Get(game);
  if !IsDefined(sys) || !IsDefined(book) || !CBMapRemembersOn() || (at.X == 0.0 && at.Y == 0.0) {
    return;
  }
  book.Add(kind, at, CBGameSeconds(game), subject, a, b, what, CBEventDistrict(sys, game), byV);
  CBLog.Info(n"UI", s"The map remembers something here (kind \(kind)).");
}

// Where a district changing hands is pinned: the newest place the street remembers there, or V, standing in it.
public func CBMapTakeoverSpot(sys: ref<CyberbaneSystem>, game: GameInstance, district: CName, out at: Vector4) -> Bool {
  let street = CBStreetBook.Get(game);
  let best = -1.0;
  if IsDefined(street) {
    let i = 0;
    while i < street.PlaceCount() {
      if Equals(street.PlaceDistrict(i), district) && street.PlaceAt(i) > best {
        best = street.PlaceAt(i);
        at = street.PlacePos(i);
      }
      i += 1;
    }
  }
  if best >= 0.0 {
    return true;
  }
  let player = GetPlayer(game);
  if IsDefined(player) && Equals(sys.GetCurrentDistrict(), district) {
    at = player.GetWorldPosition();
    return true;
  }
  return false;
}

// Every few settled ticks: pins up for what is remembered, down for what is forgotten or a day old, all down with the
// setting off.
public func CBMapMemoryTick(sys: ref<CyberbaneSystem>, game: GameInstance) -> Void {
  let book = CBMapBook.Get(game);
  let ms = GameInstance.GetMappinSystem(game);
  if !IsDefined(book) || !IsDefined(ms) {
    return;
  }
  // What happened fades and goes; a gang's home stays, shown or hidden by its own switch and that gang's standing.
  let remember = CBMapRemembersOn();
  let now = CBGameSeconds(game);
  let life = CBConfig.MapMemoryHours() * CBConfig.SecondsPerHour();
  // A district V's crew took stays on the map for as long as the crew holds it, and goes the day it is lost: the pin
  // went after a day while the Hub still showed the district as the crew's.
  let held: array<Int32>;
  let i = book.Count() - 1;
  while i >= 0 {
    let m = book.At(i);
    i -= 1;
    if IsDefined(m) && m.kind == CBMemTakeover() && CBIsCrewTurf(m.a) {
      if CBIsCrewTurf(CBTurfHolder(sys, game, m.district)) {
        ArrayPush(held, m.id);
      } else {
        book.Unpin(ms, m.id);
        book.Forget(m);
      }
    } else {
      if IsDefined(m) && !CBMemoryStays(m.kind) && now - m.at > life {
        book.Unpin(ms, m.id);
        book.Forget(m);
      }
    }
  }
  book.SetHeld(held);
  book.DropStrays(ms);
  i = 0;
  while i < book.Count() {
    let m = book.At(i);
    i += 1;
    if IsDefined(m) {
      let show = CBMapMarkersOn() && (m.kind == CBMemGangHome() ? CBGangHomeShown(sys, game, m.a)
                 : (m.kind == CBMemStronghold() ? CBStrongholdShown(game, m.subject)
                 : (CBMemoryIsSpoils(m.kind) || remember)));
      if !show && book.IsPinned(m.id) {
        book.Unpin(ms, m.id);
      } else {
        if show && !book.IsPinned(m.id) && CBWorldStable(game) {
          CBTrace("map: a pin where something happened");
          book.SetPin(m.id, ms.RegisterMappin(CBPlacePinData(CBMemoryPinCaption(m.id), true), new Vector4(m.x, m.y, m.z, 1.0)));
        }
      }
    }
  }
}

// ---- What a remembered place says, worked out when it is hovered ----------------------------------------------------

public func CBMemoryPinCaption(id: Int32) -> String {
  return CBRivalPinTag() + CBMemoryPinMark() + IntToString(id);
}

public func CBMemoryPinMark() -> String = "@"

func CBMapAgo(game: GameInstance, at: Float) -> String {
  let ago = CBHudSince(CBGameSeconds(game), at);
  return StrLen(ago) > 0 ? CBTf(n"Cyberbane-MapPins-Ago", [ago]) : CBT(n"Cyberbane-MapPins-JustNow");
}

public func CBMapMemoryTitle(sys: ref<CyberbaneSystem>, id: Int32) -> String {
  let book = IsDefined(sys) ? CBMapBook.Get(sys.GetGameInstance()) : null;
  let m = IsDefined(book) ? book.Find(id) : null;
  if !IsDefined(m) {
    return CBT(n"Cyberbane-Titles-Cyberbane");
  }
  if m.kind == CBMemRivalFell() {
    let r = sys.FindRivalById(m.subject);
    return IsDefined(r) ? CBRivalDisplayName(sys.GetContent(), r) : CBT(n"Cyberbane-MapPins-ARival");
  }
  if m.kind == CBMemGangHome() {
    return CBGangHomePinTitle(m);
  }
  if m.kind == CBMemStronghold() {
    return CBStrongholdPinTitle(sys, m);
  }
  if m.kind == CBMemEventCrashed() {
    return CBEventCaptionOf(m.what, m.a, m.b);
  }
  if m.kind == CBMemTakeover() {
    return CBTf(n"Cyberbane-MapPins-Took", [s"\(CBCapFirst(CBFactionLabel(m.a)))", s"\(CBDistrictLabel(m.district))"]);
  }
  // A beaten gang's war chest, and a hidden stash the crew found out about (Reactions/CrewWar.reds).
  if m.kind == CBMemWarChest() {
    return CBTf(n"Cyberbane-CrewWar-ChestPinTitle", [CBCapFirst(CBPossessive(CBFactionName(m.a)))]);
  }
  if m.kind == CBMemSecretStash() {
    return CBT(n"Cyberbane-CrewWar-StashPinTitle");
  }
  let crew = CBCrewBook.Get(sys.GetGameInstance());
  let past = IsDefined(crew) ? crew.FindPast(m.subject) : null;
  return IsDefined(past) ? CBCrewPastName(sys, past) : CBT(n"Cyberbane-Hud-OneOfYourCrew");
}

public func CBMapMemoryDesc(sys: ref<CyberbaneSystem>, id: Int32) -> String {
  let game = sys.GetGameInstance();
  let book = CBMapBook.Get(game);
  let m = IsDefined(book) ? book.Find(id) : null;
  if !IsDefined(m) {
    return "";
  }
  if m.kind == CBMemGangHome() {
    return CBGangHomePinDesc(sys, m);
  }
  if m.kind == CBMemStronghold() {
    return CBStrongholdPinDesc(sys, m);
  }
  let ago = CBMapAgo(game, m.at);
  if m.kind == CBMemRivalFell() {
    return m.byV ? CBTf(n"Cyberbane-MapPins-FellHereByYourHand", [s"\(ago)"]) : CBTf(n"Cyberbane-MapPins-KilledHereAndNotByYou", [s"\(ago)"]);
  }
  if m.kind == CBMemEventCrashed() {
    return CBTf(n"Cyberbane-MapPins-YouBrokeItUpHereThey", [s"\(ago)"]);
  }
  if m.kind == CBMemWarChest() {
    return CBTf(n"Cyberbane-CrewWar-ChestPinDesc", [CBFactionLabel(m.a), ago]);
  }
  if m.kind == CBMemSecretStash() {
    return CBTf(n"Cyberbane-CrewWar-StashPinDesc", [ago]);
  }
  if m.kind == CBMemTakeover() {
    return StrLen(CBFactionLabel(m.b)) > 0 ? CBTf(n"Cyberbane-MapPins-TakenFrom", [s"\(CBFactionLabel(m.b))", s"\(ago)"]) : CBTf(n"Cyberbane-MapPins-ChangedHands", [s"\(ago)"]);
  }
  let crew = CBCrewBook.Get(game);
  let past = IsDefined(crew) ? crew.FindPast(m.subject) : null;
  if IsDefined(past) && past.by > 0 {
    let killer = sys.FindRivalById(past.by);
    if IsDefined(killer) {
      return CBTf(n"Cyberbane-MapPins-DiedHereFightingForYouDid", [s"\(ago)", s"\(CBRivalDisplayName(sys.GetContent(), killer))"]);
    }
  }
  return CBTf(n"Cyberbane-MapPins-DiedHereFightingForYou", [s"\(ago)"]);
}

// What a remembered place is drawn with: a part of the game's map atlas, and a colour. n"" for a Rival or one of the
// crew, who keep Cyberbane's own mark (map_bounty, the obvious part, is the game's NCPD hustle).
public func CBMapMemoryPart(sys: ref<CyberbaneSystem>, id: Int32) -> CName {
  let book = IsDefined(sys) ? CBMapBook.Get(sys.GetGameInstance()) : null;
  let m = IsDefined(book) ? book.Find(id) : null;
  if IsDefined(m) && m.kind == CBMemEventCrashed() { return n"dynamic_event"; }
  if IsDefined(m) && m.kind == CBMemTakeover() { return n"outpost"; }
  if IsDefined(m) && m.kind == CBMemStronghold() { return n"outpost"; }
  if IsDefined(m) && m.kind == CBMemSecretStash() { return n"map_bounty"; }   // the mark the game's map gives a hidden stash
  return n"";
}


public func CBMapMemoryTint(sys: ref<CyberbaneSystem>, id: Int32) -> HDRColor {
  let book = IsDefined(sys) ? CBMapBook.Get(sys.GetGameInstance()) : null;
  let m = IsDefined(book) ? book.Find(id) : null;
  if IsDefined(m) && m.kind == CBMemEventCrashed() { return CBHudAmber(); }
  if IsDefined(m) && m.kind == CBMemTakeover() { return CBHudCyan(); }
  if IsDefined(m) && m.kind == CBMemCrewFell() { return CBHudGreen(); }
  if IsDefined(m) && m.kind == CBMemGangHome() { return CBHudCyan(); }
  if IsDefined(m) && m.kind == CBMemStronghold() { return CBHudRed(); }
  if IsDefined(m) && m.kind == CBMemWarChest() { return CBHudAmber(); }
  if IsDefined(m) && m.kind == CBMemSecretStash() { return CBHudGreen(); }
  return CBHudRed();
}
