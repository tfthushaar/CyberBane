// Cyberbane - Turf wars
//
// Gang strength per district, moved by gangs fighting each other and by what V does to them. A district changes hands
// when another gang gets strong enough there.

public func CBTurfWarsOn() -> Bool {
  let rt = CyberbaneRuntime.Get();
  if !IsDefined(rt) || !rt.IsEnabled() {
    return false;
  }
  return !rt.HasSettings() || rt.GetSettings().turfWars;
}

// ---- Strength ---------------------------------------------------------------------------------

// How strong this gang is right now, 0..100, with what it has rebuilt since it was last hurt.
// Read-only: rebuilding is worked out from the time, never written back here.
public func CBGangStrength(sys: ref<CyberbaneSystem>, faction: CName) -> Float {
  if !IsDefined(sys) || Equals(faction, n"") || !CBTurfWarsOn() {
    return 100.0;
  }
  // V's crew is as strong as it counts for on the street (Model/CrewTurf.reds), never a gang's record.
  if CBIsCrewTurf(faction) {
    return CBCrewWeight(sys.GetGameInstance());
  }
  let svc = sys.GetPlayService();
  if !IsDefined(svc) {
    return 100.0;
  }
  let p = svc.FindGangPower(sys.GetPlaythroughId(), faction);
  if !IsDefined(p) {
    return 100.0;
  }
  let now = CBGameSeconds(sys.GetGameInstance());
  // Written later in this playthrough than this save has reached: an older save is loaded. Not
  // this save's history, so it does not count against them.
  if p.at > now + CBConfig.SecondsPerHour() {
    return 100.0;
  }
  let days = MaxF(0.0, now - p.at) / CBConfig.SecondsPerDay();
  let s = ClampF(p.strength + days * CBConfig.GangRecoverPerDay(), CBConfig.GangStrengthFloor(), 100.0);
  // Broken by V's crew: it stays broken for weeks (Reactions/GangWar.reds).
  return CBGangBrokenByCrew(sys.GetGameInstance(), faction) ? MinF(s, CBConfig.GangBrokenStrength() - 1.0) : s;
}

// Which band it is in: 0 broken, 1 bleeding, 2 hurting, 3 strong. Code asks this; only the player reads the word (a
// comparison with the word would stop working the moment the word was translated).
public func CBGangStrengthBand(strength: Float) -> Int32 {
  if strength < CBConfig.GangBrokenStrength() {
    return 0;
  }
  if strength < CBConfig.GangBleedingStrength() {
    return 1;
  }
  if strength < 85.0 {
    return 2;
  }
  return 3;
}

// One word for it, for the Hub and the texts.
public func CBGangStrengthWord(strength: Float) -> String {
  let band = CBGangStrengthBand(strength);
  if band == 0 {
    return CBT(n"Cyberbane-Territory-Broken");
  }
  if band == 1 {
    return CBT(n"Cyberbane-Territory-Bleeding");
  }
  if band == 2 {
    return CBT(n"Cyberbane-Territory-Hurting");
  }
  return CBT(n"Cyberbane-Territory-Strong");
}

// V has cost this gang something. `crewGround`: V did it in person, so V's crew gets a hold where it landed.
public func CBWeakenGang(sys: ref<CyberbaneSystem>, game: GameInstance, faction: CName, amount: Float, opt at: CName,
                         opt crewGround: Bool) -> Void {
  if !IsDefined(sys) || Equals(faction, n"") || amount <= 0.0 || !CBTurfWarsOn()
     || !CBGangHoldsTurf(sys, faction) {
    return;
  }
  let svc = sys.GetPlayService();
  let pid = sys.GetPlaythroughId();
  if !IsDefined(svc) || !IsNameValid(pid) {
    return;
  }
  let before = CBGangStrength(sys, faction);
  let dealt = amount * sys.WornPerk().turfMult;
  let after = MaxF(CBConfig.GangStrengthFloor(), before - dealt);
  svc.NoteGangPower(pid, faction, after, CBGameSeconds(game));
  CBTurfNoteLocalLoss(sys, game, faction, dealt, at, crewGround);
  // Said once, as they cross: the street notices a gang thinning out before the map does.
  if !CBMessagesOn() {
    return;
  }
  let label = CBFactionLabel(faction);
  if StrLen(label) == 0 {
    return;
  }
  let cap = CBCapFirst(label);
  if before >= CBConfig.GangBrokenStrength() && after < CBConfig.GangBrokenStrength() {
    CBHearsayFromStreet(game, CBTf(n"Cyberbane-Territory-AreBrokenHalfTheirCornersAre", [s"\(cap)"]), n"");
  } else {
    if before >= CBConfig.GangBleedingStrength() && after < CBConfig.GangBleedingStrength() {
      CBHearsayFromStreet(game, CBTf(n"Cyberbane-Territory-AreBleedingTheirCornersHaveBeen", [s"\(cap)"]), n"");
    }
  }
}

