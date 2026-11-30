// Cyberbane - The crew's two bodies
//
// Each of the crew has two bodies and only two, each fixed for good once known: their own, and the one they fight in when
// a weapon or arm chrome changes how they fight. Going back to their own way of fighting brings their own body back.
// Nothing here ever picks a body at random again: a body's look is kept the first time it stands in the world
// (Reactions/Crew.reds, CBCrewKeepLook), and from then on every call, post and visit home brings that same person.

public class CBCrewBodyBook extends ScriptableSystem {
  private persistent let m_id: array<Int32>;
  private persistent let m_ownRecord: array<TweakDBID>;
  private persistent let m_ownLook: array<CName>;
  private persistent let m_ownSeat: array<Int32>;
  private persistent let m_altRecord: array<TweakDBID>;   // none until they first fight another way
  private persistent let m_altLook: array<CName>;

  public static func Get(game: GameInstance) -> ref<CBCrewBodyBook> {
    let c = GameInstance.GetScriptableSystemsContainer(game);
    return IsDefined(c) ? c.Get(n"CBCrewBodyBook") as CBCrewBodyBook : null;
  }

  private func OnRestored(saveVersion: Int32, gameVersion: Int32) -> Void {
    this.TrimTo(this.Count());
  }

  public func Count() -> Int32 {
    return Min(Min(Min(ArraySize(this.m_id), ArraySize(this.m_ownRecord)), Min(ArraySize(this.m_ownLook), ArraySize(this.m_ownSeat))),
               Min(ArraySize(this.m_altRecord), ArraySize(this.m_altLook)));
  }

  private func TrimTo(n: Int32) -> Void {
    ArrayResize(this.m_id, n);
    ArrayResize(this.m_ownRecord, n);
    ArrayResize(this.m_ownLook, n);
    ArrayResize(this.m_ownSeat, n);
    ArrayResize(this.m_altRecord, n);
    ArrayResize(this.m_altLook, n);
  }

  public func Find(id: Int32) -> Int32 {
    let i = 0;
    let n = this.Count();
    while i < n {
      if this.m_id[i] == id {
        return i;
      }
      i += 1;
    }
    return -1;
  }

  // Their own body, as they are now, the first time it is asked for.
  public func Remember(m: ref<CBCrewMember>) -> Int32 {
    let k = this.Find(m.id);
    if k >= 0 || !TDBID.IsValid(m.record) {
      return k;
    }
    let n = this.Count();
    this.TrimTo(n);
    ArrayPush(this.m_id, m.id);
    ArrayPush(this.m_ownRecord, m.record);
    ArrayPush(this.m_ownLook, m.look);
    ArrayPush(this.m_ownSeat, m.seat);
    ArrayPush(this.m_altRecord, TDBID.None());
    ArrayPush(this.m_altLook, n"");
    return n;
  }

  public func OwnRecord(k: Int32) -> TweakDBID { return this.m_ownRecord[k]; }
  public func OwnLook(k: Int32) -> CName { return this.m_ownLook[k]; }
  public func OwnSeat(k: Int32) -> Int32 { return this.m_ownSeat[k]; }
  public func AltRecord(k: Int32) -> TweakDBID { return this.m_altRecord[k]; }
  public func AltLook(k: Int32) -> CName { return this.m_altLook[k]; }
  public func HasAlt(k: Int32) -> Bool { return k >= 0 && TDBID.IsValid(this.m_altRecord[k]); }

  public func SetAlt(k: Int32, record: TweakDBID) -> Void {
    this.m_altRecord[k] = record;
    this.m_altLook[k] = n"";
  }

  // A body's look, kept once: never written over.
  public func KeepLook(k: Int32, record: TweakDBID, look: CName) -> Void {
    if k < 0 || !IsNameValid(look) {
      return;
    }
    if record == this.m_ownRecord[k] && !IsNameValid(this.m_ownLook[k]) {
      this.m_ownLook[k] = look;
    }
    if record == this.m_altRecord[k] && !IsNameValid(this.m_altLook[k]) {
      this.m_altLook[k] = look;
    }
  }

  public func Drop(id: Int32) -> Void {
    let k = this.Find(id);
    if k < 0 {
      return;
    }
    this.TrimTo(this.Count());
    ArrayErase(this.m_id, k);
    ArrayErase(this.m_ownRecord, k);
    ArrayErase(this.m_ownLook, k);
    ArrayErase(this.m_ownSeat, k);
    ArrayErase(this.m_altRecord, k);
    ArrayErase(this.m_altLook, k);
  }

  public func Clear() -> Void {
    this.TrimTo(0);
  }
}

public func CBCrewBodyHasAlt(game: GameInstance, id: Int32) -> Bool {
  let bb = CBCrewBodyBook.Get(game);
  return IsDefined(bb) && bb.HasAlt(bb.Find(id));
}

// A look kept for the body they are in (CBCrewKeepLook): their own, or their fighting body.
public func CBCrewBodyLearned(game: GameInstance, m: ref<CBCrewMember>) -> Void {
  let bb = CBCrewBodyBook.Get(game);
  if !IsDefined(bb) || !IsDefined(m) {
    return;
  }
  let k = bb.Remember(m);
  bb.KeepLook(k, m.record, m.look);
}

// They fight another way now (a weapon of another kind, arm chrome): back to their own body when it is their own way,
// else their fighting body, picked the first time from `candidate` and the same one every time after.
public func CBCrewSwitchBody(game: GameInstance, m: ref<CBCrewMember>, seat: Int32, candidate: TweakDBID) -> Void {
  let bb = CBCrewBodyBook.Get(game);
  if !IsDefined(m) {
    return;
  }
  let k = IsDefined(bb) ? bb.Remember(m) : -1;   // before the seat moves: their own body is the one they have now
  m.seat = seat;
  if k < 0 {
    return;
  }
  if seat == bb.OwnSeat(k) {
    m.record = bb.OwnRecord(k);
    m.look = bb.OwnLook(k);
    return;
  }
  if !bb.HasAlt(k) {
    if !TDBID.IsValid(candidate) || !CBRecordIsPerson(candidate) || candidate == bb.OwnRecord(k) {
      return;   // nobody of their gang fights that way: they keep their own body and fight the new way in it
    }
    bb.SetAlt(k, candidate);
    CBLog.Info(n"Crew", "One of the crew takes their fighting body, for good.");
  }
  m.record = bb.AltRecord(k);
  m.look = bb.AltLook(k);
}
