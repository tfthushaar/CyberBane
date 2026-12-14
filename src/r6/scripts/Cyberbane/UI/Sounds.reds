// Cyberbane - Sounds
//
// Cyberbane can only use sounds the game already has, and plays them the ways the game does: an interface sound through
// the audio system with no entity (the phone's typing, a pin on the map, loot, a perk bought), a voice line from
// a person's own voice (GameObject.PlayVoiceOver, so each sounds like who they are; only lines their voice has, see
// CBVoiceLineFor), and a car's own horn (VehicleObject.ToggleHorn, on and off a moment later).

public func CBSoundsOn() -> Bool {
  let rt = CyberbaneRuntime.Get();
  return !IsDefined(rt) || !rt.HasSettings() || rt.GetSettings().sounds;
}

// Real seconds, the clock the cooldowns run on.
func CBSoundNow(game: GameInstance) -> Float {
  let ts = GameInstance.GetTimeSystem(game);
  return IsDefined(ts) ? EngineTime.ToFloat(ts.GetSimTime()) : 0.0;
}

// May a sound with this key play now? Marks it played when it may.
public func CBSoundMay(game: GameInstance, key: CName, cooldown: Float) -> Bool {
  if CBPlayerInScene(game) || CBStoryHoldNow(game) {
    return false;
  }
  let rt = CyberbaneRuntime.Get();
  if !IsDefined(rt) {
    return false;
  }
  let now = CBSoundNow(game);
  let i = 0;
  while i < ArraySize(rt.soundKey) {
    if Equals(rt.soundKey[i], key) {
      if rt.soundAt[i] > 0.0 && now >= rt.soundAt[i] && now - rt.soundAt[i] < cooldown {
        return false;
      }
      rt.soundAt[i] = now;
      return true;
    }
    i += 1;
  }
  ArrayPush(rt.soundKey, key);
  ArrayPush(rt.soundAt, now);
  return true;
}

// The game's interface sounds that keep playing until the game sends their stop: each is started by something that ends
// later (a call coming in, a map time skip, a loading bar, a scroll) and stopped by that end, the ring by
// ui_phone_incoming_call_stop when the call is picked up, refused or over (phoneSystem.script, OnPickupPhone).
public func CBSoundLoopsUntilStopped(name: CName) -> Bool {
  return Equals(name, n"ui_phone_incoming_call") || Equals(name, n"ui_phone_initiation_call")
      || Equals(name, n"ui_loading_bar") || Equals(name, n"ui_main_menu_loop")
      || Equals(name, n"ui_menu_map_timeskip") || Equals(name, n"ui_menu_scrolling")
      || Equals(name, n"ui_main_menu_cc_loading") || Equals(name, n"ui_main_menu_cc_confirmation_screen_open");
}

// An interface sound, heard wherever V is. Only ever one that ends on its own.
public func CBUiSound(game: GameInstance, name: CName, key: CName, cooldown: Float) -> Bool {
  if CBSoundLoopsUntilStopped(name) {
    CBLog.Warn(n"Sounds", s"Refused \(NameToString(name)): it plays until the game stops it, and nothing would.");
    return false;
  }
  if !CBSoundsOn() || !CBSoundMay(game, key, cooldown) {
    return false;
  }
  let audio = GameInstance.GetAudioSystem(game);
  if !IsDefined(audio) {
    return false;
  }
  CBTrace("sound: one of the game's interface sounds");
  audio.Play(name);
  return true;
}

// ---- Which lines a person's voice can say ---------------------------------------------------------------------------
//
// PlayVoiceOver plays a line only when it is one of the speaker's voice's lines, and plays nothing at all otherwise. The
// game's audio metadata gives every voice its set (the voice context maps); the voice is the one on the person's
// voiceset component (combatVoSettingsName). The engine picks which recording of a line to play, so a line is always
// asked for by its plain name, never one of its _var_N recordings. Every voice line of Cyberbane's goes through
// CBVoicePlay, after CBVoiceLineFor has picked a line this voice has.

