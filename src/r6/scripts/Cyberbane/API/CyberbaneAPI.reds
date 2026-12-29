// Cyberbane - Public add-on API (spec §14)
//
// Stable surface for third-party mods to extend the content registries and to
// read Cyberbane's live reputation values. Content registration goes through the
// global content service (no GameInstance needed); read queries take a
// GameInstance because reputation is per-save.

// Whoever put V down, promoted now.
//
// Takes a faction Cyberbane already knows, so the two callers cannot disagree about how an
// affiliation is mapped: the public API maps it first, and the death hook already has the
// answer from CBClassifyFaction.
public func CBPromoteKiller(game: GameInstance, faction: CName, killerRecordID: TweakDBID,
                            weaponCategory: CName, opt killerBody: EntityID,
                            opt killerLook: CName) -> Bool {
  let rt = CyberbaneRuntime.Get();
  if !IsDefined(rt) || !rt.IsEnabled() {
    return false;
  }
  if rt.HasSettings() && !rt.GetSettings().deathsRemembered {
    return false;
  }
  let sys = CyberbaneSystem.Get(game);
  let content = CBContent(game);
  if !IsDefined(sys) || !IsDefined(content) || !TDBID.IsValid(killerRecordID)
     || Equals(faction, n"") {
    return false;
  }
  let now = CBGameSeconds(game);
  let district = CBEventDistrict(sys, game);

  // The Rival who did it, if it was one. With a body to go on (our own death hook), only that
  // body counts: the record is shared by everyone of that kind in the gang. Without one (another
  // mod reporting through the API) the record is all there is, so it is used as before.
  let who: ref<CBRival>;
  if EntityID.IsDefined(killerBody) {
    let byBody = CBFindRivalByBody(sys, killerBody);
    if IsDefined(byBody)
       && (byBody.state == EnumInt(ECBRivalState.Active) || byBody.state == EnumInt(ECBRivalState.Hunting)) {
      who = byBody;
    }
    // Not a Rival's body, but the same face as a Killer Rival already out: the game's NPC who killed V once has killed
    // V again. Without this a death alternative such as Fenix Rebirth, which carries V on without a reload, made a
    // second Rival of them with a name of their own.
    if !IsDefined(who) {
      who = CBKillerRivalLike(sys, faction, killerRecordID, killerLook);
    }
  } else {
    for r in sys.GetRivals() {
      if IsDefined(r) && r.recordID == killerRecordID
         && (r.state == EnumInt(ECBRivalState.Active) || r.state == EnumInt(ECBRivalState.Hunting)) {
        who = r;
      }
    }
  }
  let isNew = false;
  if !IsDefined(who) {
    // Quiet: "put you down. They will be looking for you." below is this death's one message.
    who = CBCreateRival(sys, game, faction, killerRecordID, killerLook, ECBRivalSource.Killer,
                        district, now, true);
    isNew = true;
  }
  if !IsDefined(who) {
    return false;   // refused: the roster is full, or this is somebody the story owns
  }
  CBRivalKilledV(who, content, now, district);
  // A scar is a bit position (Core/Types.reds), set as every other scar is: OR-ing the position in itself left a gun
  // (position 0) as no scar at all and turned a blade into a gunshot.
  let scar = CBScarForWeaponCategory(weaponCategory);
  if scar >= 0 {
    who.scarMask = CBMaskSet(who.scarMask, scar);
  }

  // The gang saw it done. Standing is V's footing with them, and somebody who has put V down is harder to frighten. Not
  // with reputation frozen, which every other change to standing already respected.
  let fs = sys.FindFaction(faction);
  if IsDefined(fs) && !CBReputationFrozen() {
    fs.standing = ClampF(fs.standing - CBConfig.DeathStandingDrop(), -100.0, 100.0);
  }
  if CBMessagesOn() {
    let name = CBRivalDisplayName(content, who);
    if isNew {
      CBPhoneDemandFromGang(game, faction, CBTf(n"Cyberbane-CyberbaneAPI-PutYouDownTheyWillBe", [s"\(name)"]));
    } else {
      CBPhoneDemandFromGang(game, faction, CBTf(n"Cyberbane-CyberbaneAPI-PutYouDownAgainTheyAre", [s"\(name)"]));
    }
  }
  CBLog.Info(n"Rivals", s"Killed by \(NameToString(faction)) (\(TDBID.ToStringDEBUG(killerRecordID))); rival \(who.id) is now rank \(who.rank).");
  return true;
}

// Which wound this weapon leaves on the Rival who dealt it.
//
// Fenix Rebirth reports the weapon's `gamedataItemType` as a name, which is the same vocabulary
// Cyberbane's own scars use, so the mapping is a read and not a guess. Anything unrecognised
// counts as shot, which is what the overwhelming majority of deaths are. -1 when nothing is known.
public func CBScarForWeaponCategory(category: CName) -> Int32 {
  let c = NameToString(category);
  if StrLen(c) == 0 {
    return -1;   // nothing known about the weapon; do not invent a wound
  }
  if StrContains(c, "Katana") || StrContains(c, "Knife") || StrContains(c, "Sword")
     || StrContains(c, "Blade") || StrContains(c, "Machete") || StrContains(c, "Axe") {
    return CBScarCut();
  }
  if StrContains(c, "Grenade") || StrContains(c, "Launcher") || StrContains(c, "Rocket") {
    return CBScarBurned();
  }
  if StrContains(c, "Cyberdeck") || StrContains(c, "Hack") || StrContains(c, "Program") {
    return CBScarFried();
  }
  return CBScarShot();
}

public abstract class CyberbaneAPI {
  // ---- Dying, for mods that let V get back up ----------------------------
  //
  // V was killed and did not reload. Hand over who did it and Cyberbane makes them the Rival
  // who did, or promotes the one who already was.
  //
  // Cyberbane has had this mechanic since the beginning, through the cross-save Death Ledger
  // (spec §10.8), and the ledger only ever applies at session start. That is the right place
  // for it when dying means reloading, and the wrong place when it does not: a death
  // alternative brings V back in the same session, so nothing in Cyberbane ever noticed. This
  // is the same promotion, applied now.
  public static func ReportPlayerKilledBy(game: GameInstance, killerRecordID: TweakDBID,
                                          killerAffiliation: CName, weaponCategory: CName) -> Bool {
    let rt = CyberbaneRuntime.Get();
    if !IsDefined(rt) || !rt.IsEnabled() {
      return false;
    }
    if rt.HasSettings() && !rt.GetSettings().deathsRemembered {
      return false;
    }
    let sys = CyberbaneSystem.Get(game);
    let content = CBContent(game);
    if !IsDefined(sys) || !IsDefined(content) || !TDBID.IsValid(killerRecordID) {
      return false;
    }
    let faction = content.FactionForAffiliation(killerAffiliation);
    if Equals(faction, n"") {
      return false;   // not a gang Cyberbane tracks; nothing to pin this on
    }
    return CBPromoteKiller(game, faction, killerRecordID, weaponCategory);
  }