// What one of their people going down costs a gang. Somebody knocked out is out of the fight
// too, just not for good.
public func CBGangLossForKill(victimClass: Int32, lethal: Bool) -> Float {
  let loss = CBConfig.GangLossMember();
  if victimClass == EnumInt(ECBVictimClass.Officer) || victimClass == EnumInt(ECBVictimClass.Elite) {
    loss = CBConfig.GangLossOfficer();
  } else {
    if victimClass == EnumInt(ECBVictimClass.Boss) {
      loss = CBConfig.GangLossBoss();
    }
  }
  return lethal ? loss : loss * 0.5;
}

// Does this gang hold turf at all? Corps, the law and anybody without streets of their own are not
// part of the war over them.
public func CBGangHoldsTurf(sys: ref<CyberbaneSystem>, faction: CName) -> Bool {
  if !IsDefined(sys) {
    return false;
  }
  let content = sys.GetContent();
  if !IsDefined(content) {
    return false;
  }
  let prof = content.GetFaction(faction);
  return IsDefined(prof) && prof.isGang && ArraySize(prof.turf) > 0;
}

// ---- Control ----------------------------------------------------------------------------------

// A gang's own drift in one district on one day, 0..1. The same answer for everybody on the same
// day, so nothing about it has to be stored.
func CBTurfWobbleAt(day: Int32, district: Int32, gang: Int32) -> Float {
  return Cast<Float>(CBHashIndex(day * 131 + district * 17 + gang * 3, 29, 1000)) / 1000.0;
}

// The drift, eased from one day's into the next over the course of the day.
func CBTurfWobble(game: GameInstance, district: Int32, gang: Int32) -> Float {
  let day = CBGameDay(game);
  let t = ClampF(CBGameHourOfDay(game) / 24.0, 0.0, 1.0);
  let a = CBTurfWobbleAt(day, district, gang);
  let b = CBTurfWobbleAt(day + 1, district, gang);
  let w = a + (b - a) * t;
  return 1.0 + CBConfig.TurfDrift() * (w - 0.5) * 2.0;
}

