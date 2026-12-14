// Cyberbane - Content registries (spec §14)
//
// Content lives in redscript (compile-checked, no extra dependency). The tables
// are seeded once into the CyberbaneContent service and can be extended by
// add-on mods through CyberbaneAPI. These classes are never persisted, so String
// display keys are allowed here (unlike the save-state classes in State.reds).

// Cached content accessor used everywhere outside the one warm-up lookup. It returns the content service reference
// cached on the per-save system, which was fetched once from a confirmed-stable fast tick.
public func CBContent(game: GameInstance) -> ref<CyberbaneContent> {
  let sys = CyberbaneSystem.Get(game);
  if !IsDefined(sys) {
    return null;
  }
  return sys.GetContent();
}

// ---- Record classes -------------------------------------------------------

// A faction's code (Data/FactionProfiles.reds): what Data/GangCodes.reds used to spell out in chains of names, as
// values on the profile.
public class CBGangCode {
  public let mercy: Float = 1.0;
  public let shotHands: Float = 1.0;
  public let nerve: Float = 1.0;
  public let surrender: Float = 1.0;
  public let peace: Float = 1.0;
  public let insult: Float = 1.0;
  public let crew: Float = 1.0;
  public let forgive: Float = 1.0;
  public let toughness: Float = 0.0;
  public let kin: Float = 1.0;
  public let sendsApex: Bool = true;
  public let soldiers: Bool = false;
  public let everybodysEnemy: Bool = false;
  public let seesChrome: Float = 0.0;
  // How a kill weighs on their grudge: every kill, one up close (fists, blunt, a finisher), one with a gun, a finisher.
  public let grudgeAll: Float = 1.0;
  public let grudgeClose: Float = 1.0;
  public let grudgeGun: Float = 1.0;
  public let grudgeFinisher: Float = 1.0;
  // The district whose people they guard, and the districts their grudge keeps to (none: anywhere).
  public let guards: CName;
  public let homes: array<CName>;
  // The Hub's words for it: what they respect, never forgive, how they fight, how they make peace, where they keep to.
  public let respectKey: CName;
  public let neverKey: CName;
  public let fightKey: CName;
  public let peaceKey: CName;
  public let homeKey: CName;
}

public class CBFactionProfile {
  public let id: CName;
  public let addOn: Bool;   // registered by an add-on (CyberbaneAPI.RegisterFaction), not one of Cyberbane's own
  public let affiliations: array<CName>;      // game gamedataAffiliation names mapped to this id (filled in S-01)
  public let baselineStanding: Float;
  public let courageMod: Float;
  public let dreadSens: Float;
  public let chromeAttitude: Float;           // >0 chrome scares them, <0 chrome earns respect
  public let respectWeights: array<Float>;    // index = ECBArchetype, length = CBArchetypeCount()
  public let rivalFactions: array<CName>;
  public let turf: array<CName>;              // district ids
  // The game's attitude group for a gang it never gave an affiliation: Dogtown's Scrappers are Factions.Unaffiliated
  // and only their base attitude group, "scrappers", says who they are (attitudes.tweak, Group_Scrappers).
  public let attitudeGroups: array<CName>;
  // How hard they push for their own streets, against a gang that shares them: 1 for a gang that runs its district,
  // less for one that lives in the cracks of somebody else's (the Scrappers in Barghest's Dogtown).
  public let turfHold: Float;
  // How ready they are to run a whole district, as against holding their own blocks in it: 1 for a gang that runs its
  // streets, less for one that only guards a corner (the Mox in Kabuki) or holds no streets at all (the Scavengers).
  public let turfClaim: Float;
  public let isGang: Bool;                    // tribute/hit-squad eligibility
  public let canBeBought: Bool;               // broker-peace eligibility (corps cannot)
  public let displayKey: String;
  // Built each session, never saved.
  public let code: ref<CBGangCode>;
  public let fieldsSquads: Bool = true;
  public let cars: array<TweakDBID>;
  public let paintedCars: array<TweakDBID>;
  public let loneRide: TweakDBID;
  // What its people are called, as a key (gang, clan, raffen, corporation, law, army), and the label its Hub card wears
  // when that is not "gang" in the lore's own word (Clan, Raffen). Keys, never compared as text.
  public let nounKey: CName = n"Cyberbane-Faction-NounGang";
  public let cardLabelKey: CName;
  // An add-on's faction's name ("Wraiths") and label ("the Wraiths"), as keys (API level 2); without them its
  // displayKey names it. Cyberbane's own are named by CBFactionName and CBFactionLabel.
  public let nameKey: CName;
  public let labelKey: CName;
  // A faction an add-on registered that keeps a standing with V and never sends anybody (CyberbaneAPI.RegisterFaction),
  // and whether anybody in the world is filed under it.
  public let standingOnly: Bool;
  public let hasBodies: Bool = true;

