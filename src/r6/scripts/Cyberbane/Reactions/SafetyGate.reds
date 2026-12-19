// Cyberbane - Safety Gate (spec §16)
//
// Single authority on whether an NPC may be affected by Cyberbane. This is the
// first-pass gate; the full quest/companion/scene/workspot/braindance checks are
// spike S-13 and are layered in as those detections are verified. When in doubt,
// return false (do nothing) - that is the safe default the whole spec is built on.

public abstract class CBSafetyGate {
  public static func CanAffect(puppet: ref<ScriptedPuppet>) -> Bool {
    return CBSafetyGate.Check(puppet, true, true, CBConfig.QuestSpawnClearance());
  }

  // Street talk (Reactions/StreetTalk.reds).
  public static func CanTalkTo(puppet: ref<ScriptedPuppet>) -> Bool {
    return CBSafetyGate.Check(puppet, false, false, CBConfig.TalkTrackedClearance());
  }

  public static func Check(puppet: ref<ScriptedPuppet>, workspots: Bool, interiors: Bool, trackedRadius: Float) -> Bool {
    if !IsDefined(puppet) {
      return false;
    }
    if puppet.IsPlayer() {
      return false;
    }
    // A stand-in for V (photo mode's copy, VR, the paperdoll) is never somebody to react to V.
    if puppet.IsReplacer() || puppet.IsVRReplacer() || puppet.IsPaperdoll() {
      return false;
    }
    // Not fully in the world: just streamed in, or on its way out. Every reaction that passes this
    // gate goes on to call into the NPC's components, which is only safe on an attached entity.
    if !puppet.IsAttached() {
      return false;
    }
    if puppet.IsDead() {
      return false;
    }
    // The police system's own units are the police system's (Core/WorldState.reds, CBPoliceChaseUnit).
    if CBPoliceChaseUnit(puppet) {
      return false;
    }
    if puppet.IsQuest() {
      return false;   // never touch quest NPCs (spec §16.1)
    }
    // Nor anybody the story wrote. IsQuest is only set on some of them: a gig's contact such as Alan in Treating
    // Symptoms is not flagged, and was turned hostile mid-conversation.
    // Another mod's story is a story too: its people are known by record (CBAnotherModsRecord).
    if puppet.cbAuthoredState == 0 {
      let rec = puppet.GetRecordID();
      puppet.cbAuthoredState = CBRecordIsUniqueCharacter(rec) || CBAnotherModsRecord(rec) ? 1 : 2;
    }
    if puppet.cbAuthoredState == 1 {
      return false;
    }
    // Playing a part in one of the game's scenes or conversations, whoever put them there (the game's own test,
    // sceneSystem.script): a quest's scene, an ambient one, another mod's (Personal Mechanics runs its shop as a scene
    // on the mechanic). Anything Cyberbane gave them would cut across it.
    if CBInGameScene(puppet.GetGame(), puppet.GetEntityID()) {
      return false;
    }
    // Standing at the job V is tracking: part of somebody else's story, whoever they are. This
    // covers crowd fear, morale, fleeing and hostility on sight alike, wherever V is.
    let sysGate = CyberbaneSystem.Get(puppet.GetGame());
    if IsDefined(sysGate) && sysGate.NearTrackedPins(puppet.GetWorldPosition(), trackedRadius) {
      return false;
    }
    if puppet.IsPlayerCompanion() {
      return false;   // never touch companions / crew (spec §16.1)
    }
    // V's own people, by the tag they came with, even once the follower role is off: one of V's crew walking home, or a
    // friendly gang's people lent to V (Reactions/Crew.reds, Reactions/Allies.reds).
    let desGate = GameInstance.GetDynamicEntitySystem();
    if IsDefined(desGate) && (desGate.IsTagged(puppet.GetEntityID(), n"CB_Own") || desGate.IsTagged(puppet.GetEntityID(), n"CB_Follower")
                              || CBCrewPostedTag(desGate, puppet.GetEntityID())) {
      return false;
    }
    // Somebody another mod put in the world and runs itself (CBAnotherModsPerson).
    if IsDefined(desGate) && CBAnotherModsPerson(desGate, puppet.GetEntityID()) {
      return false;
    }
    if puppet.IsVendor() {
      return false;   // leave vendors and their transactions alone (spec §16)
    }
    // NPCs driving a workspot are usually in a scripted beat (scenes, sitting,
    // leaning, performances). Safe default: leave them be (spec §16, S-13).
    let ws = GameInstance.GetWorkspotSystem(puppet.GetGame());
    // Not somebody standing in our hands-up pose (Spawn/LivingStreet.reds, HandsUp): held by it the way they were held
    // by an order before there was a pose, so whatever reached them then reaches them now (sparing them is scored). Another
    // mod's pose (Hands Up) stays somebody else's beat, left alone as it always was.
    if workspots && IsDefined(ws) && ws.IsActorInWorkspot(puppet) && !EntityID.IsDefined(puppet.cbPoseId) {
      return false;
    }
    // Somewhere the game protects, and indoors with it. This is the game's test, and it is per NPC rather than per
    // player: people inside a bar are left alone while the crowd on the pavement outside still reacts.
    if interiors && CBNpcInSafeInterior(puppet) {
      return false;
    }
    // The rest of S-13 is covered elsewhere: the story's own people above (cbAuthoredState), V in a braindance or
    // cyberspace by the story hold (Core/StoryHold.reds), the job V is tracking by its pins above.
    return true;
  }
}

// Is this somebody in one of the game's scenes or conversations right now? The question the game asks itself before a
// conversation may be skipped or an expression played (sceneSystem.script, reactionComponent.script).
public func CBInGameScene(game: GameInstance, id: EntityID) -> Bool {
  let scenes = GameInstance.GetSceneSystem(game);
  let si = IsDefined(scenes) ? scenes.GetScriptInterface() : null;
  return IsDefined(si) && (si.IsEntityInDialogue(id) || si.IsEntityInScene(id));
}

// People another mod's story puts in the world from records of its own, known by record so they are left alone even
// before their scene starts: Personal Mechanics' mechanics (its quest phases spawn them as ordinary civilians with no
// vendor ID and no tags). A compare of ids, so nothing is read when the mod is not installed.
public func CBAnotherModsRecord(rec: TweakDBID) -> Bool {
  return rec == t"Character.miguel" || rec == t"Character.mec_cc" || rec == t"Character.mec_glen"
      || rec == t"Character.mec_jig" || rec == t"Character.mec_norte" || rec == t"Character.mec_badland"
      || rec == t"Character.mec_rr" || rec == t"Character.mec_sdm" || rec == t"Character.mec_wat"
      || rec == t"Character.mec_pac";
}

// Whether this NPC's record is one the story wrote (or another mod's story did): 0 not yet known, 1 yes, 2 no.
@addField(ScriptedPuppet)
public let cbAuthoredState: Int32;