// Who is fighting over this district, and how hard each of them pushes. `ids` and `weights` come
// back in step; shares are each weight over their sum.
public func CBTurfContenders(sys: ref<CyberbaneSystem>, game: GameInstance, district: CName,
                             out ids: array<CName>, out weights: array<Float>) -> Void {
  ArrayClear(ids);
  ArrayClear(weights);
  if !IsDefined(sys) || Equals(district, n"") {
    return;
  }
  let content = sys.GetContent();
  if !IsDefined(content) {
    return;
  }
  let dIdx = CBDistrictIndex(district);
  // Somebody from outside holding it makes the home gangs the ones trying to get in.
  let held = n"";
  if CBTurfWarsOn() {
    let book = CBTurfBook.Get(game);
    if IsDefined(book) {
      held = book.Holder(dIdx);
    }
  }
  let heldProf = NotEquals(held, n"") ? content.GetFaction(held) : null;
  let def = content.GetDistrict(district);
  let sealed = IsDefined(def) && def.sealed;
  // V's crew holding it is outsiders holding it too: the home gangs are the ones fighting their way back in.
  let invaded = !sealed && ((IsDefined(heldProf) && !ArrayContains(heldProf.turf, district)) || CBIsCrewTurf(held));
  let factions = content.GetFactions();
  let weakestNative = 100.0;
  let natives: array<CName>;
  let i = 0;
  while i < ArraySize(factions) {
    let prof = factions[i];
    if IsDefined(prof) && prof.isGang {
      if ArrayContains(prof.turf, district) {
        let s = CBGangStrengthIn(sys, prof.id, district);
        ArrayPush(ids, prof.id);
        ArrayPush(weights, s * s * MaxF(prof.turfHold, 0.0) * CBTurfWobble(game, dIdx, i) * (invaded ? CBConfig.TurfLostGroundMult() : 1.0));
        ArrayPush(natives, prof.id);
        weakestNative = MinF(weakestNative, s);
      } else {
        if invaded && Equals(prof.id, held) {
          let sh = CBGangStrengthIn(sys, prof.id, district);
          ArrayPush(ids, prof.id);
          ArrayPush(weights, sh * sh * CBTurfWobble(game, dIdx, i));
        }
      }
    }
    i += 1;
  }
  // V's crew, where it has a hold on the streets (Model/CrewTurf.reds): its weight there, by its foothold, squared as
  // every gang's strength is. Only where some gang has streets, and never behind a wall.
  if ArraySize(natives) > 0 && !sealed {
    let crewPush = CBCrewTurfWeight(sys, game, district, dIdx);
    if crewPush > 0.0 {
      ArrayPush(ids, CBCrewTurfId());
      ArrayPush(weights, crewPush);
    }
  }
  if ArraySize(natives) == 0 || !CBTurfWarsOn() || weakestNative >= CBConfig.TurfOpenStrength()
     || !IsDefined(def) || sealed {
    return;
  }
  // Weak natives leave the streets open, but not the part V's crew already stands on.
  // As far as the crew could take them itself: a small crew's foothold shut every neighbour out of streets it could never hold.
  let crewCould = ClampF(CBCrewTurfWeight(sys, game, district, dIdx) / MaxF(weakestNative * weakestNative, 1.0), 0.0, 1.0);
  let crewFoot = CBCrewWeight(game) > 0.0 && CBCrewTurfOn() ? CBCrewFoothold(game, district) * crewCould : 0.0;
  let openness = (1.0 - weakestNative / CBConfig.TurfOpenStrength()) * (1.0 - crewFoot);
  let j = 0;
  while j < ArraySize(factions) {
    let g = factions[j];
    if IsDefined(g) && g.isGang && !ArrayContains(ids, g.id) && CBTurfNextDoor(g, def)
       && CBTurfAtWarWithAny(content, g.id, natives) {
      let sg = CBGangStrength(sys, g.id);
      if sg > weakestNative {
        ArrayPush(ids, g.id);
        ArrayPush(weights, sg * sg * CBConfig.TurfInvaderWeight() * openness * CBTurfWobble(game, dIdx, j));
      }
    }
    j += 1;
  }
}

func CBTurfNextDoor(g: ref<CBFactionProfile>, def: ref<CBDistrictDef>) -> Bool {
  for d in g.turf {
    if def.IsAdjacentTo(d) {
      return true;
    }
  }
  return false;
}

func CBTurfAtWarWithAny(content: ref<CyberbaneContent>, gang: CName, others: array<CName>) -> Bool {
  for o in others {
    if CBGangsAreRivals(content, gang, o) || CBGangsAreRivals(content, o, gang) {
      return true;
    }
  }
  return false;
}

