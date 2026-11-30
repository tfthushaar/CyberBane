// Cyberbane - The threat bars (spec §12)
//
// A stack of bars across the top of the screen, one per enemy that is actually somebody: a
// Rival shows their name, and each member of an apex squad shows their role. The point is that
// you can tell at a glance which of the people shooting at you is a Rival, which four are the
// apex squad, and which are ordinary crew with no bar at all.

// One bar: a line of text with a health track under it.
public class CBThreatRow {
  public let root: ref<inkCanvas>;
  public let fill: ref<inkRectangle>;
  public let text: ref<inkText>;
}

public class CBThreatBar {
  private let m_rows: array<ref<CBThreatRow>>;
  private let m_built: Bool;
  // One line above the bars while a hunt is on: who is after V and what they know
  // (Spawn/Hunt.reds, CBHuntStatusLine). The game shows the police the same way.
  private let m_status: ref<inkText>;
  // The line is the game's icon for whoever it is about, then the words, centred together (CBHuntLineIcon).
  private let m_line: ref<inkHorizontalPanel>;
  private let m_icon: ref<inkImage>;
  private let m_iconRec: TweakDBID;
  // Parallel arrays rather than one struct per entry, for the same reason the rest of the mod
  // does it: nothing here is ever nested inside a persistent class.
  private let m_targets: array<wref<ScriptedPuppet>>;
  private let m_ids: array<EntityID>;
  private let m_labels: array<String>;
  // In the fight yet: a bar goes up once they are, the way the game raises its boss bar, and stays up after.
  private let m_fought: array<Bool>;
  // The Rival on the game's own boss bar (UI/BossBar.reds): asked for, and taken by the bar. Only a Rival the bar took
  // leaves Cyberbane's rows, so one it never took (a HUD without it, a boss of the game's own on it) keeps theirs.
  private let m_gameBarId: EntityID;
  private let m_gameBarAck: EntityID;
  // Kept so Build can measure the screen. Build is reached from Track, which has no
  // GameInstance of its own, and Update sets this before anything can need it.
  private let m_game: GameInstance;

  private func EnsureBuilt() -> Bool {
    if this.m_built && ArraySize(this.m_rows) > 0 {
      return true;
    }
    let ink = GameInstance.GetInkSystem();
    if !IsDefined(ink) {
      return false;
    }
    let layer = ink.GetLayer(n"inkHUDLayer");
    if !IsDefined(layer) {
      return false;
    }
    let win = layer.GetVirtualWindow();
    if !IsDefined(win) {
      return false;
    }
    this.Build(win);
    return this.m_built;
  }