  public func SetRespect(archetype: ECBArchetype, weight: Float) -> Void {
    if ArraySize(this.respectWeights) == CBArchetypeCount() {
      this.respectWeights[EnumInt(archetype)] = weight;
    }
  }

  // Σ respect[a] * share_a, where share_a = archetype_a / Σ archetype (spec §8.4).
  public func RespectBlend(archetype: array<Float>) -> Float {
    let total = 0.0;
    let i = 0;
    while i < ArraySize(archetype) {
      total += archetype[i];
      i += 1;
    }
    if total <= 0.0 {
      return 0.0;
    }
    let blend = 0.0;
    i = 0;
    let n = ArraySize(this.respectWeights);
    while i < ArraySize(archetype) && i < n {
      blend += this.respectWeights[i] * (archetype[i] / total);
      i += 1;
    }
    return blend;
  }
}

public class CBDistrictDef {
  public let id: CName;
  public let adjacency: array<CName>;
  public let displayKey: String;
  // Nobody from outside can ever take it. Its own gangs can still lose strength.
  public let sealed: Bool;

  public func IsAdjacentTo(other: CName) -> Bool {
    return ArrayContains(this.adjacency, other);
  }
}

public class CBImplantDef {
  public let family: CName;        // cyberware family key (matched to records in S-11)
  public let score: Float;         // implantScore(item)
  public let visible: Bool;
  public let archetype: Int32;     // ECBArchetype nudge, or -1 for none
}

public class CBLookTagDef {
  public let tag: CName;           // visual tag (GetVisualTags), resolved in S-10
  public let score: Float;
  public let disguise: Float;
  public let factionTag: CName;    // n"" if none
}

public class CBLookItemDef {
  public let record: TweakDBID;    // exact item record match (takes priority over tags)
  public let score: Float;
  public let disguise: Float;
  public let factionTag: CName;
}

public class CBCustomizationDef {
  public let key: CName;           // character-customization option key (resolved in S-10)
  public let score: Float;
}

public class CBTitleDef {
  public let id: CName;            // e.g. n"T_LIVING_LEGEND"
  public let display: String;      // display name (English; localized in the Hub later)
  public let priority: Int32;      // higher wins for the auto active title
  public let hidden: Bool;         // shown as ??? until unlocked
  public let conditionKey: CName;  // an add-on's title: what it takes, as a localization key (API level 3)
  // What going by it does (Data/Titles.reds). One title is worn at a time, so these never stack with
  // each other, and every one of them only moves a number Cyberbane itself owns.
  public let effect: String;
  public let priceMod: Float;           // added to vendor prices; negative is cheaper
  public let gigBonus: Float;           // added to the share of a job's pay given as a bonus
  public let recognitionAdd: Float;     // added to the chance a stranger knows V
  public let crewDelta: Int32;          // added to the size of a crew
  public let bountyMult: Float = 1.0;
  public let tributeMult: Float = 1.0;
  public let peaceMult: Float = 1.0;
  public let crowdMult: Float = 1.0;
  public let esteemMult: Float = 1.0;   // how fast the street comes to think well of V (Model/Esteem.reds)
  public let greetMult: Float = 1.0;    // and how much of it people need before they greet V
  public let breakMult: Float = 1.0;
  public let senseMult: Float = 1.0;
  public let giveUpMult: Float = 1.0;
  public let renownMult: Float = 1.0;
  public let standingLossMult: Float = 1.0;
  public let turfMult: Float = 1.0;
  public let mercyMult: Float = 1.0;
  public let lootMult: Float = 1.0;
  public let rivalPayMult: Float = 1.0;    // a bounty on a Rival (Spawn/Loot.reds, CBPayBounty)
  public let apexPayMult: Float = 1.0;     // a bounty on an apex squad
  public let streetTaxMult: Float = 1.0;   // the crew's street tax (Model/CrewTurf.reds)
  public let warMult: Float = 1.0;         // what V's crew counts for in a gang war (Reactions/CrewWar.reds)
  public let crewWarmthMult: Float = 1.0;  // how fast the crew warms to V (Reactions/CrewHeart.reds, AddWarmth)
  public let crewGrudgeMult: Float = 1.0;  // and how much they hold against V (AddGrudge)
}