  // ---- Content extension ------------------------------------------------
  public static func RegisterImplant(family: CName, score: Float, visible: Bool, archetype: ECBArchetype) -> Void {
    let content = CyberbaneContent.Get();
    if IsDefined(content) {
      content.AddImplant(CBMakeImplant(family, score, visible, EnumInt(archetype)));
    }
  }

  public static func RegisterLookTag(tag: CName, score: Float, disguise: Float, factionTag: CName) -> Void {
    let content = CyberbaneContent.Get();
    if IsDefined(content) {
      content.AddLookTag(CBMakeLookTag(tag, score, disguise, factionTag));
    }
  }

  public static func RegisterLookItem(record: TweakDBID, score: Float, disguise: Float, factionTag: CName) -> Void {
    let content = CyberbaneContent.Get();
    if IsDefined(content) {
      let item = new CBLookItemDef();
      item.record = record;
      item.score = score;
      item.disguise = disguise;
      item.factionTag = factionTag;
      content.AddLookItem(item);
    }
  }

  public static func RegisterDeed(def: ref<CBDeedDef>) -> Void {
    let content = CyberbaneContent.Get();
    if IsDefined(content) {
      content.AddDeed(def);
    }
  }

  public static func RegisterTitle(def: ref<CBTitleDef>) -> Void {
    let content = CyberbaneContent.Get();
    if IsDefined(content) {
      content.AddTitle(def);
    }
  }

  // ---- Read queries -----------------------------------------------------
  public static func GetRenown(game: GameInstance) -> Float {
    let sys = CyberbaneSystem.Get(game);
    if IsDefined(sys) {
      return sys.GetScore().GetRenown();
    }
    return 0.0;
  }

  public static func GetDread(game: GameInstance) -> Float {
    let sys = CyberbaneSystem.Get(game);
    if IsDefined(sys) {
      return sys.GetScore().GetDread();
    }
    return 0.0;
  }

  public static func GetStanding(game: GameInstance, faction: CName) -> Float {
    let sys = CyberbaneSystem.Get(game);
    if IsDefined(sys) {
      return sys.GetScore().GetStanding(faction);
    }
    return 0.0;
  }

  public static func GetVersion() -> String {
    return CyberbaneVersion();
  }

  // ---- Actions ----------------------------------------------------------
  // Pay a gang you can buy off to drop a hostility / vendetta. Returns true on success.
  public static func BrokerPeace(game: GameInstance, faction: CName) -> Bool {
    let sys = CyberbaneSystem.Get(game);
    if IsDefined(sys) {
      return CBBrokerPeace(sys, game, faction);
    }
    return false;
  }

  // ---- Extension API, level 1 -------------------------------------
  //
  // Guard every call below with @if(ModuleExists("Cyberbane.Api")). An API function is never removed or renamed; a
  // later level adds its own marker module (Cyberbane.Api2 ...). See README, "For mod authors".

  public static func ApiLevel() -> Int32 {
    return CBApiLevel();
  }

  // Told on Cyberbane's tick, never inside a game event (API/Listeners.reds). Register each session.
  public static func RegisterListener(game: GameInstance, listener: ref<CBListener>) -> Void {
    let book = CBApiBook.Get(game);
    if IsDefined(book) {
      book.Add(listener);
    }
  }

  public static func UnregisterListener(game: GameInstance, listener: ref<CBListener>) -> Void {
    let book = CBApiBook.Get(game);
    if IsDefined(book) {
      book.Remove(listener);
    }
  }

  // How many times this playthrough has been started over; kept in the save. Data keyed by a Rival id belongs to the
  // epoch it was written in.
  public static func PlaythroughEpoch(game: GameInstance) -> Int32 {
    let book = CBApiBook.Get(game);
    return IsDefined(book) ? book.Epoch() : 0;
  }

  // ---- Read-only settings: follow Cyberbane's switches rather than ask the player twice.
  public static func IsEnabled() -> Bool {
    let rt = CyberbaneRuntime.Get();
    return IsDefined(rt) && rt.IsEnabled();
  }

  // Where messages go: 0 the phone, 1 cards, 2 notices, 3 off (ECBMessageDelivery).
  public static func MessagesMode() -> Int32 {
    let mode = CBMessageDelivery();
    return Equals(mode, ECBMessageDelivery.CardsCrewPhone) ? EnumInt(ECBMessageDelivery.Cards) : EnumInt(mode);
  }

  // How much you hear: 0 everything, 1 less chatter, 2 rarely (ECBMessageAmount).
  public static func HowMuchYouHear() -> Int32 {
    return EnumInt(CBMessageAmount());
  }

  public static func FactionOn(faction: CName) -> Bool {
    return CBFactionOn(faction);
  }

  // The preset: 0 Subtle, 1 Default, 2 Dramatic, 3 Custom, 4 Blood feud, 5 Turf war, 6 Quiet life (ECBPreset).
  public static func Preset() -> Int32 {
    let rt = CyberbaneRuntime.Get();
    return IsDefined(rt) && rt.HasSettings() ? EnumInt(rt.GetSettings().preset) : EnumInt(ECBPreset.Default);
  }

  // True while "Before you're known" still holds V back (Street Cred under the full mark, with the setting on).
  public static func BeforeYoureKnownHolds(game: GameInstance) -> Bool {
    return CBMercStanding(game) < 1.0;
  }

  public static func GangCodesOn() -> Bool {
    return CBGangCodesOn();
  }

  // ---- People (API/Requests.reds): a handle, or 0 with the reason from GroupWhyNot.
  public static func RequestGroup(game: GameInstance, spec: ref<CBSpawnSpec>) -> Int32 {
    return CBApiRequestGroup(game, spec);
  }

  public static func GroupWhyNot(game: GameInstance, handle: Int32) -> String {
    let reg = CBApiRequests.Get(game);
    return handle == 0 && IsDefined(reg) ? reg.LastWhy() : "";
  }

  public static func GroupAlive(game: GameInstance, handle: Int32) -> Int32 {
    return CBApiGroupAlive(game, handle);
  }

  public static func GroupBodies(game: GameInstance, handle: Int32, out bodies: array<EntityID>) -> Int32 {
    return CBApiGroupBodies(game, handle, bodies);
  }

  // Removed the safe way: never in V's sight, never from a seat; anybody still in view walks off first.
  public static func ReleaseGroup(game: GameInstance, handle: Int32) -> Void {
    CBApiReleaseGroup(game, handle);
  }

  // ---- Map pins, in the CYBERBANE filter box. untilGameSeconds 0 keeps it until Unpin. 0 when markers are off.
  public static func PinPlace(game: GameInstance, captionKey: CName, pos: Vector4, untilGameSeconds: Float) -> Int32 {
    return CBApiPinPlace(game, captionKey, pos, untilGameSeconds);
  }

  public static func Unpin(game: GameInstance, id: Int32) -> Bool {
    let reg = CBApiRequests.Get(game);
    return IsDefined(reg) && reg.RemovePin(game, id);
  }

