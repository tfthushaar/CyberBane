// Cyberbane - Rivals made once the fight is over
//
// New Rivals from a fight (survivors, escapees, an officer's avenger, a fallen Rival's successor) are queued and made
// after the fight ends instead of in the middle of it.

public class CBPendingBirth {
  public let faction: CName;
  public let record: TweakDBID;
  public let appearance: CName;
  public let source: Int32;          // ECBRivalSource
  public let origin: CName;          // district
  public let at: Float;              // game seconds it was earned, the Rival's own record
  public let escapee: ref<CBEscapee>;   // somebody left breathing or who got clear; null for a successor
  public let inheritRank: Int32;     // a successor's rank; 0 starts them at the bottom
  public let predecessor: String;    // the slain Rival a successor picks up from
  public let calmNeeded: Int32;      // settled ticks out of combat before they are made
  public let kinOf: Int32;           // the slain Rival a successor is family of; 0 none
  public let scarMask: Int32;        // how it went, for one that waited without its escapee (CBRivalWaitBook)
  public let waited: Bool;           // already held its hours
  public let seen: Bool;             // where they were last seen, kept through the wait
  public let seenAt: Vector4;
}

// Grudges take time (Settings): somebody V left lying, or who got clear, comes back as a Rival hours later instead of
// the moment V walks off. Saved, so a load in between does not lose them; a system of its own, because new saved data
// never goes on a class that already has some.
public class CBRivalWaitBook extends ScriptableSystem {
  private persistent let m_faction: array<CName>;
  private persistent let m_record: array<TweakDBID>;
  private persistent let m_look: array<CName>;
  private persistent let m_source: array<Int32>;
  private persistent let m_origin: array<CName>;
  private persistent let m_at: array<Float>;
  private persistent let m_ready: array<Float>;
  private persistent let m_scar: array<Int32>;
  // Where they were last seen standing (CBNoteEscapeeSeen), for a Rival made after their escapee is long gone.
  private persistent let m_seenX: array<Float>;
  private persistent let m_seenY: array<Float>;
  private persistent let m_seenZ: array<Float>;
  private persistent let m_seen: array<Bool>;
  // The body each of them walked off in, while this session still knows it, by the hour it is due: killed before then,
  // nobody comes back (BodyDied).
  private let m_bodyId: array<EntityID>;
  private let m_bodyReady: array<Float>;

  public static func Get(game: GameInstance) -> ref<CBRivalWaitBook> {
    let container = GameInstance.GetScriptableSystemsContainer(game);
    if !IsDefined(container) {
      return null;
    }
    return container.Get(n"CBRivalWaitBook") as CBRivalWaitBook;
  }

  // Every list the same length, or none of it is trusted.
  private func Aligned() -> Bool {
    let n = ArraySize(this.m_faction);
    if ArraySize(this.m_record) != n || ArraySize(this.m_look) != n || ArraySize(this.m_source) != n
       || ArraySize(this.m_origin) != n || ArraySize(this.m_at) != n || ArraySize(this.m_ready) != n
       || ArraySize(this.m_scar) != n || ArraySize(this.m_seenX) != n || ArraySize(this.m_seenY) != n
       || ArraySize(this.m_seenZ) != n || ArraySize(this.m_seen) != n {
      this.Clear();
      return false;
    }
    return true;
  }

  public func Count() -> Int32 {
    return this.Aligned() ? ArraySize(this.m_faction) : 0;
  }