// Rival name pools (spec Appendix I). Handle-only factions leave lastNames empty.
public class CBFactionNames {
  public let faction: CName;
  public let firstNames: array<String>;
  public let lastNames: array<String>;
  // See CBRivalNameIsNew.
  public let oldFirsts: Int32;
  public let oldLasts: Int32;

  // A name as the player reads it (CBNameText), "" past the end of the list. The lists themselves stay English: that is
  // the name's identity, in the save and in the book of names used.
  public func First(i: Int32) -> String {
    if i < 0 || i >= ArraySize(this.firstNames) {
      return "";
    }
    return CBNameText(this.firstNames[i]);
  }

  public func Last(i: Int32) -> String {
    if i < 0 || i >= ArraySize(this.lastNames) {
      return "";
    }
    return CBNameText(this.lastNames[i]);
  }
}

// Epithets by Rival source (spec Appendix I). `promotion` is used on rank-up.
public class CBEpithets {
  public let survivor: array<String>;
  public let spared: array<String>;
  public let killer: array<String>;
  public let avenger: array<String>;
  public let hunter: array<String>;
  public let betrayer: array<String>;   // one of V's own crew who turned
  public let promotion: array<String>;
  public let broken: array<String>;   // a Rival after a cyberpsychotic break
}

// Rival traits and weaknesses (spec §10.5). Stat effects are applied on spawn by
// the Rival spawner (keyed by id); this holds the registry metadata.
public class CBTraitDef {
  public let id: CName;
  public let display: String;
  public let isWeakness: Bool;
}

// A deed's effect on one faction (spec §7.2.2).
public class CBDeedFactionEffect {
  public let faction: CName;
  public let standingDelta: Float;
  public let renownDelta: Float;
}

// A notable quest/gig/hustle outcome (spec §7.2.2, Appendix F). journalPath and
// the fact condition (S-02) are content-only Strings, applied when the journal
// signal detects completion.
public class CBDeedDef {
  public let id: CName;
  public let requiredState: Int32;   // 0 Succeeded, 1 Failed, 2 Any-finished
  public let journalPath: String;
  // The game's record that this happened: a quest fact, read with QuestsSystem.GetFact. Empty means nothing can fire
  // this deed yet.
  public let fact: CName;
  public let renown: Float;
  public let dread: Float;
  public let district: CName;
  public let rumor: Float;
  public let factionEffects: array<ref<CBDeedFactionEffect>>;
  public let titles: array<CName>;

  public func AddFactionEffect(faction: CName, standingDelta: Float, renownDelta: Float) -> Void {
    let e = new CBDeedFactionEffect();
    e.faction = faction;
    e.standingDelta = standingDelta;
    e.renownDelta = renownDelta;
    ArrayPush(this.factionEffects, e);
  }

  public func AddTitle(id: CName) -> Void {
    ArrayPush(this.titles, id);
  }
}

// ---- Content service ------------------------------------------------------