  // ---- Texts from a contact of the add-on's own (never a story character).
  public static func RegisterSender(game: GameInstance, id: CName, nameKey: CName) -> Void {
    let reg = CBApiRequests.Get(game);
    if IsDefined(reg) && IsNameValid(id) && IsNameValid(nameKey) {
      reg.AddSender(id, nameKey);
    }
  }

  // A text that asks nothing, through the hearsay queue and the player's message settings. False when it was not sent.
  public static func SendAside(game: GameInstance, sender: CName, text: String) -> Bool {
    return CBApiSendAside(game, sender, text);
  }

  // ---- Standing with a reason: honours Freeze reputation and the faction switch; the reason key goes into the History.
  public static func AdjustStanding(game: GameInstance, faction: CName, delta: Float, reasonKey: CName) -> Bool {
    return CBApiAdjustStanding(game, faction, delta, reasonKey);
  }

  // ---- Factions of an add-on's own. A profile to fill in: a gang (crews, codes, cars on the profile) or standing-only
  // (standing, decay and posture with V, never anybody sent). displayKey is the add-on's localization key for its name.
  public static func MakeFactionProfile(id: CName, displayKey: String, isGang: Bool, standingOnly: Bool) -> ref<CBFactionProfile> {
    let p = CBMakeFaction(id, 0.0, 0.0, 1.0, 0.0, isGang && !standingOnly, false, displayKey);
    p.standingOnly = standingOnly;
    p.fieldsSquads = !standingOnly;
    p.hasBodies = !standingOnly;
    p.code = new CBGangCode();
    return p;
  }

  // Appended after Cyberbane's own factions, never among them (their order seeds the turf drift), once per id. Its
  // standing is kept in the save by id like any faction's. Mod Settings cannot grow a switch for it: the add-on's own
  // settings page gives one. False when the id is taken or the profile is empty.
  public static func RegisterFaction(profile: ref<CBFactionProfile>) -> Bool {
    let content = CyberbaneContent.Get();   // built first, so a registered faction always comes after the rest
    if !IsDefined(content) || !IsDefined(profile) || !IsNameValid(profile.id) || IsDefined(content.GetFaction(profile.id)) {
      return false;
    }
    if profile.standingOnly {
      profile.fieldsSquads = false;
      profile.isGang = false;
    }
    if !IsDefined(profile.code) {
      profile.code = new CBGangCode();
    }
    profile.addOn = true;
    content.AddFaction(profile);
    CBLog.Info(n"Model", s"An add-on registered a faction: \(NameToString(profile.id)).");
    return true;
  }

  // A question with answers, the first one priced (0 for free), answered in the contact's thread on the phone. The add-on
  // hears the answer on its listener with this token. False when messages do not go to the phone, or nothing to ask.
  public static func AskPriced(game: GameInstance, sender: CName, text: String, options: array<String>, price: Int32,
                               token: Int32, listener: ref<CBApiAnswerListener>) -> Bool {
    return CBApiAskPriced(game, sender, text, options, price, token, listener);
  }

  // ---- A convoy that travels (API/Convoy.reds): on paper along its route until V is near, then on the road. Its cars
  // are put near where it is on paper, within ConvoyRoadRise of the height of its route there and with room for a car,
  // so never on a footbridge or a walkway over the road; give route points on the road itself. A handle,
  // or 0 with the reason from ConvoyWhyNot. State: 0 on paper, 1 boarding, 2 driving, 3 in a fight, 4 done.
  public static func RequestConvoy(game: GameInstance, spec: ref<CBConvoySpec>) -> Int32 {
    return CBApiRequestConvoy(game, spec);
  }

  public static func ConvoyWhyNot(game: GameInstance) -> String {
    let reg = CBApiConvoys.Get(game);
    return IsDefined(reg) ? reg.LastWhy() : "";
  }

  public static func ConvoyState(game: GameInstance, handle: Int32) -> Int32 {
    let reg = CBApiConvoys.Get(game);
    let run = IsDefined(reg) ? reg.Find(handle) : null;
    if IsDefined(run) {
      return run.state;
    }
    // Off the road now: done if it is remembered, -1 for a handle it never had or lost with a load.
    return IsDefined(reg) && reg.Outcome(handle) != CBConvoyOutcomeUnknown() ? CBConvoyDone() : -1;
  }

  public static func ConvoyWhere(game: GameInstance, handle: Int32) -> Vector4 {
    let reg = CBApiConvoys.Get(game);
    let run = IsDefined(reg) ? reg.Find(handle) : null;
    if IsDefined(run) {
      return CBConvoyWhere(game, run);
    }
    // Off the road: where it ended, while it is remembered.
    let where = new Vector4(0.0, 0.0, 0.0, 0.0);
    if IsDefined(reg) {
      reg.DonePlace(handle, where);
    }
    return where;
  }

  // Off the road the safe way: crews unseated first, nobody removed in V's sight.
  public static func ReleaseConvoy(game: GameInstance, handle: Int32) -> Void {
    let reg = CBApiConvoys.Get(game);
    let run = IsDefined(reg) ? reg.Find(handle) : null;
    if IsDefined(run) {
      run.releasing = true;
    }
  }

  // ---- Hub cards (API/HubCards.reds): data the Hub draws in the Gangs page's list. A click on an action is told to the
  // listener on the next settled tick. Keep the card objects and change them as you like; the Hub reads them as it draws.
  public static func RegisterGangsRow(game: GameInstance, card: ref<CBHubCardSpec>, listener: ref<CBHubActionListener>) -> Bool {
    let hub = CBApiHub.Get(game);
    return IsDefined(hub) && hub.Add(card, listener, n"");
  }

  // A page of cards, listed under its title (the Hub's tabs are the game's own, so a page gets no tab of its own).
  public static func RegisterPage(game: GameInstance, page: ref<CBHubPageSpec>, listener: ref<CBHubActionListener>) -> Bool {
    let hub = CBApiHub.Get(game);
    if !IsDefined(hub) || !IsDefined(page) {
      return false;
    }
    let any = false;
    for card in page.cards {
      if hub.Add(card, listener, page.titleKey) {
        any = true;
      }
    }
    return any;
  }

  // ---- Event kinds (API/EventKinds.reds): registered each session, started into Cyberbane's one event slot.
  public static func RegisterEventKind(game: GameInstance, kind: CName, handler: ref<CBEventKindHandler>, captionKey: CName) -> Bool {
    let reg = CBApiEventKinds.Get(game);
    return IsDefined(reg) && reg.Register(kind, handler, captionKey);
  }

  public static func SetEventKindOn(game: GameInstance, kind: CName, on: Bool) -> Void {
    let reg = CBApiEventKinds.Get(game);
    if IsDefined(reg) {
      reg.SetOn(kind, on);
    }
  }

  // False when another event (Cyberbane's or an add-on's) already has the slot, or the kind is unknown or off.
  public static func StartEvent(game: GameInstance, kind: CName, side: CName, at: Vector4, inGameSeconds: Float) -> Bool {
    return CBApiStartEvent(game, kind, side, at, inGameSeconds);
  }