public func CBVoiceNone() -> Int32 = 0        // null_voice, the sasquatch: nothing Cyberbane asks for
public func CBVoiceCrowd() -> Int32 = 1       // the city's civilians
public func CBVoiceStreet() -> Int32 = 2      // gangs, scavengers, fixers, NCPD, security, and the voices built on theirs
public func CBVoiceNamed() -> Int32 = 3       // the story's people, and Adam Smasher
public func CBVoiceSceneOnly() -> Int32 = 4   // voices made for scenes alone (Hanako, the generic quest voice)
public func CBVoiceOfV() -> Int32 = 5

// The game's own voices for the story's people (their voices use the quest combat set).
func CBVoiceIsNamed(name: String) -> Bool {
  let named = ";bob_voice;carol_voice;cassidy_voice;claire_voice;dozy_voice;dumdum_voice;grayson_voice;haru_kasai_voice;"
    + "jackie_voice;judy_voice;mateo_voice;mitch_voice;panam_voice;placide_voice;quest_combat_voice;rogue_voice;"
    + "roxanne_voice;santiago_voice;saul_voice;sobchak_voice;takemura_voice;teddy_voice;thompson_voice;tom_voice;"
    + "weyland_voice;woodman_voice;ziggy_voice;smasher_voice;";
  return StrContains(named, ";" + name + ";");
}

@addField(ScriptedPuppet)
public let cbVoiceRead: Bool;
@addField(ScriptedPuppet)
public let cbVoiceFamily: Int32;
@addField(ScriptedPuppet)
public let cbVoiceName: CName;
// When they last said a greeting through Cyberbane, in sim seconds.
@addField(ScriptedPuppet)
public let cbGreetedAt: Float;

// Their voice, read once while they are in the world. Somebody with no voiceset component (or one that names no voice)
// is taken by what they are: the crowd speaks with a civilian's voice, everybody else with the street's.
public func CBVoiceFamilyOf(npc: ref<ScriptedPuppet>) -> Int32 {
  if !IsDefined(npc) {
    return CBVoiceNone();
  }
  if npc.cbVoiceRead {
    return npc.cbVoiceFamily;
  }
  let name = n"";
  let comps = npc.GetComponents();
  for c in comps {
    let vs = c as VoicesetComponent;
    if IsDefined(vs) && IsNameValid(vs.combatVoSettingsName) {
      name = vs.combatVoSettingsName;
    }
  }
  let s = NameToString(name);
  let family = CBVoiceStreet();
  if StrLen(s) == 0 || Equals(s, "None") {
    family = npc.IsCrowd() || npc.IsCharacterCivilian() ? CBVoiceCrowd() : CBVoiceStreet();
  } else {
    if Equals(s, "v_voice") {
      family = CBVoiceOfV();
    } else {
      if Equals(s, "null_voice") || Equals(s, "sasquatch_voice") {
        family = CBVoiceNone();
      } else {
        if StrBeginsWith(s, "generic_civilian") {
          family = CBVoiceCrowd();
        } else {
          if Equals(s, "hanako_voice") || Equals(s, "quest_voice") {
            family = CBVoiceSceneOnly();
          } else {
            if CBVoiceIsNamed(s) {
              family = CBVoiceNamed();
            }
          }
        }
      }
    }
  }
  npc.cbVoiceRead = true;
  npc.cbVoiceFamily = family;
  npc.cbVoiceName = name;
  return family;
}

// Is this one of the lines this family of voice has? Only the lines Cyberbane asks for are listed; the sets are the
// game's (civilians_vo_context, npc_combat_vo_context with the NCPD's and security's copies, quest_combat_context,
// scene_context).
public func CBVoiceGivesIn() -> CName = n"cb_gives_in"

