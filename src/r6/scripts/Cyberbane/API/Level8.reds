// Cyberbane - extension API level 8
//
// People of an add-on's for hire: somebody of a group it asked for (RequestGroup) joins V's crew as they stand there, with
// their own record and look and a name of their own, as anybody asked on the street does. The statics are on CyberbaneAPI.

// One of an add-on's people, there for the add-on's own reason. A post's people (RequestPost) are the street's, and are
// asked along like anybody (Reactions/Crew.reds, CBCrewStreetRecruitLine).
public func CBApiSpokenFor(game: GameInstance, id: EntityID) -> Bool {
  let reg = CBApiRequests.Get(game);
  let des = GameInstance.GetDynamicEntitySystem();
  if !IsDefined(reg) || !IsDefined(des) {
    return false;
  }
  let handle = reg.HandleOf(des, id);
  return handle > 0 && !CBApiIsPost(game, handle);
}

public func CBApiHireFromGroup(game: GameInstance, group: Int32, body: EntityID, loyalty: Int32, wins: Int32) -> Int32 {
  let sys = CyberbaneSystem.Get(game);
  let reg = CBApiRequests.Get(game);
  let des = GameInstance.GetDynamicEntitySystem();
  if !IsDefined(sys) || !IsDefined(reg) || !IsDefined(des) || group <= 0 || reg.HandleOf(des, body) != group
     || StrLen(CBCrewNoRoomWhy(game)) > 0 {
    return 0;
  }
  let npc = GameInstance.FindEntityByID(game, body) as ScriptedPuppet;
  if !CBNpcSafe(sys, npc) || !CBStillStanding(npc) {
    return 0;
  }
  let m = CBCrewTakeBody(sys, game, npc, CBRecordFactionOf(game, npc.GetRecordID()), Clamp(loyalty, 0, 100));
  if !IsDefined(m) {
    return 0;
  }
  m.wins = Max(wins, 0);
  CBCrewJoined(sys, game, m, CBT(n"Cyberbane-Crew-MoneySInIMYours"));
  // Theirs no longer: this body walks off, so a call for the crew never puts a second one of them beside it. Asked
  // already, as far as Cyberbane's own street line goes.
  CBCrewStreetMarkAsked(CBCrewBook.Get(game), npc);
  let leaving: array<EntityID>;
  ArrayPush(leaving, body);
  CBRemoveIdsSafe(game, leaving, true, true, CBApiGroupTag(group));
  CBLog.Info(n"Crew", s"One of an add-on's people was hired into V's crew (group \(group)).");
  return m.id;
}
