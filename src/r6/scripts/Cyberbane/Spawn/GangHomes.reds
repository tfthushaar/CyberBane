// Cyberbane - Gang homes
//
// Each gang has a home at one of the game's named places (the Mox at Lizzie's Bar, Maelstrom at Totentanz and so on),
// where V can find their people.

public func CBMemGangHome() -> Int32 = 4

public func CBTalkActAskHome() -> Int32 = 61

public func CBGangHomesOn() -> Bool {
  let rt = CyberbaneRuntime.Get();
  return IsDefined(rt) && rt.IsEnabled() && (!rt.HasSettings() || rt.GetSettings().gangHomes);
}

// ---- The table ---------------------------------------------------------------------------------------

public func CBGangHomeCount() -> Int32 = 6

public func CBGangHomeGang(i: Int32) -> CName {
  switch i {
    case 0: return n"Mox";
    case 1: return n"Maelstrom";
    case 2: return n"Valentinos";
    case 3: return n"TygerClaws";
    case 4: return n"VoodooBoys";
    case 5: return n"Animals";
    default: return n"";
  }
}

// The game's sub-district at the place, by the enum name the game reports while V is in it (CBSubDistrictName).
public func CBGangHomeSub(i: Int32) -> String {
  switch i {
    case 0: return "Kabuki_LizziesBar";
    case 1: return "Northside_Totentaz";
    case 2: return "Vista_del_rey_ElCoyoteCojo";
    case 3: return "JapanTown_Wakakos_Pachinko_Parlor";
    case 4: return "Coastview_VDBChapel";
    case 5: return "Coastview_GrandImperialMall";
    default: return "";
  }
}

public func CBGangHomeRecord(i: Int32) -> TweakDBID {
  switch i {
    case 0: return t"Districts.LizziesBar";
    case 1: return t"Districts.Totentaz";
    case 2: return t"Districts.ElCoyoteCojo";
    case 3: return t"Districts.WakakosPachinkoParlor";
    case 4: return t"Districts.VDBChapel";
    case 5: return t"Districts.GrandImperialMall";
    default: return TDBID.None();
  }
}

public func CBGangHomeOf(gang: CName) -> Int32 {
  let i = 0;
  while i < CBGangHomeCount() {
    if Equals(CBGangHomeGang(i), gang) {
      return i;
    }
    i += 1;
  }
  return -1;
}

public func CBGangHomeBySub(sub: String) -> Int32 {
  if StrLen(sub) == 0 {
    return -1;
  }
  let low = StrLower(sub);
  let i = 0;
  while i < CBGangHomeCount() {
    if Equals(StrLower(CBGangHomeSub(i)), low) {
      return i;
    }
    i += 1;
  }
  return -1;
}

// The place's name, in the game's words and language.
public func CBGangHomePlace(i: Int32) -> String {
  let rec = TweakDBInterface.GetDistrictRecord(CBGangHomeRecord(i));
  return IsDefined(rec) ? GetLocalizedText(rec.LocalizedName()) : "";
}

// The district the place is in, by the game's name for it.
public func CBGangHomeArea(i: Int32) -> String {
  let rec = TweakDBInterface.GetDistrictRecord(CBGangHomeRecord(i));
  let parent = IsDefined(rec) ? rec.ParentDistrict() : null;
  return IsDefined(parent) ? GetLocalizedText(parent.LocalizedName()) : "";
}

// The map book's memory of a learned home, or null.
public func CBGangHomeMemory(book: ref<CBMapBook>, i: Int32) -> ref<CBMapMemory> {
  if !IsDefined(book) {
    return null;
  }
  let k = 0;
  while k < book.Count() {
    let m = book.At(k);
    if IsDefined(m) && m.kind == CBMemGangHome() && m.subject == i {
      return m;
    }
    k += 1;
  }
  return null;
}

// Whether a gang's home is shown: they are not Hostile or at Vendetta with V, by Cyberbane or by They Will Remember.
public func CBGangHomeShown(sys: ref<CyberbaneSystem>, game: GameInstance, gang: CName) -> Bool {
  if !CBGangHomesOn() || !CBMapMarkersOn() || !CBFactionOn(gang) {
    return false;
  }
  let score = IsDefined(sys) ? sys.GetScore() : null;
  let posture = IsDefined(score) ? score.GetPosture(gang) : ECBPosture.Neutral;
  if Equals(posture, ECBPosture.Hostile) || Equals(posture, ECBPosture.Vendetta) {
    return false;
  }
  return CBTwrGangHostile(game, gang) != 1;
}

