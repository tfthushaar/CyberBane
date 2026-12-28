// Cyberbane - A truce with the side V stood with
//
// V took a gang's side in a fight on the street (Spawn/StreetEvents.reds, CBEventTakeSide): for a game day that gang
// leaves V be the way a gang paid to stay away does (CBLeavesVBe): it sends nobody, its Rivals wait, nothing V does
// provokes it, and its people on the street let V pass. Killing one of theirs ends it, as it ends a paid deal
// (Model/Reputation.reds). Its people at the fight were V's side; without this the gang's own crews kept coming for V.

public class CBTruceBook extends ScriptableSystem {
  private persistent let m_gang: array<CName>;
  private persistent let m_until: array<Float>;   // game seconds

  public static func Get(game: GameInstance) -> ref<CBTruceBook> {
    let container = GameInstance.GetScriptableSystemsContainer(game);
    return IsDefined(container) ? container.Get(n"CBTruceBook") as CBTruceBook : null;
  }

  private func Rows() -> Int32 {
    return Min(ArraySize(this.m_gang), ArraySize(this.m_until));
  }

  // Started or made longer. Ended ones go first, so the list never grows over a playthrough (crash rule 11).
  public func Begin(gang: CName, until: Float, now: Float) -> Void {
    let i = this.Rows() - 1;
    while i >= 0 {
      if this.m_until[i] <= now {
        ArrayErase(this.m_gang, i);
        ArrayErase(this.m_until, i);
      }
      i -= 1;
    }
    let at = ArrayFindFirst(this.m_gang, gang);
    if at >= 0 && at < this.Rows() {
      this.m_until[at] = MaxF(this.m_until[at], until);
      return;
    }
    ArrayPush(this.m_gang, gang);
    ArrayPush(this.m_until, until);
  }

  public func With(gang: CName, now: Float) -> Bool {
    let at = ArrayFindFirst(this.m_gang, gang);
    return at >= 0 && at < this.Rows() && this.m_until[at] > now;
  }

  public func End(gang: CName) -> Void {
    let at = ArrayFindFirst(this.m_gang, gang);
    if at >= 0 && at < this.Rows() {
      ArrayErase(this.m_gang, at);
      ArrayErase(this.m_until, at);
    }
  }
}

public func CBTruceWith(game: GameInstance, gang: CName) -> Bool {
  let book = CBTruceBook.Get(game);
  return IsNameValid(gang) && IsDefined(book) && book.With(gang, CBGameSeconds(game));
}

// Does this gang leave V be right now: paid to stay away (Economy/Protection.reds), a truce after V stood with them, or
// V is one of them (Reactions/Allies.reds, [66])? The one question every path asks before a gang sends anybody, moves
// on a grudge, is provoked or lets V pass. A Rival of V's own gang came for V like anybody's, and putting them down in
// self-defence made V a traitor to the gang that sent them (Reactions/GangRank.reds).
public func CBLeavesVBe(game: GameInstance, gang: CName) -> Bool {
  return CBPaidToStayAway(game, gang) || CBTruceWith(game, gang) || (IsNameValid(gang) && Equals(CBOneOfTheirsGang(game), gang));
}

// V stood with this gang in a fight (CBEventTakeSide). Their people on the street let V pass for as long, since
// CyberbaneSystem.TollActive asks CBLeavesVBe, and V is told once, when it starts.
public func CBTruceBegin(sys: ref<CyberbaneSystem>, game: GameInstance, gang: CName) -> Void {
  let book = CBTruceBook.Get(game);
  if !IsDefined(sys) || !IsDefined(book) || !IsNameValid(gang) || CBCrewWarOn(game, gang) {
    return;   // a war V's crew is fighting with them is V's call, as it is for a paid deal (CBPaidToStayAway)
  }
  let now = CBGameSeconds(game);
  let until = now + CBConfig.TruceHours() * CBConfig.SecondsPerHour();
  let fresh = !book.With(gang, now);
  book.Begin(gang, until, now);
  if fresh && CBMessagesOn() {
    CBSystemNote(game, CBTf(n"Cyberbane-Truce-Begins", [CBCapFirst(CBFactionLabel(gang))]), 6.0);
  }
  CBLog.Info(n"Street", s"A truce with \(NameToString(gang)) for \(CBConfig.TruceHours()) hours: V stood with them.");
}

// V killed one of theirs: the truce is over, and V is told.
public func CBTruceBreak(sys: ref<CyberbaneSystem>, game: GameInstance, gang: CName) -> Void {
  let book = CBTruceBook.Get(game);
  if !IsDefined(book) || !book.With(gang, CBGameSeconds(game)) {
    return;
  }
  book.End(gang);
  if CBMessagesOn() {
    CBSystemNote(game, CBTf(n"Cyberbane-Truce-Broken", [CBCapFirst(CBFactionLabel(gang))]), 6.0);
  }
  CBLog.Info(n"Street", s"The truce with \(NameToString(gang)) is over: V killed one of theirs.");
}