public func CBVoiceHas(family: Int32, line: CName) -> Bool {
  let every = Equals(line, n"urge") || Equals(line, n"return_answer") || Equals(line, n"interrupt");
  if family == CBVoiceSceneOnly() || family == CBVoiceOfV() {
    return every;
  }
  if family == CBVoiceNone() {
    return false;
  }
  let fights = every || Equals(line, n"greeting") || Equals(line, n"bump") || Equals(line, n"danger")
            || Equals(line, n"start_combat") || Equals(line, n"battlecry_curse") || Equals(line, n"battlecry_morale");
  if family == CBVoiceCrowd() {
    return fights || Equals(line, n"fear_beg") || Equals(line, n"fear_foll") || Equals(line, n"fear_run")
        || Equals(line, n"rep_final_warning") || Equals(line, n"stlh_curious") || Equals(line, n"crowd_combat")
        || Equals(line, n"pedestrian_hit");
  }
  if family == CBVoiceStreet() {
    return fights || Equals(line, n"rep_ask_to_leave") || Equals(line, n"rep_ask_to_holster")
        || Equals(line, n"rep_final_warning") || Equals(line, n"rep_complies") || Equals(line, n"stlh_call")
        || Equals(line, n"stlh_curious") || Equals(line, n"squad_member_died");
  }
  // CBVoiceNamed
  return fights || Equals(line, n"enemy_warning") || Equals(line, n"elite_warning") || Equals(line, n"heavy_warning")
      || Equals(line, n"netrunner_warning") || Equals(line, n"sniper_warning") || Equals(line, n"combat_ended")
      || Equals(line, n"coop_reports_kill") || Equals(line, n"coop_praise") || Equals(line, n"hurry_up");
}

// The line this person says for `line`: the line itself when their voice has it, else one of theirs that means the same,
// else n"" (nothing they could say means it, so nothing is said). A warning of what is coming is, in a crowd or street
// voice, their general alarm; nothing else stands in, because a line that says something else is worse than none.
public func CBVoiceLineFor(npc: ref<ScriptedPuppet>, line: CName) -> CName {
  if !IsNameValid(line) {
    return n"";
  }
  let family = CBVoiceFamilyOf(npc);
  if CBVoiceHas(family, line) {
    return line;
  }
  let warning = Equals(line, n"enemy_warning") || Equals(line, n"elite_warning") || Equals(line, n"heavy_warning")
             || Equals(line, n"netrunner_warning") || Equals(line, n"sniper_warning");
  if warning && CBVoiceHas(family, n"danger") {
    return n"danger";
  }
  // Giving in ("okay, okay, I'm going"): a gang voice has it as rep_complies, a crowd voice only as its frightened
  // fear_beg. Not a line of the game's own name, so it never matches above.
  if Equals(line, CBVoiceGivesIn()) {
    if CBVoiceHas(family, n"rep_complies") {
      return n"rep_complies";
    }
    if CBVoiceHas(family, n"fear_beg") {
      return n"fear_beg";
    }
  }
  return n"";
}

// The engine's own limits on a greeting (civilian_vo_limits, combat_vo_limits): a civilian greets once in 10 seconds,
// and only one civilian with the same voice in 45; a street voice once in 2. A greeting asked for inside those is
// refused by the engine without a sound, so it is not asked for.
func CBVoiceGreetFree(game: GameInstance, npc: ref<ScriptedPuppet>) -> Bool {
  let now = CBSoundNow(game);
  let crowd = CBVoiceFamilyOf(npc) == CBVoiceCrowd();
  let own = crowd ? CBConfig.VoiceGreetCrowdRepeat() : CBConfig.VoiceGreetStreetRepeat();
  if npc.cbGreetedAt > 0.0 && now >= npc.cbGreetedAt && now - npc.cbGreetedAt < own {
    return false;
  }
  if crowd && !CBSoundMay(game, StringToName("CBGreet_" + NameToString(npc.cbVoiceName)), CBConfig.VoiceGreetCrowdShared()) {
    return false;
  }
  npc.cbGreetedAt = now;
  return true;
}