// ---- Learning one --------------------------------------------------------------------------------------

// On the street tick: V standing in a home's sub-district, outside the bar or the church itself and nowhere a story is
// being told, is where that home is from now on.
public func CBGangHomeTick(sys: ref<CyberbaneSystem>, game: GameInstance) -> Void {
  let st = CBHangoutState.Get(game);
  if !IsDefined(sys) || !IsDefined(st) || !CBGangHomesOn() || !CBWorldStable(game) {
    return;
  }
  let player = GetPlayer(game);
  if !IsDefined(player) || IsDefined(player.GetMountedVehicle()) || sys.IsInQuestArea()
     || sys.GetStoryHold() != CBStoryNone() || CBPlayerInScene(game) {
    return;
  }
  let at = player.GetWorldPosition();
  let now = CBGameSeconds(game);
  let i = CBGangHomeBySub(CBSubDistrictName(game));
  if i >= 0 {
    st.homeInside = i + 1;
    st.homeInsideAt = at;
    st.homeInsideWhen = now;
  } else {
    if st.homeInside > 0 && now - st.homeInsideWhen <= 480.0
       && Vector4.Distance(at, st.homeInsideAt) <= CBConfig.GangHomeStepOut() {
      i = st.homeInside - 1;
    }
  }
  if i < 0 || sys.IsInSafeZone() {
    return;
  }
  let book = CBMapBook.Get(game);
  if !IsDefined(book) || IsDefined(CBGangHomeMemory(book, i)) {
    return;
  }
  if !CBLairPointUsable(sys, game, at) {
    return;
  }
  st.homeInside = 0;
  let gang = CBGangHomeGang(i);
  book.Add(CBMemGangHome(), at, CBGameSeconds(game), i, gang, n"", StringToName(CBGangHomeSub(i)), sys.GetCurrentDistrict(), false);
  if CBGangHomeShown(sys, game, gang) {
    CBSystemNote(game, CBTf(n"Cyberbane-GangHomes-Learned", [CBGangHomePlace(i), CBFactionLabel(gang)]), 6.0);
  }
  CBLog.Info(n"Street", s"Learned a gang's home: \(NameToString(gang)) at \(CBGangHomeSub(i)).");
}

// The nearest learned home within `reach` of a point, and where it is; -1 for none.
public func CBGangHomeNear(game: GameInstance, from: Vector4, reach: Float, out at: Vector4) -> Int32 {
  let book = CBMapBook.Get(game);
  if !IsDefined(book) {
    return -1;
  }
  let best = -1;
  let bestDist = reach;
  let k = 0;
  while k < book.Count() {
    let m = book.At(k);
    k += 1;
    if IsDefined(m) && m.kind == CBMemGangHome() {
      let spot = new Vector4(m.x, m.y, m.z, 1.0);
      let d = Vector4.Distance(from, spot);
      if d <= bestDist {
        bestDist = d;
        best = m.subject;
        at = spot;
      }
    }
  }
  return best;
}

// ---- Somebody there ------------------------------------------------------------------------------------

