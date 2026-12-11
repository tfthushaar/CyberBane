// Cyberbane - The threat bar (spec §12)
//
// One health bar at the top of the screen, the way the game shows MaxTac: for whoever V is fighting among the people
// who are somebody (a Rival, an apex fighter, a bounty hunter, a hit squad's member). It follows V's fight: the one V
// hit last, or the one hurting V while V hits nobody. The game's own boss bar carries it when it can; when one of the
// game's own bosses has that, the bar is Cyberbane's, under the game's.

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
  private let m_lineAnim: ref<inkAnimProxy>;
  private let m_lineText: String;
  private let m_icon: ref<inkImage>;
  private let m_iconRec: TweakDBID;
  // Parallel arrays rather than one struct per entry, for the same reason the rest of the mod
  // does it: nothing here is ever nested inside a persistent class.
  private let m_targets: array<wref<ScriptedPuppet>>;
  private let m_ids: array<EntityID>;
  private let m_labels: array<String>;
  // In the fight yet: a bar goes up once they are, the way the game raises its boss bar, and stays up after.
  private let m_fought: array<Bool>;
  // What the game's boss bar says on them, and when V last hit them and they last hurt V (sim seconds, 0 never).
  private let m_names: array<String>;
  private let m_hitByV: array<Float>;
  private let m_hitV: array<Float>;
  // The one the bar is on.
  private let m_focus: EntityID;
  // The one asked of the game's own boss bar (UI/BossBar.reds), and its answer: taken, refused, or none yet (counted in
  // ticks, so a HUD with no boss bar to answer still gets Cyberbane's).
  private let m_gameBarId: EntityID;
  private let m_gameBarAck: EntityID;
  private let m_gameBarNo: EntityID;
  private let m_gameBarWait: Int32;
  // The game's boss bar is up, whoever is on it: the line and the bar sit under it, and how far down they are now.
  private let m_gameBarUp: Bool;
  private let m_room: Float;
  private let m_scale: Float;
  private let m_stride: Float;
  // Kept so Build can measure the screen. Build is reached from Track, which has no
  // GameInstance of its own, and Update sets this before anything can need it.
  private let m_game: GameInstance;
  // V's crew's health (UI/CrewBars.reds): drawn on this tick, and hidden whenever the bars are.
  private let m_crewBars: ref<CBCrewBars>;

  public func CrewBars() -> ref<CBCrewBars> {
    if !IsDefined(this.m_crewBars) {
      this.m_crewBars = new CBCrewBars();
    }
    return this.m_crewBars;
  }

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
    this.m_scale = scale;
    this.m_stride = stride;
    this.m_room = 0.0;   // laid out at the top below, moved by Place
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

  // The line and the bar where they belong: under the game's boss bar while that is up, so the two never sit on top of
  // each other.
  private func Place() -> Void {
    let room = this.m_gameBarUp ? CBConfig.ThreatBarGameBarRoom() : 0.0;
    if room == this.m_room {
      return;
    }
    this.m_room = room;
    if IsDefined(this.m_line) {
      this.m_line.SetMargin(new inkMargin(0.0, (MaxF(CBConfig.ThreatBarTopMargin() - 34.0, 8.0) + room) * this.m_scale, 0.0, 0.0));
    }
    let r = 0;
    while r < ArraySize(this.m_rows) {
      if IsDefined(this.m_rows[r].root) {
        this.m_rows[r].root.SetMargin(new inkMargin(0.0, (CBConfig.ThreatBarTopMargin() + room) * this.m_scale + Cast<Float>(r) * this.m_stride,
                                                     0.0, 0.0));
      }
      r += 1;
    }
  }

  // Somebody the bar can be for, or the line they already have updated. `label` is Cyberbane's own bar's line, `name`
  // what the game's boss bar says.
  public func Track(puppet: wref<ScriptedPuppet>, label: String, name: String) -> Void {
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
        this.m_names[i] = name;
        return;
      }
      i += 1;
    }
    // Full: sized for an apex squad plus a team of three Rivals, the most that can be on V at once.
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
    ArrayPush(this.m_names, name);
    ArrayPush(this.m_fought, false);
    ArrayPush(this.m_hitByV, 0.0);
    ArrayPush(this.m_hitV, 0.0);
    CBLog.Info(n"UI", s"Threat bar tracking \(label).");
  }


  // The game's boss bar went up or down, for anybody (UI/BossBar.reds).
  public func GameBarUp(up: Bool) -> Void {
    this.m_gameBarUp = up;
  }

  public func Hide() -> Void {
    if IsDefined(this.m_line) {
      this.m_line.SetVisible(false);
    }
    this.DropBars();
    this.CrewBars().Hide();
  }

  // The line and the bars off the screen, keeping who is on the stack.
  // Fully there, no fade under way.
  private func LineSolid() -> Void {
    if IsDefined(this.m_lineAnim) {
      this.m_lineAnim.Stop();
      this.m_lineAnim = null;
    }
    if IsDefined(this.m_line) {
      this.m_line.SetOpacity(1.0);
    }
  }

  private func FadeLineAfter(seconds: Float) -> Void {
    if !IsDefined(this.m_line) {
      return;
    }
    this.LineSolid();
    let fade = new inkAnimTransparency();
    fade.SetStartTransparency(1.0);
    fade.SetEndTransparency(0.0);
    fade.SetStartDelay(MaxF(seconds, 1.0));
    fade.SetDuration(0.6);
    let anim = new inkAnimDef();
    anim.AddInterpolator(fade);
    this.m_lineAnim = this.m_line.PlayAnimation(anim);
  }

  public func Conceal() -> Void {
    if IsDefined(this.m_line) {
      this.m_line.SetVisible(false);
    }
    this.CrewBars().Hide();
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
    ArrayClear(this.m_names);
    ArrayClear(this.m_fought);
    ArrayClear(this.m_hitByV);
    ArrayClear(this.m_hitV);
    let none: EntityID;
    this.m_focus = none;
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
    this.m_gameBarNo = none;
    this.m_gameBarWait = 0;
  }

  // The game's bar's answer (UI/BossBar.reds): it has this one, or would not take them.
  public func GameBarSays(id: EntityID, took: Bool) -> Void {
    let none: EntityID;
    if !Equals(id, this.m_gameBarId) {
      return;
    }
    if took && !Equals(this.m_gameBarAck, id) {
      CBLog.Info(n"UI", "The game's boss bar has the one V is fighting.");
    }
    this.m_gameBarAck = took ? id : none;
    this.m_gameBarNo = took ? none : id;
  }

  // Who the bar follows: the one V hit last, or the one who hurt V last when V has hit nobody for a moment; whoever it
  // was on, when nobody has been hit; else the first in the fight. -1 for nobody.
  private func PickFocus() -> Int32 {
    let best = -1;
    let bestScore = 0.0;
    let current = -1;
    let first = -1;
    let t = 0;
    while t < ArraySize(this.m_targets) {
      if this.m_fought[t] {
        if first < 0 {
          first = t;
        }
        if Equals(this.m_ids[t], this.m_focus) {
          current = t;
        }
        let score = MaxF(this.m_hitByV[t], this.m_hitV[t] - CBConfig.ThreatBarVHitsFirst());
        if score > bestScore {
          best = t;
          bestScore = score;
        }
      }
      t += 1;
    }
    if best >= 0 {
      return best;
    }
    return current >= 0 ? current : first;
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
    // Nor while the story has the stage at all: a mission that stops time stopped the line's own clock with it.
    if sys.GetStoryHold() != CBStoryNone() {
      this.Conceal();
      return;
    }
    this.CrewBars().Update(sys, game);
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
    this.Place();
    if StrLen(line) > 0 || IsDefined(this.m_status) {
      if this.EnsureBuilt() && IsDefined(this.m_status) {
        // One line, never wider than the screen: the parts are kept short where they are built
        // (Spawn/Hunt.reds) and this is the hard limit behind that.
        this.m_status.SetText(CBClip(line, CBConfig.HudLineMaxChars()));
        this.SetIcon(CBHuntLineIcon(sys, game, hunt));
        if IsDefined(this.m_line) {
          this.m_line.SetVisible(StrLen(line) > 0 && !sys.IsHubOpen());
          // Shown briefly, the district line fades on the UI's clock, which runs while the game's stands still.
          let brief = !hunt && StrLen(line) > 0 && Equals(CBDistrictLineMode(), ECBDistrictLine.Briefly);
          if brief && NotEquals(line, this.m_lineText) {
            this.FadeLineAfter(Cast<Float>(CBDistrictLineSeconds()));
          }
          if !brief {
            this.LineSolid();
          }
          this.m_lineText = line;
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
        ArrayErase(this.m_names, i);
        ArrayErase(this.m_fought, i);
        ArrayErase(this.m_hitByV, i);
        ArrayErase(this.m_hitV, i);
      } else {
        if !this.m_fought[i] && CBNpcSafe(sys, target) && CBInFightWithV(game, target) {
          this.m_fought[i] = true;
        }
        // The hits between V and them, noted on them by the hit event (UI/BossBar.reds, CBBarHit): what the bar follows.
        this.m_hitByV[i] = MaxF(this.m_hitByV[i], target.cbBarByVAt);
        this.m_hitV[i] = MaxF(this.m_hitV[i], target.cbBarOnVAt);
      }
      i -= 1;
    }
    // One bar, for the one V is fighting.
    let focus = this.PickFocus();
    let none: EntityID;
    this.m_focus = focus >= 0 ? this.m_ids[focus] : none;
    // On the game's own boss bar, with their name. A switch goes straight from one to the next, with no fold between.
    let ownBar = true;
    if focus >= 0 && CBRivalsOnGameBar() {
      if !Equals(this.m_gameBarId, this.m_ids[focus]) {
        this.m_gameBarId = this.m_ids[focus];
        this.m_gameBarAck = none;
        this.m_gameBarNo = none;
        this.m_gameBarWait = 0;
      }
      let who = CBFindRivalByBody(sys, this.m_ids[focus]);
      let name = IsDefined(who) ? CBRivalDisplayName(sys.GetContent(), who) : this.m_names[focus];
      this.AskGameBar(this.m_targets[focus], this.m_ids[focus], name, true);   // every tick: a boss of the game's own can take it and give it back
      // Cyberbane's own only when the game's would not take them (one of its own bosses has it) or never answered (a
      // HUD without it); never both.
      let taken = Equals(this.m_gameBarAck, this.m_ids[focus]);
      if !taken && !Equals(this.m_gameBarNo, this.m_ids[focus]) {
        this.m_gameBarWait += 1;
      }
      ownBar = !taken && (Equals(this.m_gameBarNo, this.m_ids[focus]) || this.m_gameBarWait > CBConfig.ThreatBarAnswerTicks());
    } else {
      this.LetGameBarGo();
    }

    let rowOf: array<Int32>;
    if focus >= 0 && ownBar {
      ArrayPush(rowOf, focus);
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
      || des.IsTagged(id, n"CB_Bounty") || des.IsTagged(id, n"CB_Squad") || des.IsTagged(id, n"CB_ApiBoss");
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