public class CyberbaneContent extends ScriptableService {
  private let m_factions: array<ref<CBFactionProfile>>;
  private let m_districts: array<ref<CBDistrictDef>>;
  private let m_implants: array<ref<CBImplantDef>>;
  private let m_lookTags: array<ref<CBLookTagDef>>;
  private let m_lookItems: array<ref<CBLookItemDef>>;
  private let m_customizations: array<ref<CBCustomizationDef>>;
  private let m_titles: array<ref<CBTitleDef>>;
  private let m_factionNames: array<ref<CBFactionNames>>;
  private let m_epithets: ref<CBEpithets>;
  private let m_traits: array<ref<CBTraitDef>>;
  private let m_deeds: array<ref<CBDeedDef>>;
  private let m_built: Bool;

  public static func Get() -> ref<CyberbaneContent> {
    // The service container is null during world transitions (sleep, fast travel, Skip Time,
    // braindance entry). Calling GetService on a null container reads a null context and crashes
    // - this is what took down the slow tick after a transition. Bail out until it is back.
    let container = GameInstance.GetScriptableServiceContainer();
    if !IsDefined(container) {
      return null;
    }
    let c = container.GetService(n"CyberbaneContent") as CyberbaneContent;
    if IsDefined(c) {
      c.EnsureBuilt();
    }
    return c;
  }

  private func EnsureBuilt() -> Void {
    if this.m_built {
      return;
    }
    this.m_built = true;   // set first so re-entrant Add* calls don't loop
    CBSeedFactions(this);
    CBSeedFactionProfiles(this);   // codes, cars, who fields people
    CBSeedDistricts(this);
    CBSeedImplants(this);
    CBSeedLooks(this);
    CBSeedTitles(this);
    CBSeedNames(this);
    CBSeedTraits(this);
    CBSeedDeeds(this);
    CBLog.Info(n"Model", s"Content built: \(ArraySize(this.m_factions)) factions, \(ArraySize(this.m_districts)) districts, \(ArraySize(this.m_implants)) implants, \(ArraySize(this.m_lookTags)) look tags, \(ArraySize(this.m_titles)) titles, \(ArraySize(this.m_factionNames)) name pools, \(ArraySize(this.m_traits)) traits.");
  }

  // ---- Factions -----------------------------------------------------------
  public func AddFaction(profile: ref<CBFactionProfile>) -> Void {
    if !IsDefined(profile) {
      return;
    }
    if ArraySize(profile.respectWeights) != CBArchetypeCount() {
      ArrayResize(profile.respectWeights, CBArchetypeCount());
    }
    ArrayPush(this.m_factions, profile);
  }

  public func GetFaction(id: CName) -> ref<CBFactionProfile> {
    for f in this.m_factions {
      if Equals(f.id, id) {
        return f;
      }
    }
    return null;
  }

  public func GetFactions() -> array<ref<CBFactionProfile>> {
    return this.m_factions;
  }

  // Maps a game affiliation record name to a Cyberbane faction id (n"" if none).
  public func FactionForAffiliation(affiliation: CName) -> CName {
    for f in this.m_factions {
      if ArrayContains(f.affiliations, affiliation) {
        return f.id;
      }
    }
    return n"";
  }

  // A gang known only by its attitude group, n"" if none.
  public func FactionForAttitude(group: CName) -> CName {
    if !IsNameValid(group) {
      return n"";
    }
    for f in this.m_factions {
      if ArrayContains(f.attitudeGroups, group) {
        return f.id;
      }
    }
    return n"";
  }

  // ---- Districts ----------------------------------------------------------
  public func AddDistrict(def: ref<CBDistrictDef>) -> Void {
    if IsDefined(def) {
      ArrayPush(this.m_districts, def);
    }
  }

  public func GetDistrict(id: CName) -> ref<CBDistrictDef> {
    for d in this.m_districts {
      if Equals(d.id, id) {
        return d;
      }
    }
    return null;
  }

  public func GetDistricts() -> array<ref<CBDistrictDef>> {
    return this.m_districts;
  }

  // ---- Implants (spec Appendix D) -----------------------------------------
  public func AddImplant(def: ref<CBImplantDef>) -> Void {
    if IsDefined(def) {
      ArrayPush(this.m_implants, def);
    }
  }