// Shares of a district, in step with `ids`. Empty when no gang has streets there.
public func CBTurfShares(sys: ref<CyberbaneSystem>, game: GameInstance, district: CName,
                         out ids: array<CName>, out shares: array<Float>) -> Void {
  // Held by somebody fixed an add-on named (API level 6): all of it theirs, and nobody can take it.
  let fixed = CBApiFixedHolder(game, district);
  if IsNameValid(fixed) {
    ArrayClear(ids);
    ArrayClear(shares);
    ArrayPush(ids, fixed);
    ArrayPush(shares, 1.0);
    CBTurfSharedWithCrew(game, district, fixed, ids, shares);
    return;
  }
  let weights: array<Float>;
  CBTurfContenders(sys, game, district, ids, weights);
  ArrayClear(shares);
  let total = 0.0;
  for w in weights {
    total += w;
  }
  let k = 0;
  while k < ArraySize(weights) {
    ArrayPush(shares, total > 0.0 ? weights[k] / total : 1.0 / Cast<Float>(ArraySize(weights)));
    k += 1;
  }
  CBTurfSharedWithCrew(game, district, n"", ids, shares);
}

// A district a gang shares with V's crew is split as the two agreed, whatever else pushes there (Model/Pacts.reds).
func CBTurfSharedWithCrew(game: GameInstance, district: CName, fixed: CName, out ids: array<CName>, out shares: array<Float>) -> Void {
  let newIds: array<CName>;
  let newShares: array<Float>;
  if CBPactSplit(game, district, fixed, ids, shares, newIds, newShares) {
    ids = newIds;
    shares = newShares;
  }
}

// Each share by its gang's claim to run the district (turfClaim), in step with `ids`: who holds it and who can take it.
func CBTurfClaims(sys: ref<CyberbaneSystem>, ids: array<CName>, shares: array<Float>) -> array<Float> {
  let out: array<Float>;
  let content = IsDefined(sys) ? sys.GetContent() : null;
  let k = 0;
  while k < ArraySize(ids) && k < ArraySize(shares) {
    let prof = IsDefined(content) ? content.GetFaction(ids[k]) : null;
    ArrayPush(out, shares[k] * (IsDefined(prof) ? ClampF(prof.turfClaim, 0.0, 1.0) : 1.0));
    k += 1;
  }
  return out;
}

// Who holds the district: the largest claim. n"" when no gang has streets there.
public func CBTurfHolder(sys: ref<CyberbaneSystem>, game: GameInstance, district: CName) -> CName {
  let fixed = CBApiFixedHolder(game, district);
  if IsNameValid(fixed) {
    return fixed;
  }
  let book = CBTurfWarsOn() ? CBTurfBook.Get(game) : null;
  if IsDefined(book) {
    let written = book.Holder(CBDistrictIndex(district));
    if NotEquals(written, n"") {
      return written;
    }
  }
  let ids: array<CName>;
  let shares: array<Float>;
  CBTurfShares(sys, game, district, ids, shares);
  let claims = CBTurfClaims(sys, ids, shares);
  return CBTurfLeader(ids, claims);
}

func CBTurfLeader(ids: array<CName>, shares: array<Float>) -> CName {
  let best = n"";
  let bestShare = -1.0;
  let k = 0;
  while k < ArraySize(ids) {
    if shares[k] > bestShare {
      best = ids[k];
      bestShare = shares[k];
    }
    k += 1;
  }
  return best;
}

func CBTurfShareOf(ids: array<CName>, shares: array<Float>, gang: CName) -> Float {
  let k = 0;
  while k < ArraySize(ids) {
    if Equals(ids[k], gang) {
      return shares[k];
    }
    k += 1;
  }
  return 0.0;
}

// How strong a gang is on these particular streets. City-wide strength, less what V has done here.
public func CBGangStrengthIn(sys: ref<CyberbaneSystem>, faction: CName, district: CName) -> Float {
  let s = CBGangStrength(sys, faction);
  if !IsDefined(sys) || !CBTurfWarsOn() {
    return s;
  }
  let game = sys.GetGameInstance();
  let book = CBTurfBook.Get(game);
  if !IsDefined(book) {
    return s;
  }
  return MaxF(CBConfig.GangStrengthFloor(), s - book.LocalLoss(district, faction, CBGameSeconds(game)));
}