// A few of a gang's people around a spot, out of V's sight, the way a gathering is placed (Spawn/StreetEvents.reds).
public func CBPlaceAround(sys: ref<CyberbaneSystem>, game: GameInstance, record: TweakDBID, at: Vector4, wanted: Int32,
                          tag: CName) -> Int32 {
  let des = GameInstance.GetDynamicEntitySystem();
  let player = GetPlayer(game);
  if !IsDefined(des) || !IsDefined(player) || !CBWorldStable(game) || !TDBID.IsValid(record) || !CBRecordIsPerson(record) {
    return 0;
  }
  let want = Min(wanted, CBSpawnRoom(game) - CBCrewRoomKept(game));
  let ppos = player.GetWorldPosition();
  let fwd = player.GetWorldForward();
  let side = CBSpawnSideTag(tag);
  let placed = 0;
  let ring = 0;
  while ring < 3 && placed < want {
    let radius = 2.0 + Cast<Float>(ring) * 2.0;
    let slots = 8 + ring * 4;
    let k = 0;
    while k < slots && placed < want {
      let ang = Cast<Float>(k) * 6.28318 / Cast<Float>(slots);
      k += 1;
      let snapped: Vector4;
      let spot: Vector4;
      // The floor first: it is one distance, and the tests after it cast rays.
      if CBNavSnap(game, at.X + CosF(ang) * radius, at.Y + SinF(ang) * radius, at.Z, snapped)
         && !CBSpawnTooNear(game, snapped, side)
         && CBSettleOnGround(game, snapped, spot) && CBPointHiddenFrom(game, ppos, fwd, spot)
         && CBStandsWith(game, spot, at, CBConfig.GroundMaxDrop()) && CBLairPointUsable(sys, game, spot) {
        let facing = Quaternion.BuildFromDirectionVector(new Vector4(-CosF(ang), -SinF(ang), 0.0, 0.0));
        let id: EntityID;
        if CBCreateSpawn(des, record, n"", spot, facing, tag, id) {
          placed += 1;
        }
      }
    }
    ring += 1;
  }
  // Too few hidden round the place: the navmesh's own hidden points near it, one query (Spawn/Spawner.reds).
  if placed < want {
    let pts: array<Vector4>;
    if CBPursuitPointsAround(game, ppos, at, want - placed, 3.0, CBConfig.PlaceAroundPursuitMax(), pts) {
      for p in pts {
        if placed < want && !CBSpawnTooNear(game, p, side) && CBPointHiddenFrom(game, ppos, fwd, p)
           && CBStandsWith(game, p, at, CBConfig.GroundMaxDrop()) && CBLairPointUsable(sys, game, p) {
          let toward = new Vector4(at.X - p.X, at.Y - p.Y, 0.0, 0.0);
          let face = Quaternion.BuildFromDirectionVector(Vector4.Length(toward) > 0.1 ? Vector4.Normalize(toward) : fwd);
          let pid: EntityID;
          if CBCreateSpawn(des, record, n"", p, face, tag, pid) {
            placed += 1;
          }
        }
      }
    }
  }
  // V at the place, so nobody may be put down round it (CBSpawnTooNear): the rest come from further out, out of V's
  // sight, and walk to a spot by it once they are standing, as a street event's people do. Without this, a group an
  // add-on asks for at the place V waits at never came.
  if placed < want && Vector4.Distance(ppos, at) < CBConfig.SpawnNeverNearer() + CBConfig.PlaceAroundPursuitMax() {
    let rings = CBConfig.PlaceWalkInRings();
    let r = 0;
    while r < ArraySize(rings) && placed < want {
      let far = rings[r];
      let slots = 10 + r * 2;
      r += 1;
      let o = 0;
      while o < slots && placed < want {
        let angOut = Cast<Float>(o) * 6.28318 / Cast<Float>(slots);
        o += 1;
        let snappedOut: Vector4;
        let atOut: Vector4;
        if CBNavSnap(game, at.X + CosF(angOut) * far, at.Y + SinF(angOut) * far, at.Z, snappedOut)
           && !CBSpawnTooNear(game, snappedOut, side)
           && CBSettleOnGround(game, snappedOut, atOut) && CBPointHiddenFrom(game, ppos, fwd, atOut)
           && CBStandsWith(game, atOut, at, CBConfig.GroundMaxDrop()) && CBLairPointUsable(sys, game, atOut) {
          let faceIn = Quaternion.BuildFromDirectionVector(new Vector4(-CosF(angOut), -SinF(angOut), 0.0, 0.0));
          let oid: EntityID;
          if CBCreateSpawn(des, record, n"", atOut, faceIn, tag, oid) {
            let by = 2.2 + Cast<Float>(placed % 3) * 1.6;
            CBQueueWalkIn(game, oid, new Vector4(at.X + CosF(angOut) * by, at.Y + SinF(angOut) * by, at.Z, 1.0));
            placed += 1;
          }
        }
      }
    }
  }
  return placed;
}

// One of ours put down away from where they belong, to walk there once they are standing.
public func CBQueueWalkIn(game: GameInstance, id: EntityID, to: Vector4) -> Void {
  let rt = CyberbaneRuntime.Get();
  if !IsDefined(rt) || !EntityID.IsDefined(id) {
    return;
  }
  ArrayPush(rt.walkInIds, id);
  ArrayPush(rt.walkInTo, to);
  ArrayPush(rt.walkInAt, CBSimNow(game));
}