// Lets a crowd person's voiceset lines through for one of Cyberbane's lines (Reactions/StreetTalk.reds hushes the one V
// talks to), and switches them off again once the last line opened for has had its time.
@addField(ScriptedPuppet)
public let cbVoiceOpenUntil: Float;

public class CBVoiceReHush extends DelayCallback {
  public let npc: wref<ScriptedPuppet>;
  public func Call() -> Void {
    let p = this.npc;
    if !IsDefined(p) || !p.IsAttached() || !p.cbTalkPartner || !p.cbTalkHushedLines {
      return;
    }
    // A later line pushed the time on: its own callback closes it.
    if CBSoundNow(p.GetGame()) + 0.05 < p.cbVoiceOpenUntil {
      return;
    }
    let quiet = new entChangeVoicesetStateEvent();
    quiet.enableVoicesetLines = false;
    quiet.enableVoicesetGrunts = true;
    p.QueueEvent(quiet);
  }
}

// Says `said`, a line already picked by CBVoiceLineFor, in this person's voice. True when it was asked for.
public func CBVoicePlay(game: GameInstance, npc: ref<ScriptedPuppet>, said: CName) -> Bool {
  if !IsNameValid(said) || !IsDefined(npc) || !npc.IsAttached() || npc.IsDead() {
    return false;
  }
  if Equals(said, n"greeting") && !CBVoiceGreetFree(game, npc) {
    return false;
  }
  if npc.cbTalkHushedLines {
    let open = new entChangeVoicesetStateEvent();
    open.enableVoicesetLines = true;
    open.enableVoicesetGrunts = true;
    npc.QueueEvent(open);
    npc.cbVoiceOpenUntil = CBSoundNow(game) + CBConfig.TalkVoiceLinesOpen();
    let ds = GameInstance.GetDelaySystem(game);
    if IsDefined(ds) {
      let back = new CBVoiceReHush();
      back.npc = npc;
      ds.DelayCallback(back, CBConfig.TalkVoiceLinesOpen(), false);
    }
  }
  CBTrace("voice: one of the game's voice lines from this person, for one of Cyberbane's moments");
  GameObject.PlayVoiceOver(npc, said, n"Scripts:CBStreetTalk");
  return true;
}

// A line in this person's own voice, when their voice has it (or a line that means the same). True when it was said.
public func CBVoiceLine(sys: ref<CyberbaneSystem>, game: GameInstance, npc: wref<ScriptedPuppet>, line: CName) -> Bool {
  if !CBVoicesOn() || !CBNpcSafe(sys, npc) || npc.IsDead() {
    return false;
  }
  let p: ref<ScriptedPuppet> = npc;
  return CBVoicePlay(game, p, CBVoiceLineFor(p, line));
}

// A line in this person's own voice. `second`, when given, is said instead half the time: two lines a moment can use.
// The other is tried when their voice lacks the one picked; the moment's cooldown is only spent on a line that is said.
public func CBVoice(sys: ref<CyberbaneSystem>, game: GameInstance, npc: wref<ScriptedPuppet>, line: CName, key: CName,
                    cooldown: Float, opt second: CName) -> Bool {
  if !CBVoicesOn() || !CBNpcSafe(sys, npc) || npc.IsDead() {
    return false;
  }
  let p: ref<ScriptedPuppet> = npc;
  let first = IsNameValid(second) && RandF() < 0.5 ? second : line;
  let other = Equals(first, line) ? second : line;
  let said = CBVoiceLineFor(p, first);
  if !IsNameValid(said) {
    said = CBVoiceLineFor(p, other);
  }
  if !IsNameValid(said) || !CBSoundMay(game, key, cooldown) {
    return false;
  }
  return CBVoicePlay(game, p, said);
}

// The nearest standing person with this tag says it.
public func CBVoiceNearest(sys: ref<CyberbaneSystem>, game: GameInstance, tag: CName, within: Float, line: CName, key: CName,
                           cooldown: Float, opt second: CName) -> Bool {
  let p = CBNearestTagged(sys, game, tag, within);
  return IsDefined(p) && CBVoice(sys, game, p, line, key, cooldown, second);
}