  private func Build(win: wref<inkCompoundWidget>) -> Void {
    // The line and bars an earlier session left on the HUD layer, first.
    let strays = CBHideStrayHudWidgets(win, n"cyberbaneHuntStatus", n"cyberbaneThreatRow")
               + CBHideStrayHudWidgets(win, n"cyberbaneHuntLine", n"cyberbaneHuntLine");
    if strays > 0 {
      CBLog.Info(n"UI", s"Took \(strays) hunt lines and bars left over from an earlier session off the screen.");
    }
    let font = "base\\gameplay\\gui\\fonts\\raj\\raj.inkfontfamily";
    let width = CBConfig.ThreatBarWidth();
    let stride = CBConfig.ThreatBarRowStride();
    // Same fit as the Hub, for the same reason: these rows are authored in 1080p units and the ink space is not always
    // that big.
    let scale = CBHudScale(this.m_game);
    stride *= scale;
    // The last session's, taken up again: each load built a new line and set of bars beside the hidden ones, a few more
    // widgets on the HUD layer every reload for the rest of the game (crash rule 11: nothing builds up).
    if this.Adopt(win, scale, stride, width) {
      CBLog.Info(n"UI", "Threat bars taken up again from the HUD layer.");
      this.m_built = true;
      return;
    }

    let line = new inkHorizontalPanel();
    line.SetName(n"cyberbaneHuntLine");
    line.SetAnchor(inkEAnchor.TopCenter);
    line.SetAnchorPoint(new Vector2(0.5, 0.0));
    line.SetFitToContent(true);
    line.SetMargin(new inkMargin(0.0, MaxF(CBConfig.ThreatBarTopMargin() - 34.0, 8.0) * scale, 0.0, 0.0));
    line.SetRenderTransformPivot(new Vector2(0.5, 0.0));
    line.SetScale(new Vector2(scale, scale));
    line.SetVisible(false);
    let icon = new inkImage();
    icon.SetName(n"cyberbaneHuntIcon");
    icon.SetSize(new Vector2(CBConfig.HuntIconSize(), CBConfig.HuntIconSize()));
    icon.SetVAlign(inkEVerticalAlign.Center);
    icon.SetMargin(new inkMargin(0.0, 0.0, 8.0, 0.0));
    icon.SetTintColor(new HDRColor(0.88, 0.26, 0.29, 1.0));
    icon.Reparent(line);
    let status = new inkText();
    status.SetName(n"cyberbaneHuntStatus");
    status.SetFontFamily(font);
    status.SetFontStyle(n"Medium");
    status.SetFontSize(20);
    status.SetLetterCase(textLetterCase.UpperCase);
    status.SetVAlign(inkEVerticalAlign.Center);
    status.SetTintColor(new HDRColor(0.88, 0.26, 0.29, 1.0));
    status.SetText("");
    status.Reparent(line);
    line.Reparent(win);
    this.m_line = line;
    this.m_icon = icon;
    this.m_iconRec = TDBID.None();
    this.m_status = status;

    let i = 0;
    while i < CBConfig.ThreatBarRows() {
      let root = new inkCanvas();
      root.SetName(n"cyberbaneThreatRow");
      root.SetAnchor(inkEAnchor.TopCenter);
      root.SetAnchorPoint(new Vector2(0.5, 0.0));
      root.SetMargin(new inkMargin(0.0, CBConfig.ThreatBarTopMargin() * scale + Cast<Float>(i) * stride,
                                   0.0, 0.0));
      root.SetSize(new Vector2(width, stride));
      root.SetVisible(false);
      // Top-centre anchored, so scale about the top middle to keep the stack where it is.
      root.SetRenderTransformPivot(new Vector2(0.5, 0.0));
      root.SetScale(new Vector2(scale, scale));

      let text = new inkText();
      text.SetFontFamily(font);
      text.SetFontSize(18);
      text.SetAnchor(inkEAnchor.TopLeft);
      text.SetTintColor(new HDRColor(0.92, 0.93, 0.95, 1.0));
      text.SetText("");
      text.Reparent(root);

      // The track, then the fill on top of it.
      let track = new inkRectangle();
      track.SetAnchor(inkEAnchor.TopLeft);
      track.SetMargin(new inkMargin(0.0, 24.0, 0.0, 0.0));
      track.SetSize(new Vector2(width, 6.0));
      track.SetTintColor(new HDRColor(0.10, 0.03, 0.04, 0.85));   // already flat
      track.Reparent(root);

      let fill = new inkRectangle();
      fill.SetAnchor(inkEAnchor.TopLeft);
      fill.SetMargin(new inkMargin(0.0, 24.0, 0.0, 0.0));
      fill.SetSize(new Vector2(width, 6.0));
      fill.SetTintColor(new HDRColor(0.88, 0.26, 0.29, 1.0));
      fill.Reparent(root);

      root.Reparent(win);

      let row = new CBThreatRow();
      row.root = root;
      row.fill = fill;
      row.text = text;
      ArrayPush(this.m_rows, row);
      i += 1;
    }
    this.m_built = true;
  }