  // ======== API level 2: guard each call with @if(ModuleExists("Cyberbane.Api2")) ========

  // ---- Clocks and the world. OnTick on CBListener comes every couple of seconds on the settled tick.
  public static func WorldStable(game: GameInstance) -> Bool {
    return CBWorldStable(game);
  }

  // A time of day the way Cyberbane writes one in a text ("04:45"), for an add-on announcing its own event.
  public static func ClockWord(gameSeconds: Float) -> String {
    return CBClockWord(gameSeconds);
  }

  // ---- Where V is: Cyberbane's district id (n"" before it knows), and the game's name for the part of town ("Rocky Ridge").
  public static func CurrentDistrict(game: GameInstance) -> CName {
    let sys = CyberbaneSystem.Get(game);
    return IsDefined(sys) ? sys.GetCurrentDistrict() : n"";
  }

  public static func PlaceName(game: GameInstance) -> String {
    return CBSubDistrictLabel(game);
  }

  // Fast-travel points of a district (n"" for V's own) between two distances from V, where somebody can stand: the
  // places Cyberbane holds its street events. How many were found.
  public static func FindPlaces(game: GameInstance, district: CName, minDistance: Float, maxDistance: Float,
                                out positions: array<Vector4>, out names: array<String>) -> Int32 {
    return CBApiFindPlaces(game, district, minDistance, maxDistance, positions, names);
  }

  // ---- An event announced by the add-on's own contact (one registered with RegisterSender); n"" for whoever works V's
  // district, as StartEvent does.
  public static func StartEventFrom(game: GameInstance, kind: CName, side: CName, at: Vector4, inGameSeconds: Float,
                                    sender: CName) -> Bool {
    return CBApiStartEvent(game, kind, side, at, inGameSeconds, sender);
  }

  // ---- Two sides towards each other, body to body, kept as people arrive and taken back when either side is released.
  // Hostile for a raid; neutral for two crews who should leave each other alone. False when either side is not there.
  public static func SetGroupsHostile(game: GameInstance, groupA: Int32, groupB: Int32) -> Bool {
    return CBApiSetSides(game, CBApiSideGroup(), groupA, CBApiSideGroup(), groupB, true);
  }

  public static func SetGroupsNeutral(game: GameInstance, groupA: Int32, groupB: Int32) -> Bool {
    return CBApiSetSides(game, CBApiSideGroup(), groupA, CBApiSideGroup(), groupB, false);
  }

  public static func SetGroupConvoyHostile(game: GameInstance, group: Int32, convoy: Int32) -> Bool {
    return CBApiSetSides(game, CBApiSideGroup(), group, CBApiSideConvoy(), convoy, true);
  }

  public static func SetGroupConvoyNeutral(game: GameInstance, group: Int32, convoy: Int32) -> Bool {
    return CBApiSetSides(game, CBApiSideGroup(), group, CBApiSideConvoy(), convoy, false);
  }

  // ---- A vehicle with nobody in it, placed out of V's sight; wrecked lays the game's visual damage on it. A handle, or 0
  // with the reason from VehicleWhyNot. Removed the safe way by ReleaseVehicle, never from under V.
  public static func RequestVehicle(game: GameInstance, record: TweakDBID, at: Vector4, wrecked: Bool) -> Int32 {
    return CBApiRequestVehicle(game, record, at, wrecked);
  }

  public static func VehicleWhyNot(game: GameInstance) -> String {
    let reg = CBApiVehicles.Get(game);
    return IsDefined(reg) ? reg.LastWhy() : "";
  }

  public static func ReleaseVehicle(game: GameInstance, handle: Int32) -> Void {
    CBApiReleaseVehicle(game, handle);
  }

  // ---- Loot in the game's drop bag at a point near V, scaled to V's level: tier 1 (a crew's) to 5 (the best a Rival
  // carries). The add-on never moves items into V's pockets itself. False when nothing was laid.
  public static func DropLoot(game: GameInstance, pos: Vector4, tier: Int32) -> Bool {
    return CBApiDropLoot(game, pos, tier);
  }

  // ---- A convoy: how it ended (0 running, 1 arrived, 2 broken, 3 got away, 4 released, -1 unknown, as after a load),
  // and its people.
  public static func ConvoyOutcome(game: GameInstance, handle: Int32) -> Int32 {
    let reg = CBApiConvoys.Get(game);
    return IsDefined(reg) ? reg.Outcome(handle) : CBConvoyOutcomeUnknown();
  }

  public static func ConvoyAlive(game: GameInstance, handle: Int32) -> Int32 {
    return CBApiConvoyAlive(game, handle);
  }

  public static func ConvoyBodies(game: GameInstance, handle: Int32, out bodies: array<EntityID>) -> Int32 {
    return CBApiConvoyBodies(game, handle, bodies);
  }

  // ---- A faction's name in the player's language ("Tyger Claws"), and as a label ("the Tyger Claws"). Registered
  // factions answer from their profile's keys.
  public static func FactionName(id: CName) -> String {
    return CBFactionName(id);
  }

  public static func FactionLabel(id: CName) -> String {
    return CBFactionLabel(id);
  }

  // ---- A pin moved to where its subject is now, instead of taken down and put up again.
  public static func MovePin(game: GameInstance, id: Int32, pos: Vector4) -> Bool {
    return CBApiMovePin(game, id, pos);
  }

  // ---- Rivals, read only. Ids start again after Start over (OnPlaythroughReset): key by id together with the epoch.
  public static func RivalIds(game: GameInstance) -> array<Int32> {
    return CBApiRivalIds(game);
  }

  public static func RivalFaction(game: GameInstance, id: Int32) -> CName {
    let r = CBApiRival(game, id);
    return IsDefined(r) ? r.faction : n"";
  }

  // 1 to 4; 0 for an id Cyberbane does not know.
  public static func RivalRank(game: GameInstance, id: Int32) -> Int32 {
    let r = CBApiRival(game, id);
    return IsDefined(r) ? r.rank : 0;
  }

  public static func RivalName(game: GameInstance, id: Int32) -> String {
    return CBApiRivalName(game, id);
  }

  // Still breathing: not slain (one who left town is alive).
  public static func RivalAlive(game: GameInstance, id: Int32) -> Bool {
    let r = CBApiRival(game, id);
    return IsDefined(r) && !CBRivalStateGone(r.state);
  }

  // ---- A line in the History that moves no standing: a promise kept or broken. The key is the add-on's localization key
  // (it must carry a dash, as every key does); faction n"" for none. False when not filed.
  public static func FileHistory(game: GameInstance, faction: CName, reasonKey: CName) -> Bool {
    return CBApiFileHistory(game, faction, reasonKey);
  }

  // ======== API level 3: guard each call with @if(ModuleExists("Cyberbane.Api3")) ========
  //
  // Also on level 3: CBListener.OnSignal, OnNpcKilledBy and OnStandingAdjusted; the Rival event kind n"SlainByV" beside
  // n"Slain"; CBSpawnSpec.neutralToV; CBConvoySpec.friendly; CBHubCardSpec.order; CBTitleDef.conditionKey.