// Hurting a gang on its own streets hurts it there twice: once everywhere, once on that block.
func CBTurfNoteLocalLoss(sys: ref<CyberbaneSystem>, game: GameInstance, faction: CName, amount: Float, opt at: CName,
                         opt crewGround: Bool) -> Void {
  let book = CBTurfBook.Get(game);
  let content = sys.GetContent();
  let here = NotEquals(at, n"") ? at : CBEventDistrict(sys, game);
  let index = CBDistrictIndex(here);
  if !IsDefined(book) || !IsDefined(content) || index < 0 {
    return;
  }
  let prof = content.GetFaction(faction);
  if IsDefined(prof) && (ArrayContains(prof.turf, here) || Equals(book.Holder(index), faction)) {
    book.AddLocalLoss(here, faction, amount * CBConfig.TurfLocalShare(), CBGameSeconds(game));
    // Streets V clears are streets V's crew can stand on. Before this only crew wars gave a hold, so a district V
    // emptied by hand went to whichever neighbour moved in.
    if crewGround && CBCrewWeight(game) > 0.0 {
      CBCrewTurfRaise(sys, game, here, amount * CBConfig.CrewFootPerLoss());
    }
  }
}

// Has this gang lost the district V is standing in?
public func CBTurfLostGround(sys: ref<CyberbaneSystem>, faction: CName) -> Bool {
  if !IsDefined(sys) || Equals(faction, n"") || !CBTurfWarsOn() {
    return false;
  }
  let book = CBTurfBook.Get(sys.GetGameInstance());
  let index = CBDistrictIndex(sys.GetCurrentDistrict());
  return IsDefined(book) && index >= 0 && Equals(book.From(index), faction)
      && NotEquals(book.Holder(index), faction);
}

// What the HUD says about the district V is in, or "" if nobody runs it.
public func CBTurfHudWord(sys: ref<CyberbaneSystem>, game: GameInstance, district: CName) -> String {
  if !IsDefined(sys) || !CBTurfWarsOn() {
    return "";
  }
  let book = CBTurfBook.Get(game);
  let index = CBDistrictIndex(district);
  if !IsDefined(book) || index < 0 {
    return "";
  }
  if NotEquals(book.Challenger(index), n"") {
    return CBT(n"Cyberbane-Territory-CONTESTED");
  }
  let holder = CBBarFactionLabel(book.Holder(index));
  return StrLen(holder) > 0 ? CBTf(n"Cyberbane-Territory-HELDBY", [holder]) : "";
}

public func CBTurfGangsIn(sys: ref<CyberbaneSystem>, game: GameInstance, district: CName) -> array<CName> {
  let out: array<CName>;
  let ids: array<CName>;
  let shares: array<Float>;
  CBTurfShares(sys, game, district, ids, shares);
  let k = 0;
  while k < ArraySize(ids) {
    if shares[k] >= CBConfig.TurfPresenceShare() {
      ArrayPush(out, ids[k]);
    }
    k += 1;
  }
  return out;
}

// Work out who is on their own streets where V is standing, for every reader to share
// (CBTurfGangsHere). From the district sample on the fast tick, and after a district changes hands.
public func CBRefreshTurfHere(sys: ref<CyberbaneSystem>, game: GameInstance) -> Void {
  if !IsDefined(sys) {
    return;
  }
  let district = sys.GetCurrentDistrict();
  let gangs: array<CName>;
  if CBTurfWarsOn() && NotEquals(district, n"") {
    gangs = CBTurfGangsIn(sys, game, district);
  }
  sys.SetTurfHere(district, gangs);
}

// ---- Districts changing hands -------------------------------------------------------------------

// Slow tick: has any district changed hands? The first look of a session only learns who holds
// what, so loading a save never announces anything.
public func CBTurfTick(sys: ref<CyberbaneSystem>, game: GameInstance) -> Void {
  if !IsDefined(sys) || !sys.HasContent() || !CBTurfWarsOn() {
    return;
  }
  let book = CBTurfBook.Get(game);
  if !IsDefined(book) {
    return;
  }
  let now = CBGameSeconds(game);
  let i = 0;
  while i < CBDistrictCount() {
    CBTurfTickDistrict(sys, game, book, i, now);
    i += 1;
  }
  CBRefreshTurfHere(sys, game);
}

