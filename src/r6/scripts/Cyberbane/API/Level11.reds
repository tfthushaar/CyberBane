// The extension API's level 11 (CyberbaneAPI, "API level 11"): one of an add-on's people by their body, for a job that
// needs them alive (Corpo's Lift).

public func CBApiBodyGone() -> Int32 = 0       // removed, or never one of an add-on's
public func CBApiBodyUp() -> Int32 = 1         // standing
public func CBApiBodyDown() -> Int32 = 2       // on the ground and breathing, carried or lying
public func CBApiBodyDead() -> Int32 = 3
public func CBApiBodyAway() -> Int32 = 4       // out of the world for now, V a street or more off

public func CBApiBodyState(game: GameInstance, body: EntityID, out at: Vector4) -> Int32 {
  let des = GameInstance.GetDynamicEntitySystem();
  if !IsDefined(des) || !EntityID.IsDefined(body) || !des.IsManaged(body) || !des.IsTagged(body, n"CB_Api") {
    return CBApiBodyGone();
  }
  let p = GameInstance.FindEntityByID(game, body) as ScriptedPuppet;
  if !CBEntityReadable(p) {
    return CBApiBodyAway();
  }
  at = p.GetWorldPosition();
  if p.IsDead() {
    return CBApiBodyDead();
  }
  return CBIsDown(p) ? CBApiBodyDown() : CBApiBodyUp();
}

// Off the street, by the rules every removal goes by (CBRemoveOne): out of V's sight, and one on the ground only once V has
// left them behind. True once they are gone; false for "not now".
public func CBApiLetBodyGo(game: GameInstance, body: EntityID) -> Bool {
  let des = GameInstance.GetDynamicEntitySystem();
  if !IsDefined(des) || !CBWorldStable(game) {
    return false;
  }
  // One taken away while out of the world loses the add-on's tag before the game forgets them (CBOrphanOffLists): gone too.
  if !des.IsManaged(body) || !des.IsTagged(body, n"CB_Api") {
    return true;
  }
  return CBRemoveOne(game, des, body, false, true);
}