  // ---- Signals to every listener on the next tick (OnSignal). The name carries the sender's prefix ("Madmax/..."); only
  // Cyberbane sends "Cyberbane/..." names.
  public static func Emit(game: GameInstance, name: CName, faction: CName, value: Int32) -> Void {
    CBApiEmit(game, name, faction, value);
  }

  // ---- Level 5 (API/Level5.reds) ------------------------------------------------------------------------------------
  // Takes back your open question in that contact's thread: its answers neither show nor cost anything. False when no
  // question with that token is waiting.
  public static func WithdrawAsk(game: GameInstance, sender: CName, token: Int32) -> Bool {
    return CBApiWithdrawAsk(game, sender, token);
  }

  // Keeps a faction you show somewhere else off the Gangs list (or puts it back). Its standing and History stay.
  public static func SetFactionListed(game: GameInstance, id: CName, listed: Bool) -> Void {
    CBApiSetFactionListed(game, id, listed);
  }

  // A bodyguard: one person of the record, following V on V's side; with untilFightEnds they leave once a fight has
  // come and gone. The group's handle (GroupAlive and GroupBodies work on it), or 0.
  public static func RequestEscort(game: GameInstance, record: TweakDBID, untilFightEnds: Bool) -> Int32 {
    return CBApiRequestEscort(game, record, untilFightEnds);
  }

  public static func EscortActive(game: GameInstance, handle: Int32) -> Bool {
    return CBApiEscortActive(game, handle);
  }

  public static func ReleaseEscort(game: GameInstance, handle: Int32) -> Bool {
    return CBApiReleaseEscort(game, handle);
  }

  // People posted at a place, neutral to V until V hurts one of them, talked to like anybody on the street. The group's
  // handle, or 0.
  public static func RequestPost(game: GameInstance, faction: CName, at: Vector4, count: Int32, records: array<TweakDBID>) -> Int32 {
    return CBApiRequestPost(game, faction, at, count, records);
  }

  public static func ReleasePost(game: GameInstance, handle: Int32) -> Void {
    CBApiReleasePost(game, handle);
  }

  // A line of yours in street talk with that faction's people (n"" for anybody); the listener decides when it shows and
  // what they say back. Asked again with the same faction, token and listener, the line is replaced.
  public static func AddTalkTopic(game: GameInstance, faction: CName, lineKey: CName, token: Int32, listener: ref<CBTalkTopicListener>) -> Bool {
    return CBApiAddTalkTopic(game, faction, lineKey, token, listener);
  }

  public static func RemoveTalkTopic(game: GameInstance, faction: CName, token: Int32, listener: ref<CBTalkTopicListener>) -> Bool {
    return CBApiRemoveTalkTopic(game, faction, token, listener);
  }

  // ---- Level 4: somebody of yours into V's crew -------------------------------------------------------------------
  // Why this character record cannot join V's crew now, "" when it can (the crew switched off, full, or one of them
  // already on it).
  public static func CrewJoinBlocked(game: GameInstance, record: TweakDBID) -> String {
    return CBCrewJoinBlocked(game, record);
  }

  // They join as one of Cyberbane's own members and Cyberbane spawns its own body for them from then on: send yours
  // away. `look` is their appearance (n"" for the record's own), `name` what you call them ("" for the record's own
  // name), `source` your mod, for the log, `loyalty` 0..100. The member's id, or 0 when they could not join.
  public static func JoinCrew(game: GameInstance, record: TweakDBID, look: CName, name: String, source: CName, loyalty: Int32) -> Int32 {
    return CBCrewJoinFrom(game, record, look, name, source, loyalty, CBRecordFactionOf(game, record));
  }

  // ---- True while Cyberbane's own clocks stand still (a load, a menu, the story on stage, V down): stop yours too.
  public static func ClockHeld(game: GameInstance) -> Bool {
    return CBApiClockHeld(game);
  }

  // ---- Where V is, as the game's district enum name ("Badlands_BiotechnicaFlats"); n"" when the game has not said.
  public static func PlaceId(game: GameInstance) -> CName {
    return CBApiPlaceId(game);
  }

  // FindPlaces kept to one district of the game's and the ones inside it.
  public static func FindPlacesIn(game: GameInstance, placeId: CName, minDistance: Float, maxDistance: Float,
                                  out positions: array<Vector4>, out names: array<String>) -> Int32 {
    return CBApiFindPlacesIn(game, placeId, minDistance, maxDistance, positions, names);
  }

  // ---- The event slot. StartEventFromFor gives the event its own window in game seconds (10 minutes to 6 hours; 0 for
  // the usual). Starts honour the fair turn: false while another waited longer, or within 20 real minutes of the same
  // add-on's last event.
  public static func StartEventFromFor(game: GameInstance, kind: CName, side: CName, at: Vector4, inGameSeconds: Float,
                                       sender: CName, windowSeconds: Float) -> Bool {
    return CBApiStartEvent(game, kind, side, at, inGameSeconds, sender, windowSeconds);
  }

  // Ends the add-on's own event now: its handler hears Ended and its people are released. False when it is not running.
  public static func EndEvent(game: GameInstance, kind: CName) -> Bool {
    return CBApiEndEvent(game, kind);
  }

  public static func EventSlotBusy(game: GameInstance) -> Bool {
    return CBApiEventSlotBusy(game);
  }

  // ---- A title the add-on registered (RegisterTitle), unlocked now: Renown and the word on the street, as Cyberbane's own.
  public static func UnlockTitle(game: GameInstance, id: CName) -> Bool {
    return CBApiUnlockTitle(game, id);
  }

  // ---- Whether a faction id is registered, Cyberbane's own or an add-on's (FactionOn answers true for unknown ids).
  public static func FactionRegistered(id: CName) -> Bool {
    return CBApiFactionRegistered(id);
  }

  // ---- A faction's hunting handed to the add-on: Cyberbane sends none of its crews or apex squads; prices on V stay
  // Cyberbane's. For the session: claim again on OnSettled after a load.
  public static func ClaimFaction(game: GameInstance, faction: CName) -> Bool {
    return CBApiClaimFaction(game, faction);
  }

  public static func ReleaseFaction(game: GameInstance, faction: CName) -> Void {
    CBApiReleaseFaction(game, faction);
  }

  // ---- The price on V's head. One at a time: false while another payer's stands. It runs a corporation contract's term
  // at most, and stands meanwhile whatever the payer's standing does. CancelBounty takes down a price this payer put up.
  public static func PostBounty(game: GameInstance, payer: CName, amount: Int32, reasonKey: CName) -> Bool {
    return CBApiPostBounty(game, payer, amount, reasonKey);
  }

  public static func CancelBounty(game: GameInstance, payer: CName) -> Bool {
    return CBApiCancelBounty(game, payer);
  }

  public static func BountyOn(game: GameInstance, out payers: array<CName>, out amounts: array<Int32>) -> Int32 {
    return CBApiBountyOn(game, payers, amounts);
  }

