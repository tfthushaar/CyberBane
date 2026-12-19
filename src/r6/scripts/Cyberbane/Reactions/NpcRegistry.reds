// Cyberbane - NPC registry (spec §9.1)
//
// Holds weak references to NPC puppets, populated by the Entity/Attached Codeware callback. Entries that have gone
// undefined or detached are dropped by Prune on the fast tick, with no detach bookkeeping.

// Upper bound on tracked NPCs. The director only evaluates the nearest handful per tick,
// so this just protects against pathological growth; live NPCs near V always fit.
public func CBRegistryCap() -> Int32 = 200

public class CBNpcRegistry {
  private let m_npcs: array<wref<ScriptedPuppet>>;
  // Whether Add may prune once more before the next tick's own prune.
  private let m_addPruneArmed: Bool;
  // The people right by V (Near), where V was when they were gathered, and when.
  private let m_near: array<wref<ScriptedPuppet>>;
  private let m_nearAt: Vector4;
  private let m_nearUntil: Float;
  // What was looked through since the last report (Report).
  private let m_walks: Int32;
  private let m_walked: Int32;
  private let m_gathers: Int32;

  public func Add(puppet: ref<ScriptedPuppet>) -> Void {
    if !IsDefined(puppet) {
      return;
    }
    if puppet.IsPlayer() {
      return;
    }
    // Nor anything standing in for V: the photo mode's posed copy, a VR stand-in, the inventory paperdoll. They are not
    // people in the street, and the photo mode's copy, taken for one, had its head turned by the crowd reactions.
    if puppet.IsReplacer() || puppet.IsVRReplacer() || puppet.IsPaperdoll() {
      return;
    }
    let pms = GameInstance.GetPhotoModeSystem(puppet.GetGame());
    if IsDefined(pms) && pms.IsPhotoModeActive() {
      return;
    }
    // Hard cap so the registry can never grow without bound in dense crowds. If it is
    // full, prune despawned entries first; only skip the add if it is still full.
    if ArraySize(this.m_npcs) >= CBRegistryCap() {
      if this.m_addPruneArmed {
        this.m_addPruneArmed = false;
        this.PruneNow();
      }
      if ArraySize(this.m_npcs) >= CBRegistryCap() {
        return;
      }
    }
    ArrayPush(this.m_npcs, puppet);
  }

  // Drop weak refs that have gone undefined or detached (despawned / streamed out), so the
  // registry only ever yields NPCs that are still attached to the world. Called once a tick.
  public func Prune() -> Void {
    this.PruneNow();
    this.m_addPruneArmed = true;
  }

  // On a crowded street the registry fills with people far off, and newcomers beside V never got in: the people a
  // conversation, the crowd's fear and everything else are about.
  public func PruneFar(center: Vector4, radius: Float) -> Void {
    if ArraySize(this.m_npcs) < (CBRegistryCap() * 4) / 5 {
      return;
    }
    let r2 = radius * radius;
    let i = 0;
    while i < ArraySize(this.m_npcs) {
      let p = this.m_npcs[i];
      if !IsDefined(p) || !p.IsAttached() || Vector4.DistanceSquared(center, p.GetWorldPosition()) > r2 {
        ArrayErase(this.m_npcs, i);
      } else {
        i += 1;
      }
    }
  }

  // Let Add prune once more. The fast tick calls this every second, including the busy ones on which
  // the Director (and its prune) is skipped, so a full registry still makes room while the world streams.
  public func ArmPrune() -> Void {
    this.m_addPruneArmed = true;
  }

  private func PruneNow() -> Void {
    let i = 0;
    while i < ArraySize(this.m_npcs) {
      if !IsDefined(this.m_npcs[i]) || !this.m_npcs[i].IsAttached() {
        ArrayErase(this.m_npcs, i);
      } else {
        i += 1;
      }
    }
  }

  public func Count() -> Int32 {
    return ArraySize(this.m_npcs);
  }

  // Ask CBNpcSafe of each entry before reading native state from it (see the top of this file).
  public func GetAll() -> array<wref<ScriptedPuppet>> {
    this.m_walks += 1;
    this.m_walked += ArraySize(this.m_npcs);
    return this.m_npcs;
  }

  // The people close enough to V to talk to or lean over, for what asks several times a second who V is facing: the
  // whole list, two hundred people on a busy street, was walked five times a second for somebody within arm's reach.
  // Gathered again twice a second, or once V has moved, from far enough out (RegistryNearRadius) that nobody reaches V in
  // between. The same rule as GetAll: CBNpcSafe before anything native.
  public func Near(sys: ref<CyberbaneSystem>, game: GameInstance, at: Vector4) -> array<wref<ScriptedPuppet>> {
    let now = CBSimNow(game);
    if now < this.m_nearUntil && this.m_nearUntil - now <= CBConfig.RegistryNearSeconds()
       && Vector4.Distance(at, this.m_nearAt) <= CBConfig.RegistryNearMoved() {
      return this.m_near;
    }
    ArrayClear(this.m_near);
    for p in this.m_npcs {
      // Somebody still coming into the world goes in unread: nothing native is asked of them yet, and the caller's own
      // CBNpcSafe lets them in on the same tick the whole list would have.
      if IsDefined(p) && (!CBNpcSafe(sys, p) || Vector4.Distance(at, p.GetWorldPosition()) <= CBConfig.RegistryNearRadius()) {
        ArrayPush(this.m_near, p);
      }
    }
    this.m_nearAt = at;
    this.m_nearUntil = now + CBConfig.RegistryNearSeconds();
    this.m_gathers += 1;
    return this.m_near;
  }

  // Once a minute, in the log at Verbose: how much was looked through, for telling a slow spot from a fast one.
  public func Report() -> Void {
    CBLog.Verbose(n"Perf", s"People looked through in the last minute: \(this.m_walked) in \(this.m_walks) passes, and \(this.m_gathers) gatherings of the people by V. \(this.Count()) around now.");
    this.m_walks = 0;
    this.m_walked = 0;
    this.m_gathers = 0;
  }
}