// A district only changes hands when somebody has been clearly on top of the holder for a while, so
// a bad day or the daily drift cannot do it, and once it has happened it stays happened.
func CBTurfTickDistrict(sys: ref<CyberbaneSystem>, game: GameInstance, book: ref<CBTurfBook>, i: Int32, now: Float) -> Void {
  let district = CBDistrictAt(i);
  // An add-on's fixed holder (API level 6) holds the district for as long as the add-on says, and the hold is the
  // add-on's alone: it never goes into the saved book. Written there, a corporation stayed City Center's holder in the
  // save after Corpo's hold had gone (the Streets page then said nobody held it), and a hold meant for a session took a
  // district from the gang the book had.
  if IsNameValid(CBApiFixedHolder(game, district)) {
    return;
  }
  // Shared with V's crew: the friend runs it for both while the deal stands, and whoever comes for it comes through the
  // deal's own calls for help (Model/Pacts.reds).
  if CBPactKeepsDistrict(game, district, now) {
    return;
  }
  let content = sys.GetContent();
  let ids: array<CName>;
  let shares: array<Float>;
  CBTurfShares(sys, game, district, ids, shares);
  let held = book.Holder(i);
  // The book names somebody who is neither a gang nor V's crew: only an add-on's fixed holder written in before that
  // rule (a corporation on City Center) gets there. The district goes back to whoever leads it now, or to nobody, as if it
  // had never changed hands.
  if NotEquals(held, n"") && !CBIsCrewTurf(held) && IsDefined(content) {
    let hp = content.GetFaction(held);
    if !IsDefined(hp) || !hp.isGang {
      let back = n"";
      if ArraySize(ids) > 0 {
        let backClaims = CBTurfClaims(sys, ids, shares);
        back = CBTurfLeader(ids, backClaims);
      }
      book.Restore(i, back, now);
      let backName = "nobody";
      if IsNameValid(back) {
        backName = NameToString(back);
      }
      CBLog.Info(n"Turf", s"\(NameToString(district)) was written down as held by \(NameToString(held)), who has no streets there; it goes back to \(backName).");
      return;
    }
  }
  if ArraySize(ids) == 0 {
    return;
  }
  // By claim: a gang that guards a corner leads the district only once those who run it are bled white.
  let claims = CBTurfClaims(sys, ids, shares);
  let leader = CBTurfLeader(ids, claims);
  // Being taken together with a friend: what V's crew wins there is for the friend to run, never taken off them.
  if CBIsCrewTurf(leader) {
    let friend = CBPactRunsIt(game, district);
    if IsNameValid(friend) {
      leader = friend;
    }
  }
  if Equals(held, n"") {
    book.StartHolding(i, leader, now);
    return;
  }
  let def = IsDefined(content) ? content.GetDistrict(district) : null;
  let heldProf = IsDefined(content) ? content.GetFaction(held) : null;
  if IsDefined(def) && def.sealed && (!IsDefined(heldProf) || !ArrayContains(heldProf.turf, district)) {
    book.Restore(i, leader, now);
    return;
  }
  if Equals(leader, held)
     || CBTurfShareOf(ids, claims, leader) < CBTurfShareOf(ids, claims, held) * CBConfig.TurfFlipMargin() {
    book.ClearChallenge(i);
  } else {
    if NotEquals(book.Challenger(i), leader) {
      book.Challenge(i, leader, now);
    } else {
      if (now - book.ChallengeAt(i)) >= CBConfig.TurfFlipHours() * CBConfig.SecondsPerHour() {
        // Taking it back only when it was taken from them: two gangs that both call it home can trade it
        // without either having held it before.
        let tookBack = Equals(book.From(i), leader);
        book.Flip(i, leader, held, now);
        CBTurfChangedHands(sys, game, district, leader, held, tookBack);
        return;
      }
    }
  }
  CBTurfCounterattack(sys, game, book, i, district, now);
}