  // The line and bars of an earlier session, still on the HUD layer, made ours again: the shape Build makes (a canvas
  // per row holding its text, track and fill, in that order), laid out again for this screen.
  private func Adopt(win: wref<inkCompoundWidget>, scale: Float, stride: Float, width: Float) -> Bool {
    let line: ref<inkHorizontalPanel>;
    let roots: array<ref<inkCanvas>>;
    let count = win.GetNumChildren();
    let i = 0;
    while i < count {
      let child = win.GetWidgetByIndex(i);
      if IsDefined(child) {
        if !IsDefined(line) && Equals(child.GetName(), n"cyberbaneHuntLine") {
          let panel = child as inkHorizontalPanel;
          if IsDefined(panel) && panel.GetNumChildren() >= 2 {
            line = panel;
          }
        }
        if ArraySize(roots) < CBConfig.ThreatBarRows() && Equals(child.GetName(), n"cyberbaneThreatRow") {
          let canvas = child as inkCanvas;
          if IsDefined(canvas) && canvas.GetNumChildren() >= 3 {
            ArrayPush(roots, canvas);
          }
        }
      }
      i += 1;
    }
    let icon = IsDefined(line) ? line.GetWidgetByIndex(0) as inkImage : null;
    let status = IsDefined(line) ? line.GetWidgetByIndex(1) as inkText : null;
    if !IsDefined(icon) || !IsDefined(status) || ArraySize(roots) < CBConfig.ThreatBarRows() {
      return false;
    }
    let rows: array<ref<CBThreatRow>>;
    let r = 0;
    while r < ArraySize(roots) {
      let root = roots[r];
      let text = root.GetWidgetByIndex(0) as inkText;
      let fill = root.GetWidgetByIndex(2) as inkRectangle;
      if !IsDefined(text) || !IsDefined(fill) {
        return false;
      }
      let row = new CBThreatRow();
      row.root = root;
      row.fill = fill;
      row.text = text;
      ArrayPush(rows, row);
      r += 1;
    }
    line.SetMargin(new inkMargin(0.0, MaxF(CBConfig.ThreatBarTopMargin() - 34.0, 8.0) * scale, 0.0, 0.0));
    line.SetScale(new Vector2(scale, scale));
    line.SetVisible(false);
    status.SetText("");
    this.m_line = line;
    this.m_icon = icon;
    this.m_iconRec = TDBID.None();
    this.m_status = status;
    r = 0;
    while r < ArraySize(rows) {
      let root = rows[r].root;
      root.SetMargin(new inkMargin(0.0, CBConfig.ThreatBarTopMargin() * scale + Cast<Float>(r) * stride, 0.0, 0.0));
      root.SetSize(new Vector2(width, stride));
      root.SetScale(new Vector2(scale, scale));
      root.SetVisible(false);
      rows[r].text.SetText("");
      ArrayPush(this.m_rows, rows[r]);
      r += 1;
    }
    return true;
  }

  // Put somebody on the stack, or update the line they already have.
  public func Track(puppet: wref<ScriptedPuppet>, label: String) -> Void {
    if !IsDefined(puppet) {
      return;
    }
    let id = puppet.GetEntityID();
    if !EntityID.IsDefined(id) {
      return;
    }
    let i = 0;
    while i < ArraySize(this.m_ids) {
      if Equals(this.m_ids[i], id) {
        this.m_labels[i] = label;
        return;
      }
      i += 1;
    }
    // Full. The stack is sized for an apex squad plus a team of three Rivals, which is the most
    // that can be on you at once (CBConfig.ThreatBarRows), so this only happens if something
    // upstream has gone wrong.
    if ArraySize(this.m_ids) >= CBConfig.ThreatBarRows() {
      return;
    }
    // Taken on even if the rows are not up yet.
    if !this.EnsureBuilt() {
      CBLog.Info(n"UI", "Threat bar has no ink layer yet; holding the target until it does.");
    }
    ArrayPush(this.m_targets, puppet);
    ArrayPush(this.m_ids, id);
    ArrayPush(this.m_labels, label);
    ArrayPush(this.m_fought, false);
    CBLog.Info(n"UI", s"Threat bar tracking \(label).");
  }

  public func Hide() -> Void {
    if IsDefined(this.m_line) {
      this.m_line.SetVisible(false);
    }
    this.DropBars();
  }

  // The line and the bars off the screen, keeping who is on the stack.
  public func Conceal() -> Void {
    if IsDefined(this.m_line) {
      this.m_line.SetVisible(false);
    }
    this.LetGameBarGo();
    let i = 0;
    while i < ArraySize(this.m_rows) {
      if IsDefined(this.m_rows[i].root) {
        this.m_rows[i].root.SetVisible(false);
      }
      i += 1;
    }
  }