// A car's horn as it pulls up: on now, off a moment later (DelaySystem, the next safe frame for anything it touches).
public class CBHornOffCallback extends DelayCallback {
  public let car: wref<VehicleObject>;
  public func Call() -> Void {
    if IsDefined(this.car) && this.car.IsAttached() {
      this.car.ToggleHorn(false);
    }
  }
}

public func CBCarHorn(game: GameInstance, car: wref<VehicleObject>, key: CName, cooldown: Float) -> Bool {
  if !CBSoundsOn() || !IsDefined(car) || !car.IsAttached() || !CBSoundMay(game, key, cooldown) {
    return false;
  }
  let ds = GameInstance.GetDelaySystem(game);
  if !IsDefined(ds) {
    return false;
  }
  CBTrace("sound: a car of ours sounds its horn");
  car.ToggleHorn(true);
  let off = new CBHornOffCallback();
  off.car = car;
  ds.DelayCallback(off, 0.7, false);
  return true;
}

// ---- The moments ----------------------------------------------------------------------------------------------------

// An apex squad is coming: the game's sting for being marked for MaxTac.
public func CBApexWarningSound(game: GameInstance) -> Void {
  let rt = CyberbaneRuntime.Get();
  if IsDefined(rt) && rt.HasSettings() && !rt.GetSettings().apexArrivalSound {
    return;
  }
  CBUiSound(game, n"gmp_ui_prevention_player_marked_psycho", n"ApexWarning", 30.0);
}

// V's crew warns V of what has just turned up, in their own voices: an apex squad, a heavy, a netrunner, a crew.
public func CBCrewWarnVoice(sys: ref<CyberbaneSystem>, game: GameInstance, line: CName) -> Void {
  let book = CBCrewBook.Get(game);
  if !IsDefined(book) || book.OutCount() == 0 {
    return;
  }
  let i = 0;
  while i < book.OutCount() {
    if book.outSeen[i] && !book.outDown[i] {
      let p = GameInstance.FindEntityByID(game, book.outBody[i]) as ScriptedPuppet;
      if CBNpcSafe(sys, p) && CBStillStanding(p) {
        CBVoice(sys, game, p, line, n"CrewWarn", 25.0);
        return;
      }
    }
    i += 1;
  }
}

// The warning a crew member gives for this enemy: an apex squad's, a heavy's, a netrunner's, a sniper's, else "danger".
public func CBEnemyWarning(game: GameInstance, des: ref<DynamicEntitySystem>, p: ref<ScriptedPuppet>) -> CName {
  if !IsDefined(p) {
    return n"danger";
  }
  if IsDefined(des) && des.IsTagged(p.GetEntityID(), n"CB_Apex") {
    return n"elite_warning";
  }
  let rec = p.GetRecordID();
  let name = TDBID.ToStringDEBUG(rec);
  if StrContains(name, "sniper") {
    return n"sniper_warning";
  }
  if StrContains(name, "netrunner") {
    return n"netrunner_warning";
  }
  let role: ECBApexRole;
  if CBArchetypeRole(CBRecordArchetype(rec), role) {
    if Equals(role, ECBApexRole.Tank) { return n"heavy_warning"; }
    if Equals(role, ECBApexRole.Netrunner) { return n"netrunner_warning"; }
  }
  return n"danger";
}

// Somebody of ours just turned up near V: hunters shout as they come round the corner, so V hears them first, and V's crew
// says what they are.
public func CBArrivalVoices(sys: ref<CyberbaneSystem>, game: GameInstance, tag: CName) -> Void {
  CBVoiceNearest(sys, game, tag, 60.0, n"start_combat", n"HuntersShout", 20.0);
  if Equals(tag, n"CB_Apex") {
    CBCrewWarnVoice(sys, game, n"elite_warning");
  } else {
    CBCrewWarnVoice(sys, game, n"danger");
  }
}