  // Score + visibility for a cyberware family; returns the default row (family n"")
  // when no specific match exists.
  public func GetImplant(family: CName) -> ref<CBImplantDef> {
    let fallback: ref<CBImplantDef>;
    for d in this.m_implants {
      if Equals(d.family, family) {
        return d;
      }
      if Equals(d.family, n"") {
        fallback = d;
      }
    }
    return fallback;
  }

  // ---- Looks (spec Appendix E) --------------------------------------------
  public func AddLookTag(def: ref<CBLookTagDef>) -> Void {
    if IsDefined(def) {
      ArrayPush(this.m_lookTags, def);
    }
  }

  public func AddLookItem(def: ref<CBLookItemDef>) -> Void {
    if IsDefined(def) {
      ArrayPush(this.m_lookItems, def);
    }
  }

  public func GetLookTag(tag: CName) -> ref<CBLookTagDef> {
    for d in this.m_lookTags {
      if Equals(d.tag, tag) {
        return d;
      }
    }
    return null;
  }

  public func GetLookItem(record: TweakDBID) -> ref<CBLookItemDef> {
    for d in this.m_lookItems {
      if d.record == record {
        return d;
      }
    }
    return null;
  }

  public func GetLookTags() -> array<ref<CBLookTagDef>> {
    return this.m_lookTags;
  }

  // ---- Customization (spec Appendix E) ------------------------------------
  public func AddCustomization(def: ref<CBCustomizationDef>) -> Void {
    if IsDefined(def) {
      ArrayPush(this.m_customizations, def);
    }
  }

  public func GetCustomization(key: CName) -> ref<CBCustomizationDef> {
    for d in this.m_customizations {
      if Equals(d.key, key) {
        return d;
      }
    }
    return null;
  }

  // ---- Titles (spec Appendix G) -------------------------------------------
  // One title per id: content outlives a session, so a title registered again at each session's start is kept once.
  public func AddTitle(def: ref<CBTitleDef>) -> Void {
    if !IsDefined(def) {
      return;
    }
    for t in this.m_titles {
      if IsDefined(t) && Equals(t.id, def.id) {
        return;
      }
    }
    ArrayPush(this.m_titles, def);
  }

  public func GetTitle(id: CName) -> ref<CBTitleDef> {
    for d in this.m_titles {
      if Equals(d.id, id) {
        return d;
      }
    }
    return null;
  }

  public func GetTitles() -> array<ref<CBTitleDef>> {
    return this.m_titles;
  }

  // ---- Rival names & epithets (spec Appendix I) ---------------------------
  // A faction that has a list already (an add-on's names for one of Cyberbane's gangs) gets the new names on the end of
  // it, each once: only the first list for a faction is ever read, so a second one was never used. The order stays, so
  // every Rival keeps the name they have.
  public func AddFactionNames(def: ref<CBFactionNames>) -> Void {
    if !IsDefined(def) {
      return;
    }
    let pool = this.GetFactionNames(def.faction);
    if !IsDefined(pool) {
      ArrayPush(this.m_factionNames, def);
      return;
    }
    for first in def.firstNames {
      if !ArrayContains(pool.firstNames, first) {
        ArrayPush(pool.firstNames, first);
      }
    }
    for last in def.lastNames {
      if !ArrayContains(pool.lastNames, last) {
        ArrayPush(pool.lastNames, last);
      }
    }
  }

  public func MarkOldNames(faction: CName, firsts: Int32, lasts: Int32) -> Void {
    let pool = this.GetFactionNames(faction);
    if IsDefined(pool) {
      pool.oldFirsts = firsts;
      pool.oldLasts = lasts;
    }
  }

  public func GetFactionNames(faction: CName) -> ref<CBFactionNames> {
    for d in this.m_factionNames {
      if Equals(d.faction, faction) {
        return d;
      }
    }
    return null;
  }

  public func SetEpithets(e: ref<CBEpithets>) -> Void {
    this.m_epithets = e;
  }

  public func GetEpithets() -> ref<CBEpithets> {
    return this.m_epithets;
  }

  // ---- Rival traits (spec §10.5) ------------------------------------------
  public func AddTrait(def: ref<CBTraitDef>) -> Void {
    if IsDefined(def) {
      ArrayPush(this.m_traits, def);
    }
  }