  // ---- Prices at shops: keyed by a district id (n"CityCenter") or a faction (the streets it holds). factor 1.1 is ten
  // per cent dearer, kept between 0.5 and 2 and inside Cyberbane's own limits. A handle, or 0.
  public static func AddPriceFactor(game: GameInstance, faction: CName, factor: Float, untilGameSeconds: Float) -> Int32 {
    return CBApiAddPriceFactor(game, faction, factor, untilGameSeconds);
  }

  public static func RemovePriceFactor(game: GameInstance, handle: Int32) -> Void {
    CBApiRemovePriceFactor(game, handle);
  }

  // ---- How a faction acts towards V, moved by delta (standing points) until then, without touching what V earned. At
  // most 30 game days; never while the player has set that faction's view by hand. A handle, or 0.
  public static func AddPostureLayer(game: GameInstance, faction: CName, delta: Float, untilGameSeconds: Float,
                                     reasonKey: CName) -> Int32 {
    return CBApiAddPostureLayer(game, faction, delta, untilGameSeconds, reasonKey);
  }

  public static func RemovePostureLayer(game: GameInstance, handle: Int32) -> Void {
    CBApiRemovePostureLayer(game, handle);
  }

  // ---- The posture Cyberbane gives a faction now, layers included: the values of ECBPosture (Allied 0 ... Vendetta 4).
  public static func PostureOf(game: GameInstance, faction: CName) -> Int32 {
    return CBApiPostureOf(game, faction);
  }

  // ---- Freeze reputation: while it is on, AdjustStanding refuses.
  public static func ReputationFrozen() -> Bool {
    return CBReputationFrozen();
  }

  // ---- Weather and time of day.
  public static func IsSandstorm(game: GameInstance) -> Bool {
    return CBApiIsSandstorm(game);
  }

  public static func IsNight(game: GameInstance) -> Bool {
    return CBIsNight(game);
  }

  // ---- Cyberbane's own Work for the corporations contract from this corporation, now. False when it can't offer one.
  public static func OfferCorpWork(game: GameInstance, faction: CName) -> Bool {
    return CBApiOfferCorpWork(game, faction);
  }

  // ---- A History line whose key's text has {0} for the faction's label ("{0} closed your file").
  public static func FileHistoryFor(game: GameInstance, faction: CName, reasonKey: CName) -> Bool {
    return IsNameValid(faction) && CBApiFileHistory(game, faction, reasonKey);
  }

  // ---- A group asked for with neutralToV: 0 V has picked no side yet, 1 V stood with it, 2 V fought it.
  public static func GroupSideTaken(game: GameInstance, group: Int32) -> Int32 {
    let reg = CBApiRequests.Get(game);
    return IsDefined(reg) ? reg.TakenOf(group) : 0;
  }
  // ======== API level 6: guard each call with @if(ModuleExists("Cyberbane.Api6")) ========
  //
  // Also on level 6: CBIntelListener; these signals from Cyberbane to OnSignal (faction slot, value):
  // Cyberbane/CrewJoined, CrewLeft, CrewFell, CrewRank (member's faction, member id), CrewCalled (n"", how many),
  // CrewJobDone (client, 1 done or 0 missed), WarStarted (gang, 1 when they declared it), WarEnded (gang, how),
  // DistrictTaken (winner, district index), DistrictEntered (district id, 0), TitleUnlocked (title id, 1),
  // StrongholdCleared (gang, 1), Vendetta (faction, 1); and the Rival event kind n"Retired".

  // ---- Rivals of an add-on's own: Cyberbane's whole Rival life (names from the faction's pool, ranks, scars, calling
  // cards, strongholds, signature chrome, hunting V). 0 when refused (Rivals off, the faction off or full, not a person).
  public static func MakeRival(game: GameInstance, faction: CName, record: TweakDBID, rank: Int32) -> Int32 {
    return CBApiMakeRival(game, faction, record, rank);
  }

  public static func PromoteRival(game: GameInstance, id: Int32) -> Bool {
    return CBApiPromoteRival(game, id);
  }

  // Out of the life, alive (never one fighting V now).
  public static func RetireRival(game: GameInstance, id: Int32) -> Bool {
    return CBApiRetireRival(game, id);
  }

  // Their body while they are in the world, else an undefined id.
  public static func RivalBody(game: GameInstance, id: Int32) -> EntityID {
    return CBApiRivalBody(game, id);
  }

  // ---- A stronghold at the add-on's place, held by a Rival for `days` (0.25 to 30): garrison, pin and stash as any.
  public static func HoldPlace(game: GameInstance, rivalId: Int32, at: Vector4, nameKey: CName, days: Float) -> Bool {
    return CBApiHoldPlace(game, rivalId, at, nameKey, days);
  }

  public static func ReleaseHold(game: GameInstance, rivalId: Int32) -> Bool {
    return CBApiReleaseHold(game, rivalId);
  }

  public static func HoldActive(game: GameInstance, rivalId: Int32) -> Bool {
    return CBRivalHoldsBase(game, rivalId);
  }

  // ---- Places: on the street (navmesh, level with the nearest fast travel point; never a rooftop), and districts.
  public static func PlaceOnStreet(game: GameInstance, at: Vector4, out ground: Vector4) -> Bool {
    return CBApiPlaceOnStreet(game, at, ground);
  }

  public static func DistrictAt(game: GameInstance, at: Vector4) -> CName {
    let sys = CyberbaneSystem.Get(game);
    return IsDefined(sys) ? CBDistrictAtPoint(sys, game, at) : n"";
  }

  public static func DistrictIdOfIndex(index: Int32) -> CName {
    return CBDistrictAt(index);
  }

  // ---- Turf: a district held by somebody fixed (all of it theirs, nobody can take it), for the session.
  public static func SetDistrictHolder(game: GameInstance, district: CName, holder: CName, labelKey: CName) -> Bool {
    let book = CBApiLevel6Book.Get(game);
    if !IsDefined(book) || CBDistrictIndex(district) < 0 || !IsNameValid(holder) {
      return false;
    }
    book.SetHolder(district, holder, labelKey);
    return true;
  }

  public static func ClearDistrictHolder(game: GameInstance, district: CName) -> Bool {
    let book = CBApiLevel6Book.Get(game);
    return IsDefined(book) && book.ClearHolder(district);
  }

  public static func TurfHolder(game: GameInstance, district: CName) -> CName {
    let sys = CyberbaneSystem.Get(game);
    return IsDefined(sys) ? CBTurfHolder(sys, game, district) : n"";
  }

  public static func TurfShareOf(game: GameInstance, district: CName, faction: CName) -> Float {
    let sys = CyberbaneSystem.Get(game);
    if !IsDefined(sys) {
      return 0.0;
    }
    let ids: array<CName>;
    let shares: array<Float>;
    CBTurfShares(sys, game, district, ids, shares);
    return CBTurfShareOf(ids, shares, faction);
  }

  // ---- V's crew: who is in it, and what they are.
  public static func CrewOn() -> Bool {
    return CBMyCrewOn();
  }

