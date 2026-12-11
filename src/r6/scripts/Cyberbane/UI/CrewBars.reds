// Cyberbane - The crew's health on screen
//
// A short bar for each of V's crew out with V, down the left of the screen under the message cards, while V fights
// beside them or while one of them is hurt or down. Cyberbane's own widgets on the HUD layer, built once and taken up
// again after a load the way the threat bars are (UI/ThreatBar.reds, which owns this and hides it with its own).

public class CBCrewBarRow {
  public let root: ref<inkCanvas>;
  public let fill: ref<inkRectangle>;
  public let text: ref<inkText>;
}

public func CBCrewBarsOn() -> Bool {
  let rt = CyberbaneRuntime.Get();
  return IsDefined(rt) && rt.IsEnabled() && CBMyCrewOn() && (!rt.HasSettings() || rt.GetSettings().crewHealthBars);
}

// Full health down to a third is the crew's colour; under that amber, and red near the end.
public func CBCrewBarTint(percent: Float) -> HDRColor {
  if percent >= 60.0 {
    return CBHudCyan();
  }
  return percent >= 30.0 ? new HDRColor(0.95, 0.70, 0.20, 1.0) : CBHudRed();
}

public class CBCrewBars {
  private let m_rows: array<ref<CBCrewBarRow>>;
  private let m_built: Bool;
  private let m_scale: Float;

  private func EnsureBuilt(game: GameInstance) -> Bool {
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
    this.Build(win, CBHudScale(game));
    return this.m_built;
  }

  private func Build(win: wref<inkCompoundWidget>, scale: Float) -> Void {
    // Rows an earlier session left up, first; then taken up again rather than built beside them (crash rule 11: nothing
    // builds up on the HUD layer from load to load).
    CBHideStrayHudWidgets(win, n"cyberbaneCrewBar", n"cyberbaneCrewBar");
    if this.Adopt(win) {
      this.Place(scale);
      this.m_built = true;
      CBLog.Info(n"UI", "Crew health bars taken up again from the HUD layer.");
      return;
    }
    let font = "base\\gameplay\\gui\\fonts\\raj\\raj.inkfontfamily";
    let width = CBConfig.CrewBarWidth();
    let i = 0;
    while i < CBConfig.CrewBarRows() {
      let root = new inkCanvas();
      root.SetName(n"cyberbaneCrewBar");
      root.SetAnchor(inkEAnchor.TopLeft);
      root.SetAnchorPoint(new Vector2(0.0, 0.0));
      root.SetSize(new Vector2(width, CBConfig.CrewBarStride()));
      root.SetRenderTransformPivot(new Vector2(0.0, 0.0));
      root.SetVisible(false);

      let text = new inkText();
      text.SetFontFamily(font);
      text.SetFontStyle(n"Medium");
      text.SetFontSize(17);
      text.SetAnchor(inkEAnchor.TopLeft);
      text.SetLetterCase(textLetterCase.UpperCase);
      text.SetTintColor(CBHudValue());
      text.SetText("");
      text.Reparent(root);

      let track = new inkRectangle();
      track.SetAnchor(inkEAnchor.TopLeft);
      track.SetMargin(new inkMargin(0.0, 22.0, 0.0, 0.0));
      track.SetSize(new Vector2(width, 5.0));
      track.SetTintColor(new HDRColor(0.03, 0.08, 0.10, 0.85));
      track.Reparent(root);

      let fill = new inkRectangle();
      fill.SetAnchor(inkEAnchor.TopLeft);
      fill.SetMargin(new inkMargin(0.0, 22.0, 0.0, 0.0));
      fill.SetSize(new Vector2(width, 5.0));
      fill.SetTintColor(CBHudCyan());
      fill.Reparent(root);

      root.Reparent(win);
      let row = new CBCrewBarRow();
      row.root = root;
      row.fill = fill;
      row.text = text;
      ArrayPush(this.m_rows, row);
      i += 1;
    }
    this.Place(scale);
    this.m_built = true;
  }