  public func Hold(b: ref<CBPendingBirth>, scar: Int32, ready: Float, seen: Bool, at: Vector4) -> Void {
    if !IsDefined(b) {
      return;
    }
    if this.Count() >= CBConfig.RivalBirthQueueCap() {
      this.EraseAt(0);
    }
    ArrayPush(this.m_faction, b.faction);
    ArrayPush(this.m_record, b.record);
    ArrayPush(this.m_look, b.appearance);
    ArrayPush(this.m_source, b.source);
    ArrayPush(this.m_origin, b.origin);
    ArrayPush(this.m_at, b.at);
    ArrayPush(this.m_ready, ready);
    ArrayPush(this.m_scar, scar);
    ArrayPush(this.m_seenX, at.X);
    ArrayPush(this.m_seenY, at.Y);
    ArrayPush(this.m_seenZ, at.Z);
    ArrayPush(this.m_seen, seen);
    if IsDefined(b.escapee) && EntityID.IsDefined(b.escapee.entityId) {
      ArrayPush(this.m_bodyId, b.escapee.entityId);
      ArrayPush(this.m_bodyReady, ready);
      while ArraySize(this.m_bodyId) > CBConfig.RivalBirthQueueCap() {
        ArrayErase(this.m_bodyId, 0);
        ArrayErase(this.m_bodyReady, 0);
      }
    }
  }

  // Somebody waiting on their grudge died: V went back for them, or somebody else did. A corpse does not come back.
  public func BodyDied(id: EntityID) -> Void {
    let i = ArrayFindFirst(this.m_bodyId, id);
    if i < 0 || i >= ArraySize(this.m_bodyReady) {
      return;
    }
    let ready = this.m_bodyReady[i];
    ArrayErase(this.m_bodyId, i);
    ArrayErase(this.m_bodyReady, i);
    let k = this.Count() - 1;
    while k >= 0 {
      if this.m_ready[k] == ready {
        CBLog.Info(n"Rivals", s"A Rival from \(NameToString(this.m_faction[k])) died before their grudge was up; nobody comes back.");
        this.EraseAt(k);
        return;
      }
      k -= 1;
    }
  }

  // The first one whose hours are up, off the list; null for none.
  public func TakeDue(now: Float) -> ref<CBPendingBirth> {
    let n = this.Count();
    let i = 0;
    while i < n {
      if now >= this.m_ready[i] {
        let b = new CBPendingBirth();
        b.faction = this.m_faction[i];
        b.record = this.m_record[i];
        b.appearance = this.m_look[i];
        b.source = this.m_source[i];
        b.origin = this.m_origin[i];
        b.at = this.m_at[i];
        b.scarMask = this.m_scar[i];
        b.waited = true;
        b.seen = this.m_seen[i];
        b.seenAt = new Vector4(this.m_seenX[i], this.m_seenY[i], this.m_seenZ[i], 1.0);
        this.EraseAt(i);
        return b;
      }
      i += 1;
    }
    return null;
  }

  private func EraseAt(i: Int32) -> Void {
    if i < 0 || i >= ArraySize(this.m_faction) {
      return;
    }
    ArrayErase(this.m_faction, i);
    ArrayErase(this.m_record, i);
    ArrayErase(this.m_look, i);
    ArrayErase(this.m_source, i);
    ArrayErase(this.m_origin, i);
    ArrayErase(this.m_at, i);
    ArrayErase(this.m_ready, i);
    ArrayErase(this.m_scar, i);
    ArrayErase(this.m_seenX, i);
    ArrayErase(this.m_seenY, i);
    ArrayErase(this.m_seenZ, i);
    ArrayErase(this.m_seen, i);
  }

  public func Clear() -> Void {
    ArrayClear(this.m_faction);
    ArrayClear(this.m_record);
    ArrayClear(this.m_look);
    ArrayClear(this.m_source);
    ArrayClear(this.m_origin);
    ArrayClear(this.m_at);
    ArrayClear(this.m_ready);
    ArrayClear(this.m_scar);
    ArrayClear(this.m_seenX);
    ArrayClear(this.m_seenY);
    ArrayClear(this.m_seenZ);
    ArrayClear(this.m_seen);
    ArrayClear(this.m_bodyId);
    ArrayClear(this.m_bodyReady);
  }
}

public func CBRivalGrudgeHours() -> Int32 {
  let rt = CyberbaneRuntime.Get();
  return IsDefined(rt) && rt.HasSettings() ? rt.GetSettings().rivalGrudgeHours : 0;
}