  public static func CrewMemberIds(game: GameInstance) -> array<Int32> {
    return CBApiCrewIds(game);
  }

  public static func CrewMemberName(game: GameInstance, id: Int32) -> String {
    let sys = CyberbaneSystem.Get(game);
    let m = CBApiMember(game, id);
    return IsDefined(sys) && IsDefined(m) ? CBCrewName(sys, m) : "";
  }

  public static func CrewMemberRank(game: GameInstance, id: Int32) -> Int32 {
    let m = CBApiMember(game, id);
    return IsDefined(m) ? CBCrewRankOf(game, m) : 0;
  }

  public static func CrewMemberLoyalty(game: GameInstance, id: Int32) -> Int32 {
    let m = CBApiMember(game, id);
    return IsDefined(m) ? m.loyalty : 0;
  }

  public static func CrewMemberFaction(game: GameInstance, id: Int32) -> CName {
    let m = CBApiMember(game, id);
    return IsDefined(m) ? m.faction : n"";
  }

  public static func CrewMemberRecord(game: GameInstance, id: Int32) -> TweakDBID {
    let m = CBApiMember(game, id);
    return IsDefined(m) ? m.record : TDBID.None();
  }

  // Free to be asked for something now: not out with V, hurt, away, posted, on a corner or at home.
  public static func CrewMemberFree(game: GameInstance, id: Int32) -> Bool {
    return CBApiCrewFree(game, id);
  }

  public static func AdjustCrewLoyalty(game: GameInstance, id: Int32, delta: Int32) -> Bool {
    return CBApiAdjustCrewLoyalty(game, id, delta);
  }

  // A car of their own (saved): when they lead the crew's car, it is this one. TDBID.None() takes it back.
  public static func SetCrewCar(game: GameInstance, id: Int32, vehicleRecord: TweakDBID) -> Bool {
    return CBApiSetCrewCar(game, id, vehicleRecord);
  }

  // One of the add-on's jobs for the crew (id 0: the best free member). Done off screen; pay into the crew fund when it
  // comes off, Cyberbane/CrewJobDone either way. The member's id, 0 when nobody could go.
  public static func SendCrewOnJob(game: GameInstance, id: Int32, client: CName, hours: Float, pay: Int32, odds: Float) -> Int32 {
    return CBApiSendCrewOnJob(game, id, client, hours, pay, odds);
  }

  // Somebody's offer for one of V's people: 1 they take it and leave, 0 they turn it down, -1 nobody to ask.
  public static func HeadhuntCrewMember(game: GameInstance, id: Int32, faction: CName, price: Int32) -> Int32 {
    return CBApiHeadhunt(game, id, faction, price);
  }

  public static func CrewFund(game: GameInstance) -> Int32 {
    let jb = CBCrewJobBook.Get(game);
    return IsDefined(jb) ? jb.Kitty() : 0;
  }

  // Into the crew fund (positive), or out of it when there is that much (negative).
  public static func AddToCrewFund(game: GameInstance, amount: Int32) -> Bool {
    return CBApiCrewFundAdd(game, amount);
  }

  // ---- Money: eddies to V through CBReward (the game's notice), and from V, all or nothing.
  public static func PayV(game: GameInstance, amount: Int32) -> Int32 {
    return CBApiPayV(game, amount);
  }

  public static func ChargeV(game: GameInstance, amount: Int32) -> Bool {
    return CBApiChargeV(game, amount);
  }

  // ---- How one of V's kills or knockdowns went, by the body (the last 24 kept): seen by anybody (and V not masked),
  // nobody there at all, killed rather than put down, and the method bits (CBMethod*: blade 1, blunt 2, fists 4, gun 8,
  // quickhack 16, explosive 32, finisher 64, as Cyberbane reads them).
  public static func KillReport(game: GameInstance, body: EntityID, out witnessed: Bool, out stealth: Bool, out lethal: Bool,
                                out method: Int32) -> Bool {
    return CBApiKillReport(game, body, witnessed, stealth, lethal, method);
  }

  // ---- Intel: asked before Cyberbane's own when V leans on, stands over or scans one of `faction`'s people (n"" for
  // anybody's).
  public static func RegisterIntel(game: GameInstance, faction: CName, listener: ref<CBIntelListener>) -> Bool {
    return CBApiRegisterIntel(game, faction, listener);
  }

  // ---- Word: a headline the street spreads (and the History keeps), and a line said out loud by somebody in the world.
  public static func FileHeadline(game: GameInstance, key: CName, faction: CName) -> Bool {
    return CBApiFileHeadline(game, key, faction);
  }

  public static func SayAloud(game: GameInstance, speaker: EntityID, text: String) -> Bool {
    return CBApiSayAloud(game, speaker, text);
  }

  // ---- Goods V carries and sells through Cyberbane's own talk (enemies of the owner pay more, the owner half).
  public static func GiveGoods(game: GameInstance, owner: CName, worth: Int32) -> Bool {
    return CBApiGiveGoods(game, owner, worth);
  }

  public static func GoodsWorth(game: GameInstance, owner: CName) -> Int32 {
    return CBApiGoodsWorth(game, owner);
  }

  // ---- The corporations' middleman, Bianca V: her name, a line in her own words, a corporation's passed on by her.
  public static func CorpHandlerName() -> String {
    return CBCorpHandler();
  }

  public static func SendFromCorpHandler(game: GameInstance, text: String) -> Bool {
    if StrLen(text) == 0 || !CBMessagesOn() {
      return false;
    }
    CBPhoneFromCorpHandler(game, text);
    return true;
  }

  public static func RelayFromCorp(game: GameInstance, corp: CName, text: String) -> Bool {
    if StrLen(text) == 0 || !CBMessagesOn() {
      return false;
    }
    CBPhoneFromCorp(game, corp, text, CBHudCyan());
    return true;
  }

  // ---- A pin with its own line under the name in the map's tooltip (Unpin and MovePin as any of the add-on's).
  public static func PinPlaceWith(game: GameInstance, captionKey: CName, lineKey: CName, pos: Vector4, untilGameSeconds: Float) -> Int32 {
    return CBApiPinPlaceWith(game, captionKey, lineKey, pos, untilGameSeconds);
  }

  // ---- One of the add-on's people on the health bar while V fights them (labelKey n"": their own name).
  public static func TrackOnBar(game: GameInstance, body: EntityID, labelKey: CName) -> Bool {
    return CBApiTrackOnBar(game, body, labelKey);
  }

  // ---- What V is, for an add-on deciding how the world treats V.
  public static func WornTitle(game: GameInstance) -> CName {
    let sys = CyberbaneSystem.Get(game);
    return IsDefined(sys) ? sys.GetActiveTitle() : n"";
  }

  public static func TitleHeld(game: GameInstance, id: CName) -> Bool {
    let sys = CyberbaneSystem.Get(game);
    return IsDefined(sys) && sys.HasTitle(id);
  }

  public static func StreetCred(game: GameInstance) -> Int32 {
    return RoundF(CBPlayerStreetCred(game));
  }