  // The bars only, leaving the hunt line alone. The two have separate switches.
  private func DropBars() -> Void {
    this.LetGameBarGo();
    ArrayClear(this.m_targets);
    ArrayClear(this.m_ids);
    ArrayClear(this.m_labels);
    ArrayClear(this.m_fought);
    let i = 0;
    while i < ArraySize(this.m_rows) {
      if IsDefined(this.m_rows[i].root) {
        this.m_rows[i].root.SetVisible(false);
      }
      i += 1;
    }
  }

  // The icon from the game's own record for it, set only when it changes.
  private func SetIcon(rec: TweakDBID) -> Void {
    if !IsDefined(this.m_icon) || rec == this.m_iconRec {
      return;
    }
    let icon = TweakDBInterface.GetUIIconRecord(rec);
    if !IsDefined(icon) {
      this.m_icon.SetVisible(false);
      return;
    }
    this.m_icon.SetAtlasResource(icon.AtlasResourcePath());
    this.m_icon.SetTexturePart(icon.AtlasPartName());
    this.m_icon.SetVisible(true);
    this.m_iconRec = rec;
  }

  private func AskGameBar(target: wref<ScriptedPuppet>, id: EntityID, name: String, show: Bool) -> Void {
    CBAskGameBossBar(this.m_game, target, id, name, show);
  }

  // Nobody of Cyberbane's on the game's boss bar any more.
  private func LetGameBarGo() -> Void {
    if !EntityID.IsDefined(this.m_gameBarId) {
      return;
    }
    let none: EntityID;
    CBAskGameBossBar(this.m_game, null, this.m_gameBarId, "", false);
    this.m_gameBarId = none;
    this.m_gameBarAck = none;
  }

  // The game's bar's answer (UI/BossBar.reds): it has this Rival, or would not take them.
  public func GameBarSays(id: EntityID, took: Bool) -> Void {
    let none: EntityID;
    if !Equals(id, this.m_gameBarId) {
      return;
    }
    if took && !Equals(this.m_gameBarAck, id) {
      CBLog.Info(n"UI", "The game's boss bar has the Rival.");
    }
    this.m_gameBarAck = took ? id : none;
  }