  // An earlier session's rows, the shape Build makes: a canvas holding its name, track and fill, in that order.
  private func Adopt(win: wref<inkCompoundWidget>) -> Bool {
    let roots: array<ref<inkCanvas>>;
    let count = win.GetNumChildren();
    let i = 0;
    while i < count && ArraySize(roots) < CBConfig.CrewBarRows() {
      let child = win.GetWidgetByIndex(i);
      if IsDefined(child) && Equals(child.GetName(), n"cyberbaneCrewBar") {
        let canvas = child as inkCanvas;
        if IsDefined(canvas) && canvas.GetNumChildren() >= 3 {
          ArrayPush(roots, canvas);
        }
      }
      i += 1;
    }
    if ArraySize(roots) < CBConfig.CrewBarRows() {
      return false;
    }
    let rows: array<ref<CBCrewBarRow>>;
    for root in roots {
      let text = root.GetWidgetByIndex(0) as inkText;
      let fill = root.GetWidgetByIndex(2) as inkRectangle;
      if !IsDefined(text) || !IsDefined(fill) {
        return false;
      }
      let row = new CBCrewBarRow();
      row.root = root;
      row.fill = fill;
      row.text = text;
      ArrayPush(rows, row);
    }
    for row in rows {
      row.root.SetVisible(false);
      row.text.SetText("");
      ArrayPush(this.m_rows, row);
    }
    return true;
  }

  // Under the message cards' column, in 1080p units fitted to this screen.
  private func Place(scale: Float) -> Void {
    this.m_scale = scale;
    let r = 0;
    while r < ArraySize(this.m_rows) {
      let root = this.m_rows[r].root;
      if IsDefined(root) {
        root.SetMargin(new inkMargin(CBConfig.PhoneCardLeft() * scale,
                                     (CBConfig.CrewBarTop() + Cast<Float>(r) * CBConfig.CrewBarStride()) * scale, 0.0, 0.0));
        root.SetScale(new Vector2(scale, scale));
      }
      r += 1;
    }
  }

  public func Hide() -> Void {
    for row in this.m_rows {
      if IsDefined(row.root) {
        row.root.SetVisible(false);
      }
    }
  }

  // Once per fast tick, from the threat bar's own (after its check for the story having the stage).
  public func Update(sys: ref<CyberbaneSystem>, game: GameInstance) -> Void {
    // Built on the first settled tick, so an earlier session's rows are taken up whether or not any are shown.
    if !this.m_built {
      this.EnsureBuilt(game);
    }
    let book = CBCrewBook.Get(game);
    let player = GetPlayer(game);
    let out = IsDefined(book) ? book.OutCount() : 0;
    if !CBCrewBarsOn() || out == 0 || !IsDefined(player) || (IsDefined(sys) && sys.IsHubOpen()) || !this.EnsureBuilt(game) {
      this.Hide();
      return;
    }
    let scale = CBHudScale(game);
    if AbsF(scale - this.m_scale) > 0.001 {
      this.Place(scale);
    }
    // Who is out and standing in the world, or down: somebody still on their way has no bar yet.
    let names: array<String>;
    let health: array<Float>;
    let worry = false;
    let i = 0;
    while i < out && ArraySize(names) < ArraySize(this.m_rows) {
      let m = book.Find(book.outMember[i]);
      if IsDefined(m) {
        let down = book.outDown[i];
        let h = down ? 0.0 : CBCrewHealthNow(game, book, m);
        if down || h >= 0.0 {
          ArrayPush(names, down ? CBTf(n"Cyberbane-CrewBars-Down", [CBCrewFirst(sys, m)]) : CBCrewFirst(sys, m));
          ArrayPush(health, h);
          if down || h < CBConfig.BarHurtPercent() {
            worry = true;
          }
        }
      }
      i += 1;
    }
    if ArraySize(names) == 0 || !(worry || player.IsInCombat()) {
      this.Hide();
      return;
    }
    let width = CBConfig.CrewBarWidth();
    let r = 0;
    while r < ArraySize(this.m_rows) {
      let row = this.m_rows[r];
      if r < ArraySize(names) {
        let h = ClampF(health[r], 0.0, 100.0);
        if IsDefined(row.text) {
          row.text.SetText(names[r]);
          row.text.SetTintColor(h > 0.0 ? CBHudValue() : CBHudRed());
        }
        if IsDefined(row.fill) {
          row.fill.SetSize(new Vector2(width * h / 100.0, 5.0));
          row.fill.SetTintColor(CBCrewBarTint(h));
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