  // Conduct: -100 cruel to +100 merciful.
  public static func Conduct(game: GameInstance) -> Float {
    let sys = CyberbaneSystem.Get(game);
    return IsDefined(sys) ? sys.GetCode() : 0.0;
  }

  // What a district's own people think of V, 0 to 100.
  public static func Esteem(game: GameInstance, district: CName) -> Float {
    let book = CBEsteemBook.Get(game);
    return IsDefined(book) ? book.Value(district) : 0.0;
  }

  public static func OnHomeGround(game: GameInstance) -> Bool {
    return CBOnHomeGround(game);
  }

  public static func CrewAtWarWith(game: GameInstance, gang: CName) -> Bool {
    return CBCrewWarOn(game, gang);
  }

  // ======== API level 7: guard each call with @if(ModuleExists("Cyberbane.Api7")) ========
  //
  // GetStanding and PostureOf answer with how a faction acts, which a stance set by hand under How gangs and corps see you
  // overrides. Anything an add-on keeps for good (a title, kinship, a code, a settlement worked out from what V owes)
  // reads what V earned instead, and asks whether the stance is the player's.

  // ---- What V earned with a faction: no stance set by hand, no layers.
  public static func EarnedStanding(game: GameInstance, faction: CName) -> Float {
    let sys = CyberbaneSystem.Get(game);
    return IsDefined(sys) ? sys.GetScore().GetEarnedStanding(faction) : 0.0;
  }

  // ---- True while the player sets how this faction treats V by hand (anything but Earned in play).
  public static func StanceSetByHand(faction: CName) -> Bool {
    return CBGangViewSet(faction);
  }

  // ---- What PayV would pay for this amount under How much Cyberbane pays, without paying: for a sum quoted in advance.
  public static func RewardFor(amount: Int32) -> Int32 {
    return CBReward(amount);
  }

  // ======== API level 8: guard each call with @if(ModuleExists("Cyberbane.Api8")) ========

  // ---- People of yours for hire. Why nobody can join V's crew now, "" when there is room.
  public static func CrewNoRoomWhy(game: GameInstance) -> String {
    return CBCrewNoRoomWhy(game);
  }

  // One of a group you asked for (RequestGroup, not RequestPost) joins V's crew as they stand there: their record and look,
  // a name of their own, on the crew's payroll as a hired solo is. `loyalty` 0..100, `wins` the fights they have behind
  // them (3 a Soldier, 7 a Veteran). The body leaves your group and walks off (GroupAlive counts one fewer), and Cyberbane
  // sends its own when V calls them. The member's id, or 0. The money is yours to take first (ChargeV). A group's people are never offered
  // Cyberbane's own "come work for me" in street talk; a post's are.
  public static func HireFromGroup(game: GameInstance, group: Int32, body: EntityID, loyalty: Int32, wins: Int32) -> Int32 {
    return CBApiHireFromGroup(game, group, body, loyalty, wins);
  }

  // ---- A page of yours in the Hub's guide, after Cyberbane's own. All localization keys: the chapter it goes under (its
  // pages stay together, in the order you add them), its name on the list (about 29 letters) and a short opening text.
  // Under that the page shows up to four parts, each a key of yours named after `nameKey` with -How, -Do, -Tips or
  // -Settings after it, holding points split by \n; Cyberbane draws each part's heading and a dash before each point, and
  // leaves out a part you have no text for. Twenty lines of 70 letters in all leave room for longer languages. `card`,
  // when given, is the id of a Hub card of yours, and the page has a button that opens it while the card is there. Once a
  // session, at your start. False when the page is there already.
  public static func AddGuidePage(game: GameInstance, chapterKey: CName, nameKey: CName, textKey: CName, opt card: CName) -> Bool {
    let book = CBGuideBook.Get(game);
    let page = new CBGuidePage();
    page.chapter = chapterKey;
    page.name = nameKey;
    page.text = textKey;
    page.card = card;
    return IsDefined(book) && book.Add(page);
  }

  // ======== API level 9: guard each call with @if(ModuleExists("Cyberbane.Api9")) ========

  // ---- True while V is in a fight V took a side in (a street fight, or a group of yours V stood with while V fights),
  // and for three minutes after. Cyberbane sends nobody else then and counts none of its kills as provoking anybody; a
  // response of yours to V's kills should wait for it too.
  public static func InSidedFight(game: GameInstance) -> Bool {
    let sys = CyberbaneSystem.Get(game);
    return IsDefined(sys) && sys.IsInSidedFight();
  }

  // ---- Why a convoy of yours could not put its cars on the road the last time it tried, in the player's words (V is told
  // it at the marker); "" when nothing has held it.
  public static func ConvoyHeldWhy(game: GameInstance, handle: Int32) -> String {
    let reg = CBApiConvoys.Get(game);
    let run = IsDefined(reg) ? reg.Find(handle) : null;
    return IsDefined(run) ? run.whyNot : "";
  }

  // ======== API level 10: guard each call with @if(ModuleExists("Cyberbane.Api10")) ========

  // ---- Skip Time for something of yours V came early for, the way Cyberbane's own meetings have it: at `at` (game
  // seconds), at `where` (reach 0: wherever V is). `why` finishes "{why} at 21:00." ("Your target arrives"). Said once and
  // offered on the Hub and the Skip Time key while V stays near; it goes when the hour comes or V walks off. One offer
  // stands at a time, the latest. `source` carries your prefix ("Corpo/Contract"), and takes it down with WithdrawSkipTime.
  public static func OfferSkipTime(game: GameInstance, source: CName, at: Float, why: String, where: Vector4, reach: Float) -> Void {
    CBSkipTimeOffer(game, source, at, why, where, reach);
  }

  public static func WithdrawSkipTime(game: GameInstance, source: CName) -> Void {
    CBSkipTimeWithdraw(game, source);
  }

  // ---- A convoy of yours in a line for the player, for your job's line on the Hub: "On the road.", "Held up at its
  // start: there is no road near here their cars can use." "" before its hour, or for a handle Cyberbane doesn't know.
  public static func ConvoyStateLine(game: GameInstance, handle: Int32) -> String {
    let reg = CBApiConvoys.Get(game);
    let run = IsDefined(reg) ? reg.Find(handle) : null;
    return IsDefined(run) ? CBConvoyStateLine(game, run) : "";
  }

  // ======== API level 11: guard each call with @if(ModuleExists("Cyberbane.Api11")) ========

  // ---- One of your people by their body (GroupBodies), for a job that needs them alive: 0 gone, 1 standing, 2 on the
  // ground and breathing (carried by V or lying), 3 dead, 4 out of the world for now with V far off. `at` is where they
  // are, filled for 1 to 3.
  public static func BodyState(game: GameInstance, body: EntityID, out at: Vector4) -> Int32 {
    return CBApiBodyState(game, body, at);
  }

  // ---- One of your people off the street, never in V's sight, and one on the ground only once V has left them behind.
  // True once they are gone; ask again on false.
  public static func LetBodyGo(game: GameInstance, body: EntityID) -> Bool {
    return CBApiLetBodyGo(game, body);
  }
}