  // Once per fast tick, whatever the settings say. Drops anyone who is gone, then redraws the
  // rows that are left.
  public func Update(sys: ref<CyberbaneSystem>, game: GameInstance) -> Void {
    this.m_game = game;
    // The hunt line first, since it shows while they are still on their way and nobody is on
    // the stack yet.
    let rt = CyberbaneRuntime.Get();
    // V's line and V's enemies, so nothing of it while the player is somebody else (Johnny, in a flashback): the price on
    // V's head stayed on the screen through Never Fade Away.
    if sys.GetStoryHold() == CBStoryNotV() {
      this.Conceal();
      return;
    }
    let modOn = IsDefined(rt) && rt.IsEnabled() && rt.HasSettings();
    let line = modOn ? CBHuntStatusLine(sys, game) : "";
    let hunt = StrLen(line) > 0;
    // Nobody is after V: the same line says where V stands here instead. One widget doing two
    // jobs rather than two widgets, which is what keeps the screen quiet (Spawn/Hunt.reds).
    if modOn && StrLen(line) == 0 {
      line = CBDistrictStatusLine(sys, game);
    }
    // Built on the first settled tick of a session even with nothing to show, because building is what takes a stray
    // line from an earlier session off the screen (Build).
    if !this.m_built {
      this.EnsureBuilt();
    }
    if StrLen(line) > 0 || IsDefined(this.m_status) {
      if this.EnsureBuilt() && IsDefined(this.m_status) {
        // One line, never wider than the screen: the parts are kept short where they are built
        // (Spawn/Hunt.reds) and this is the hard limit behind that.
        this.m_status.SetText(CBClip(line, CBConfig.HudLineMaxChars()));
        this.SetIcon(CBHuntLineIcon(sys, game, hunt));
        if IsDefined(this.m_line) {
          this.m_line.SetVisible(StrLen(line) > 0 && !sys.IsHubOpen());
        }
      }
    }
    // The bars have a switch of their own, and off means off now rather than frozen as they were.
    if !CBThreatBarOn() {
      if ArraySize(this.m_targets) > 0 {
        this.DropBars();
      }
      return;
    }
    if ArraySize(this.m_targets) == 0 {
      return;
    }
    let pools = GameInstance.GetStatPoolsSystem(game);
    if !IsDefined(pools) || !this.EnsureBuilt() {
      return;
    }
    // Backwards, so erasing an entry does not skip the next one.
    let des = GameInstance.GetDynamicEntitySystem();
    let i = ArraySize(this.m_targets) - 1;
    while i >= 0 {
      let target = this.m_targets[i];
      let gone = !IsDefined(target) || !target.IsAttached();
      if !gone && CBNpcSafe(sys, target) && !CBStillStanding(target) {
        gone = true;
      }
      if !gone && IsDefined(des) && !CBBarStillOnV(des, this.m_ids[i]) {
        gone = true;
      }
      if gone {
        ArrayErase(this.m_targets, i);
        ArrayErase(this.m_ids, i);
        ArrayErase(this.m_labels, i);
        ArrayErase(this.m_fought, i);
      } else {
        if !this.m_fought[i] && CBNpcSafe(sys, target) && CBInFightWithV(game, target) {
          this.m_fought[i] = true;
        }
      }
      i -= 1;
    }
    // The first Rival in the fight goes on the game's own boss bar, with their name.
    let boss = -1;
    if CBRivalsOnGameBar() && IsDefined(des) {
      let b = 0;
      while b < ArraySize(this.m_targets) && boss < 0 {
        if this.m_fought[b] && (des.IsTagged(this.m_ids[b], n"CB_Rival") || des.IsTagged(this.m_ids[b], n"CB_Lair")) {
          boss = b;
        }
        b += 1;
      }
    }
    if boss >= 0 {
      if !Equals(this.m_gameBarId, this.m_ids[boss]) {
        this.LetGameBarGo();
        this.m_gameBarId = this.m_ids[boss];
      }
      let who = CBFindRivalByBody(sys, this.m_ids[boss]);
      let name = IsDefined(who) ? CBRivalDisplayName(sys.GetContent(), who) : this.m_targets[boss].GetDisplayName();
      this.AskGameBar(this.m_targets[boss], this.m_ids[boss], name, true);   // every tick: a boss of the game's own can take it and give it back
    } else {
      this.LetGameBarGo();
    }

    // Cyberbane's rows: everybody in the fight but the Rival the game's bar has.
    let rowOf: array<Int32>;
    let t = 0;
    while t < ArraySize(this.m_targets) {
      let onGameBar = EntityID.IsDefined(this.m_gameBarAck) && Equals(this.m_ids[t], this.m_gameBarAck);
      if this.m_fought[t] && !onGameBar {
        ArrayPush(rowOf, t);
      }
      t += 1;
    }
    let width = CBConfig.ThreatBarWidth();
    let shown = ArraySize(rowOf);
    let r = 0;
    while r < ArraySize(this.m_rows) {
      let row = this.m_rows[r];
      if r < shown {
        let k = rowOf[r];
        // Full until they have settled, and read from their stat pool after that.
        let frac = 1.0;
        if CBNpcSafe(sys, this.m_targets[k]) {
          // true for a percentage. This was hit points, so a bar stayed full until they were
          // down to their last hundred and then fell off a cliff.
          let pct = pools.GetStatPoolValue(Cast<StatsObjectID>(this.m_ids[k]),
                                           gamedataStatPoolType.Health, true);
          frac = ClampF(pct / 100.0, 0.0, 1.0);
        }
        if IsDefined(row.text) {
          row.text.SetText(this.m_labels[k]);
        }
        if IsDefined(row.fill) {
          row.fill.SetSize(new Vector2(width * frac, 6.0));
        }
        if IsDefined(row.root) {
          row.root.SetVisible(true);
        }
      } else {
        if IsDefined(row.root) {
          row.root.SetVisible(false);
        }
      }
      r += 1;
    }
  }
}