// The gang that lost a district does not forget it. Once it has rebuilt it comes back at the holder, a few days apart,
// and enough of that is how a district is won back with nobody's help.
func CBTurfCounterattack(sys: ref<CyberbaneSystem>, game: GameInstance, book: ref<CBTurfBook>, i: Int32,
                         district: CName, now: Float) -> Void {
  let old = book.From(i);
  let holder = book.Holder(i);
  // The crew's streets are tested by grudge and numbers, not only by whoever held them before (CBCrewCounterGang).
  if CBIsCrewTurf(holder) {
    old = CBCrewCounterGang(sys, game, district, old, now);
  }
  if Equals(old, n"") || Equals(holder, n"") || Equals(old, holder) {
    return;
  }
  let gap = CBConfig.TurfPushGapDays() * CBConfig.SecondsPerDay();
  if (now - book.Since(i)) < gap || (book.PushAt(i) > 0.0 && (now - book.PushAt(i)) < gap) {
    return;
  }
  if CBIsCrewTurf(holder) {
    if RandF() >= CBConfig.TurfPushChance() * (CBCrewGrudgeOf(game, old, now) ? 2.0 : 1.0) {
      return;
    }
  } else {
    if CBGangStrength(sys, old) < CBConfig.TurfPushMinStrength() || RandF() >= CBConfig.TurfPushChance() {
      return;
    }
  }
  book.SetPushAt(i, now);
  // On the crew's corners: told ahead with a place and an hour, so V can be there; the ground is lost only if nobody
  // holds it (Reactions/CrewLife.reds).
  if CBIsCrewTurf(holder) && CBCrewCounterattackTold(sys, game, district, old) {
    CBFileLog(sys, n"TurfPush", now, district, old, 0.0);
    return;
  }
  book.AddLocalLoss(district, holder, CBConfig.TurfPushDamage(), now);
  CBFileLog(sys, n"TurfPush", now, district, old, 0.0);
  CBLog.Info(n"Model", s"\(NameToString(old)) hit back at \(NameToString(holder)) in \(NameToString(district)).");
  let place = CBDistrictLabel(district);
  let o = CBFactionLabel(old);
  let h = CBFactionLabel(holder);
  if CBMessagesOn() && StrLen(place) > 0 && StrLen(o) > 0 && StrLen(h) > 0 {
    CBHearsayFromDistrict(game, district, CBTf(n"Cyberbane-Territory-HitInLastNightTheyWant", [s"\(CBCapFirst(o))", s"\(h)", s"\(place)"]), n"");
    // On the crew's own corners: the crew tells V, in its group chat.
    if CBIsCrewTurf(holder) {
      CBCrewText(sys, game, null, CBTf(n"Cyberbane-CrewTurf-HitOurCorners", [CBCapFirst(o), place]));
    }
  }
}

// Who comes back at the crew's corners (F3): a gang the crew beat that holds a grudge, or the one that lost these
// streets, whichever has the people to do it; never one already at war with the crew, whose nights carry it instead.
// n"" for nobody.
func CBCrewCounterGang(sys: ref<CyberbaneSystem>, game: GameInstance, district: CName, lostIt: CName, now: Float) -> CName {
  let wb = CBWarBook.Get(game);
  let best = n"";
  let bestScore = 0.0;
  let fb = CBWarFrontBook.Get(game);
  let content = sys.GetContent();
  if !IsDefined(content) {
    return n"";
  }
  for prof in content.GetFactions() {
    if IsDefined(prof) && prof.isGang && CBFactionFieldsSquads(prof.id) && !CBCrewWarOn(game, prof.id) && !CBWarIsClient(game, prof.id)
       && !CBGangLeavesCrewBe(sys, prof.id) {
      let grudge = IsDefined(fb) && fb.Grudge(prof.id, now);
      let lost = Equals(prof.id, lostIt);
      if grudge || lost {
        let men = IsDefined(wb) ? wb.Men(prof.id) : 100.0;
        if men >= CBConfig.CounterMinMen() {
          let score = men * (grudge ? 1.5 : 1.0) * (lost ? 1.2 : 1.0) - Cast<Float>(CBCrewStandingWith(game, prof.id));
          if score > bestScore {
            bestScore = score;
            best = prof.id;
          }
        }
      }
    }
  }
  return best;
}