// Hold a Rival until the fight is over. The roll has already been made and won.
public func CBRivalAfterFight(sys: ref<CyberbaneSystem>, game: GameInstance, faction: CName,
                              record: TweakDBID, appearance: CName, source: ECBRivalSource,
                              origin: CName, at: Float, escapee: ref<CBEscapee>,
                              inheritRank: Int32, predecessor: String, opt kinOf: Int32) -> Void {
  if !IsDefined(sys) || Equals(faction, n"") || !TDBID.IsValid(record) {
    return;
  }
  let b = new CBPendingBirth();
  b.faction = faction;
  b.record = record;
  b.appearance = appearance;
  b.source = EnumInt(source);
  b.origin = origin;
  b.at = at;
  b.escapee = escapee;
  b.inheritRank = inheritRank;
  b.predecessor = predecessor;
  b.kinOf = kinOf;
  b.calmNeeded = RandRange(CBConfig.RivalBirthCalmMin(), CBConfig.RivalBirthCalmMax() + 1);
  // Counted now, so the rest of this fight's rolls are weighed against it (CBRivalOdds).
  sys.NoteRivalMade();
  // A queue this full is a long fight that never stops: the oldest is made now rather than lost.
  if sys.CountPendingBirths() >= CBConfig.RivalBirthQueueCap() {
    let oldest = sys.TakePendingBirth(0);
    if IsDefined(oldest) {
      CBRivalBirth(sys, game, oldest);
    }
  }
  sys.AddPendingBirth(b);
  CBLog.Info(n"Rivals", s"A Rival from \(NameToString(faction)) is made once the fight has been over for \(b.calmNeeded)s.");
}

// Once a settled tick: how long V has been out of combat, and at most one Rival made.
public func CBRivalBirthTick(sys: ref<CyberbaneSystem>, game: GameInstance) -> Void {
  if !IsDefined(sys) {
    return;
  }
  let player = GetPlayer(game);
  if !IsDefined(player) {
    return;
  }
  if player.IsInCombat() {
    sys.SetCalmTicks(0);
  } else {
    sys.SetCalmTicks(Min(sys.GetCalmTicks() + 1, 100000));
  }
  // A grudge whose hours are up, with V out of a fight: one a tick, like the rest.
  if !player.IsInCombat() {
    let wait = CBRivalWaitBook.Get(game);
    if IsDefined(wait) && wait.Count() > 0 {
      let due = wait.TakeDue(CBGameSeconds(game));
      if IsDefined(due) {
        CBRivalBirth(sys, game, due);
        return;
      }
    }
  }
  let count = sys.CountPendingBirths();
  if count == 0 {
    return;
  }
  // One a tick: two names landing in the same second read as a list, not as two people.
  let calm = sys.GetCalmTicks();
  let i = 0;
  while i < count {
    let b = sys.PeekPendingBirth(i);
    if IsDefined(b) && calm >= b.calmNeeded {
      sys.TakePendingBirth(i);
      CBRivalBirth(sys, game, b);
      return;
    }
    i += 1;
  }
}