// The game's boss bar, asked through an event on V, which is how the game itself reaches it (BossCombatNotifier).
public func CBAskGameBossBar(game: GameInstance, target: wref<ScriptedPuppet>, id: EntityID, name: String, show: Bool) -> Void {
  let player = GetPlayer(game);
  if !IsDefined(player) {
    return;
  }
  let evt = new CBBossBarEvent();
  evt.target = target as NPCPuppet;
  evt.id = id;
  evt.name = name;
  evt.show = show;
  player.QueueEvent(evt);
}

// The game's icon for what the line is about, from its own records: a Rival hunting V, a bounty hunter, or a gang (their
// people, or V's standing on their streets).
public func CBHuntLineIcon(sys: ref<CyberbaneSystem>, game: GameInstance, hunt: Bool) -> TweakDBID {
  if !hunt {
    return t"ChoiceIcons.GangWatchIcon";
  }
  let rivalComing = CBRivalsWarnFirst() && sys.GetRivalWarned() > 0 && sys.GetLaneRivalId(CBLaneRival()) == sys.GetRivalWarned();
  if CBLiveTaggedPresent(game, n"CB_Rival") || rivalComing {
    return t"ChoiceIcons.HuntForPsychoIcon";
  }
  if CBLiveTaggedPresent(game, n"CB_Bounty") || CBBountyComingTicks(game) > 0 {
    return t"ChoiceIcons.BountyHuntIcon";
  }
  return t"ChoiceIcons.GangWatchIcon";
}

// In the fight with V: hostile to V and fighting, or already hurt. The game's own test for raising a boss bar.
public func CBInFightWithV(game: GameInstance, p: wref<ScriptedPuppet>) -> Bool {
  let player = GetPlayer(game);
  if !IsDefined(p) || !IsDefined(player) || !CBStillStanding(p) {
    return false;
  }
  let agent = p.GetAttitudeAgent();
  let vAgent = player.GetAttitudeAgent();
  if !IsDefined(agent) || !IsDefined(vAgent) || !Equals(agent.GetAttitudeTowards(vAgent), EAIAttitude.AIA_Hostile) {
    return false;
  }
  return CBNpcInCombat(p) || CBHealthPercent(game, p) < CBConfig.BarHurtPercent();
}

// Hide every visible child of the HUD layer with either name. Returns how many.
public func CBHideStrayHudWidgets(win: wref<inkCompoundWidget>, a: CName, b: CName) -> Int32 {
  if !IsDefined(win) {
    return 0;
  }
  let hidden = 0;
  let count = win.GetNumChildren();
  let i = 0;
  while i < count {
    let child = win.GetWidgetByIndex(i);
    if IsDefined(child) && child.IsVisible()
       && (Equals(child.GetName(), a) || Equals(child.GetName(), b)) {
      child.SetVisible(false);
      hidden += 1;
    }
    i += 1;
  }
  return hidden;
}

// Does the player want this at all?
// Still one of those the bar is for: a Rival out after V or waiting at their place, an apex, a bounty hunter or a crew.
public func CBBarStillOnV(des: ref<DynamicEntitySystem>, id: EntityID) -> Bool {
  return des.IsTagged(id, n"CB_Rival") || des.IsTagged(id, n"CB_Lair") || des.IsTagged(id, n"CB_Apex")
      || des.IsTagged(id, n"CB_Bounty") || des.IsTagged(id, n"CB_Squad");
}

public func CBThreatBarOn() -> Bool {
  let rt = CyberbaneRuntime.Get();
  return IsDefined(rt) && rt.IsEnabled() && rt.HasSettings() && rt.GetSettings().apexBossBar;
}

// A Rival on the game's own boss bar rather than one of Cyberbane's rows.
public func CBRivalsOnGameBar() -> Bool {
  let rt = CyberbaneRuntime.Get();
  return CBThreatBarOn() && rt.GetSettings().rivalGameBossBar;
}