// Somebody standing still for V: in a talk, hands up, at a facedown or in a truce. No walk takes them out of it.
func CBHeldInPlace(p: ref<ScriptedPuppet>) -> Bool {
  return IsDefined(p.cbTalkHold) || p.cbTalkHeld || p.cbTruceHeld || p.cbSurrendered || p.cbGaveUp
      || p.cbFacedownOpen || p.cbFacedownHeld || p.cbFacedownWait;
}

// Each of them walks, once, as soon as they are standing in the world: never somebody already in a fight or held where
// they are, and forgotten if they never turn up. Their set-up has given them a step by then (CBWakeStep), so having an
// order is no reason to leave them: CBIssueMove takes that one back first, and cbEventWalked says they have walked.
public func CBPlacedWalkIns(sys: ref<CyberbaneSystem>, game: GameInstance) -> Void {
  let rt = CyberbaneRuntime.Get();
  if !IsDefined(rt) || ArraySize(rt.walkInIds) == 0 || !CBWorldStable(game) {
    return;
  }
  let now = CBSimNow(game);
  let i = ArraySize(rt.walkInIds) - 1;
  while i >= 0 {
    // A clock from an earlier session runs ahead of this one's.
    let done = now < rt.walkInAt[i] || now - rt.walkInAt[i] > CBConfig.PlacedWalkInSeconds();
    if !done {
      let p = GameInstance.FindEntityByID(game, rt.walkInIds[i]) as ScriptedPuppet;
      if IsDefined(p) && CBNpcSafe(sys, p) {
        if CBStillStanding(p) && !p.cbEventWalked && !CBNpcInCombat(p) && !CBHeldInPlace(p) {
          p.cbEventWalked = true;
          CBEventWalkTo(p, rt.walkInTo[i]);
        }
        done = true;
      }
    }
    if done {
      ArrayErase(rt.walkInIds, i);
      ArrayErase(rt.walkInTo, i);
      ArrayErase(rt.walkInAt, i);
    }
    i -= 1;
  }
}

// ---- Asked on the street --------------------------------------------------------------------------------

public func CBGangHomeTalkLine(t: ref<CBTalkTarget>) -> ref<CBTalkLine> {
  if !CBGangHomesOn() || t.cop || CBGangHomeOf(t.faction) < 0 {
    return null;
  }
  let line = CBTalkMakeLine(CBT(n"Cyberbane-GangHomes-AskWhereDoYourPeople"), CBTalkActAskHome(), t"ChoiceCaptionParts.GangWatchIcon");
  line.said = CBTalkDid(t.npc, CBTalkActAskHome());
  return line;
}

public func CBTalkAnswerHome(sys: ref<CyberbaneSystem>, game: GameInstance, t: ref<CBTalkTarget>, again: Bool) -> ref<CBTalkAnswer> {
  let i = CBGangHomeOf(t.faction);
  if i < 0 {
    return CBTalkSay(CBT(n"Cyberbane-GangHomes-NowhereYouDBeWelcome"), n"rep_ask_to_leave");
  }
  if again {
    return CBTalkSay(CBT(n"Cyberbane-TalkTopics-SameAsFiveMinutesAgo"), n"");
  }
  if t.mood == CBTalkHostile() {
    return CBTalkSay(CBT(n"Cyberbane-GangHomes-NotTellingYou"), n"rep_ask_to_leave");
  }
  let place = CBGangHomePlace(i);
  let area = CBGangHomeArea(i);
  let known = IsDefined(CBGangHomeMemory(CBMapBook.Get(game), i));
  let line = t.mood == CBTalkFriendly()
             ? CBTf(n"Cyberbane-GangHomes-FriendlyAnswer", [place, area])
             : CBTf(n"Cyberbane-GangHomes-PlainAnswer", [place, area]);
  if !known {
    line += CBT(n"Cyberbane-GangHomes-GoAndSee");
  }
  return CBTalkSay(line, n"");
}

// ---- The pin ----------------------------------------------------------------------------------------------

public func CBGangHomePinTitle(m: ref<CBMapMemory>) -> String {
  return CBTf(n"Cyberbane-GangHomes-PinTitle", [CBFactionName(m.a), CBGangHomePlace(m.subject)]);
}

public func CBGangHomePinDesc(sys: ref<CyberbaneSystem>, m: ref<CBMapMemory>) -> String {
  return CBTf(n"Cyberbane-GangHomes-PinDesc", [CBFactionLabel(m.a)]);
}