// Make the Rival now, and let the street hear about it.
func CBRivalBirth(sys: ref<CyberbaneSystem>, game: GameInstance, b: ref<CBPendingBirth>) -> Void {
  if !IsDefined(sys) || !IsDefined(b) {
    return;
  }
  let e = b.escapee;
  // Left breathing, or got clear, and dead since where they lay: a corpse does not come back. Only a
  // body still in the world can say so; one that streamed out was breathing when last seen.
  if IsDefined(e) && CBNpcSafe(sys, e.puppet) && e.puppet.IsDead() {
    CBLog.Info(n"Rivals", s"A Rival from \(NameToString(b.faction)) died before the fight was over; nobody comes back.");
    return;
  }
  // Somebody V left or who got away, with Grudges take time set: kept for the hours, then made (CBRivalWaitBook).
  let fromFight = b.source == EnumInt(ECBRivalSource.Spared) || b.source == EnumInt(ECBRivalSource.Survivor);
  if fromFight && !b.waited && CBRivalGrudgeHours() > 0 {
    let wait = CBRivalWaitBook.Get(game);
    if IsDefined(wait) {
      let hours = Cast<Float>(CBRivalGrudgeHours()) * RandRangeF(0.5, 1.5);
      let seenAt: Vector4;
      let seen = false;
      if IsDefined(e) && CBNpcSafe(sys, e.puppet) {
        seenAt = e.puppet.GetWorldPosition();
        seen = true;
      } else {
        if IsDefined(e) && e.hasPos {
          seenAt = e.lastPos;
          seen = true;
        }
      }
      wait.Hold(b, IsDefined(e) ? e.scarMask : 0, CBGameSeconds(game) + hours * CBConfig.SecondsPerHour(), seen, seenAt);
      CBLog.Info(n"Rivals", s"A Rival from \(NameToString(b.faction)) comes back in about \(RoundF(hours)) hours.");
      return;
    }
  }
  // Family is announced after it has the family's name: the gang texted "Tomas Castillo has your name now" and a moment
  // later Tomas Morales, the same Rival under the slain one's surname, texted V.
  let kinDead = b.kinOf > 0 ? sys.FindRivalById(b.kinOf) : null;
  let r = CBCreateRival(sys, game, b.faction, b.record, b.appearance, IntEnum<ECBRivalSource>(b.source),
                        b.origin, b.at, IsDefined(kinDead), true);
  if !IsDefined(r) {
    return;   // refused: the roster is full, the faction is switched off, a story record
  }
  if IsDefined(e) {
    r.scarMask = e.scarMask;   // they remember how it went
    CBNoteEscapeeSeen(sys, game, r, e);
  } else {
    if b.scarMask != 0 {
      r.scarMask = b.scarMask;
    }
    if b.seen && CBWorldStable(game) {
      CBNoteRivalSeenAt(sys, game, r, b.seenAt);
    }
  }
  let spared = b.source == EnumInt(ECBRivalSource.Spared);
  let survivor = b.source == EnumInt(ECBRivalSource.Survivor);
  if spared || survivor {
    r.state = EnumInt(ECBRivalState.Hunting);
  }
  // A successor inherits the slain Rival's standing, one rung down (CBRivalSlain), climbed the way every Rival climbs
  // (CBPromoteRival), so a rank three successor carries a rank three Rival's traits rather than a newcomer's one.
  let climb = Min(b.inheritRank, 4);
  let contentB = CBContent(game);
  while r.rank < climb {
    CBPromoteRival(r, contentB, b.at);
  }
  // Family: the slain Rival's surname, geared against what killed them, and they say why.
  let dead = b.kinOf > 0 ? sys.FindRivalById(b.kinOf) : null;
  if IsDefined(dead) {
    r.lastName = dead.lastName;
    CBRivalGiveTrait(r, CBKinTrait(dead.scarMask));
    let book = CBIntelBook.Get(game);
    if IsDefined(book) {
      book.AddKin(r.id, dead.id);
    }
    CBFileLog(sys, n"KinSworn", CBGameSeconds(game), b.origin, b.faction, Cast<Float>(r.id));
  }
  if !CBMessagesOn() {
    return;
  }
  let name = CBRivalDisplayName(CBContent(game), r);
  if IsDefined(dead) {
    CBGangAnswerLater(game, b.faction, CBTf(n"Cyberbane-Births-HasYourNameNowThatIs", [name]));
    CBAnswerLater(game, name, CBTf(n"Cyberbane-Births-YouPutInTheGroundFamily", [s"\(b.predecessor)"]), CBHudRed());
    return;
  }
  if spared {
    CBHearsayFromStreet(game, CBTf(n"Cyberbane-Births-WalkedAwayFromYouBreathingThey", [s"\(name)"]), n"");
  } else {
    if survivor {
      CBHearsayFromStreet(game, CBTf(n"Cyberbane-Births-GotClearOfYouYouHave", [s"\(name)"]), n"");
    } else {
      if StrLen(b.predecessor) > 0 {
        CBHearsayFromGangFinal(game, b.faction, CBTf(n"Cyberbane-Births-PicksUpWhereLeftOff", [name, b.predecessor]), n"");
      }
    }
  }
}