  public func GetTrait(id: CName) -> ref<CBTraitDef> {
    for d in this.m_traits {
      if Equals(d.id, id) {
        return d;
      }
    }
    return null;
  }

  public func GetTraits() -> array<ref<CBTraitDef>> {
    return this.m_traits;
  }

  // ---- Deeds (spec Appendix F) --------------------------------------------
  public func AddDeed(def: ref<CBDeedDef>) -> Void {
    if IsDefined(def) {
      ArrayPush(this.m_deeds, def);
    }
  }

  public func GetDeed(id: CName) -> ref<CBDeedDef> {
    for d in this.m_deeds {
      if Equals(d.id, id) {
        return d;
      }
    }
    return null;
  }

  public func GetDeeds() -> array<ref<CBDeedDef>> {
    return this.m_deeds;
  }
}

// ---- Construction helpers (used by the seed files) ------------------------

public func CBMakeFaction(
    id: CName,
    baseline: Float,
    courage: Float,
    dreadSens: Float,
    chromeAttitude: Float,
    isGang: Bool,
    canBeBought: Bool,
    displayKey: String) -> ref<CBFactionProfile> {
  let f = new CBFactionProfile();
  f.id = id;
  f.baselineStanding = baseline;
  f.courageMod = courage;
  f.dreadSens = dreadSens;
  f.chromeAttitude = chromeAttitude;
  f.isGang = isGang;
  f.canBeBought = canBeBought;
  f.displayKey = displayKey;
  f.turfHold = 1.0;
  f.turfClaim = 1.0;
  ArrayResize(f.respectWeights, CBArchetypeCount());
  return f;
}

public func CBMakeDistrict(id: CName, displayKey: String) -> ref<CBDistrictDef> {
  let d = new CBDistrictDef();
  d.id = id;
  d.displayKey = displayKey;
  return d;
}

public func CBMakeImplant(family: CName, score: Float, visible: Bool, archetype: Int32) -> ref<CBImplantDef> {
  let d = new CBImplantDef();
  d.family = family;
  d.score = score;
  d.visible = visible;
  d.archetype = archetype;
  return d;
}

public func CBMakeLookTag(tag: CName, score: Float, disguise: Float, factionTag: CName) -> ref<CBLookTagDef> {
  let d = new CBLookTagDef();
  d.tag = tag;
  d.score = score;
  d.disguise = disguise;
  d.factionTag = factionTag;
  return d;
}

public func CBMakeCustomization(key: CName, score: Float) -> ref<CBCustomizationDef> {
  let d = new CBCustomizationDef();
  d.key = key;
  d.score = score;
  return d;
}

public func CBMakeTitle(id: CName, display: String, priority: Int32, hidden: Bool) -> ref<CBTitleDef> {
  let d = new CBTitleDef();
  d.id = id;
  d.display = display;
  d.priority = priority;
  d.hidden = hidden;
  return d;
}

public func CBMakeFactionNames(faction: CName, firstNames: array<String>, lastNames: array<String>) -> ref<CBFactionNames> {
  let d = new CBFactionNames();
  d.faction = faction;
  d.firstNames = firstNames;
  d.lastNames = lastNames;
  return d;
}

// Handle-only factions (Maelstrom, Animals, Scavengers, Wraiths): no surnames.
public func CBMakeHandleNames(faction: CName, handles: array<String>) -> ref<CBFactionNames> {
  let d = new CBFactionNames();
  d.faction = faction;
  d.firstNames = handles;
  return d;
}

public func CBMakeTrait(id: CName, display: String, isWeakness: Bool) -> ref<CBTraitDef> {
  let d = new CBTraitDef();
  d.id = id;
  d.display = display;
  d.isWeakness = isWeakness;
  return d;
}

public func CBMakeDeed(id: CName, requiredState: Int32, renown: Float, dread: Float, district: CName, rumor: Float) -> ref<CBDeedDef> {
  let d = new CBDeedDef();
  d.id = id;
  d.requiredState = requiredState;
  d.renown = renown;
  d.dread = dread;
  d.district = district;
  d.rumor = rumor;
  return d;
}