func CBCrewGrudgeOf(game: GameInstance, gang: CName, now: Float) -> Bool {
  let fb = CBWarFrontBook.Get(game);
  return IsDefined(fb) && fb.Grudge(gang, now);
}

func CBTurfChangedHands(sys: ref<CyberbaneSystem>, game: GameInstance, district: CName,
                        winner: CName, loser: CName, tookBack: Bool) -> Void {
  let now = CBGameSeconds(game);
  CBFileLog(sys, n"TurfTaken", now, district, winner, 0.0);
  // The map remembers it (UI/MapPins.reds), where the street last saw something happen there.
  let spot: Vector4;
  if CBMapTakeoverSpot(sys, game, district, spot) {
    let book = CBMapBook.Get(game);
    if IsDefined(book) && CBMapRemembersOn() {
      book.Add(CBMemTakeover(), spot, now, 0, winner, loser, n"", district, false);
    }
  }
  if !CBIsCrewTurf(winner) {
    CBOweCelebration(game, winner);   // and they celebrate (Spawn/StreetEvents.reds)
  } else {
    CBCrewOweParty(game, CBPartyDistrict(), district);   // so does V's crew, at the stronghold (Reactions/CrewBonds.reds)
  }
  CBLog.Info(n"Model", s"\(NameToString(winner)) took \(NameToString(district)) from \(NameToString(loser)).");
  if !CBMessagesOn() {
    return;
  }
  // V's crew took it, or lost it: the crew says so in its group chat, on top of what the street says.
  if CBIsCrewTurf(winner) {
    CBCrewText(sys, game, null, CBTf(n"Cyberbane-CrewTurf-DistrictIsOurs", [CBDistrictLabel(district), CBFactionLabel(loser)]));
    CBHearsayFromDistrict(game, district, CBTf(n"Cyberbane-CrewTurf-StreetSaysCrewTookIt", [CBCapFirst(CBCrewTurfLabel()), CBFactionLabel(loser), CBDistrictLabel(district)]), n"");
    return;
  }
  if CBIsCrewTurf(loser) {
    CBCrewText(sys, game, null, CBTf(n"Cyberbane-CrewTurf-DistrictLost", [CBDistrictLabel(district), CBFactionLabel(winner)]));
  }
  let content = sys.GetContent();
  let place = CBDistrictLabel(district);
  let w = CBFactionLabel(winner);
  let l = CBFactionLabel(loser);
  if StrLen(place) == 0 || StrLen(w) == 0 || StrLen(l) == 0 || !IsDefined(content) {
    return;
  }
  let wCap = CBCapFirst(w);
  let prof = content.GetFaction(winner);
  let home = IsDefined(prof) && ArrayContains(prof.turf, district);
  if home {
    if tookBack {
      CBHearsayFromDistrict(game, district, CBTf(n"Cyberbane-Territory-HaveTakenBackFrom", [s"\(wCap)", s"\(place)", s"\(l)"]), n"");
    } else {
      CBHearsayFromDistrict(game, district, CBTf(n"Cyberbane-Territory-HavePushedOutOfItS", [s"\(wCap)", s"\(l)", s"\(place)"]), n"");
    }
    return;
  }
  // Moved in on somebody V broke. A gang that does not want V dead says thank you, in its own way;
  // otherwise the street says it.
  let score = sys.GetScore();
  let posture = IsDefined(score) ? score.GetPosture(winner) : ECBPosture.Neutral;
  if NotEquals(posture, ECBPosture.Hostile) && NotEquals(posture, ECBPosture.Vendetta) {
    let lCap = CBCapFirst(l);
    CBHearsayFromAlly(game, winner, CBTf(n"Cyberbane-Territory-IsOursNowCouldNotHold", [s"\(place)", s"\(lCap)"]), n"");
  } else {
    CBHearsayFromDistrict(game, district, CBTf(n"Cyberbane-Territory-MovedIntoTheMomentCouldNot", [s"\(wCap)", s"\(place)", s"\(l)"]), n"");
  }
}
