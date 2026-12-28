// Cyberbane - the guide: the Hub's own pages on how everything works
//
// Words only, in localization keys (English.reds, DefineGuide): the chapter a page is under, its name on the list, a short
// opening text, and up to four parts found by the name's key with -How, -Do, -Tips or -Settings after it, a point to a line
// (CBGuideText). Cyberbane's own are listed here in reading order; an add-on puts its own after them, once a session
// (CyberbaneAPI.AddGuidePage), and its parts are found the same way. The Hub draws them (UI/Hud.reds, RenderGuide): a page
// has room for about twenty-one lines, so English keeps to twenty (tools/check_loc.py); a longer language is drawn a
// little smaller.

public class CBGuidePage {
  public let chapter: CName;
  public let name: CName;
  public let text: CName;
  public let tab: Int32;     // the Hub screen it is about, for the button that goes there; 0 for none
  public let view: Int32;    // on the Crew screen, which of its views
  public let card: CName;    // an add-on's card on the Gangs screen instead (its id)
}

public class CBGuideBook extends ScriptableSystem {
  private persistent let m_opened: Bool;            // opened in this playthrough: its button stops standing out
  private let m_added: array<ref<CBGuidePage>>;     // add-ons' pages, this session's

  public static func Get(game: GameInstance) -> ref<CBGuideBook> {
    let c = GameInstance.GetScriptableSystemsContainer(game);
    return IsDefined(c) ? c.Get(n"CBGuideBook") as CBGuideBook : null;
  }

  public func Opened() -> Bool { return this.m_opened; }
  public func MarkOpened() -> Void { this.m_opened = true; }

  // An add-on's page, after the last one of its chapter so a chapter stays in one piece. False when it is there already.
  public func Add(page: ref<CBGuidePage>) -> Bool {
    if !IsDefined(page) || !IsNameValid(page.chapter) || !IsNameValid(page.name) || !IsNameValid(page.text) {
      return false;
    }
    let at = ArraySize(this.m_added);
    let i = 0;
    while i < ArraySize(this.m_added) {
      if Equals(this.m_added[i].text, page.text) {
        return false;
      }
      if Equals(this.m_added[i].chapter, page.chapter) {
        at = i + 1;
      }
      i += 1;
    }
    if at >= ArraySize(this.m_added) {
      ArrayPush(this.m_added, page);
    } else {
      ArrayInsert(this.m_added, at, page);
    }
    return true;
  }

  public func AddTo(out pages: array<ref<CBGuidePage>>) -> Void {
    for p in this.m_added {
      ArrayPush(pages, p);
    }
  }
}

func CBGuidePut(out pages: array<ref<CBGuidePage>>, chapter: CName, name: CName, text: CName, tab: Int32, opt view: Int32) -> Void {
  let p = new CBGuidePage();
  p.chapter = chapter;
  p.name = name;
  p.text = text;
  p.tab = tab;
  p.view = view;
  ArrayPush(pages, p);
}

// Every page, in order. Opened from a screen, the guide starts on the first page about that screen (CBGuideAbout), so the
// page that explains a screen best comes before the others that go there.
public func CBGuidePages(game: GameInstance) -> array<ref<CBGuidePage>> {
  let p: array<ref<CBGuidePage>>;
  let basics = n"Cyberbane-Guide-ChapterBasics";
  CBGuidePut(p, basics, n"Cyberbane-Guide-Start", n"Cyberbane-Guide-Start-Text", 0);
  CBGuidePut(p, basics, n"Cyberbane-Guide-Hub", n"Cyberbane-Guide-Hub-Text", 0);
  CBGuidePut(p, basics, n"Cyberbane-Guide-Name", n"Cyberbane-Guide-Name-Text", CBHudStandingTab());
  CBGuidePut(p, basics, n"Cyberbane-Guide-Talk", n"Cyberbane-Guide-Talk-Text", 0);
  CBGuidePut(p, basics, n"Cyberbane-Guide-Phone", n"Cyberbane-Guide-Phone-Text", 0);
  CBGuidePut(p, basics, n"Cyberbane-Guide-Peace", n"Cyberbane-Guide-Peace-Text", CBHudStandingTab());

  let gangs = n"Cyberbane-Guide-ChapterGangs";
  CBGuidePut(p, gangs, n"Cyberbane-Guide-Gangs", n"Cyberbane-Guide-Gangs-Text", CBHudFactionsTab());
  CBGuidePut(p, gangs, n"Cyberbane-Guide-InTheGang", n"Cyberbane-Guide-InTheGang-Text", CBHudFactionsTab());
  CBGuidePut(p, gangs, n"Cyberbane-Guide-TheLaw", n"Cyberbane-Guide-TheLaw-Text", CBHudFactionsTab());
  CBGuidePut(p, gangs, n"Cyberbane-Guide-Hunted", n"Cyberbane-Guide-Hunted-Text", CBHudStandingTab());
  CBGuidePut(p, gangs, n"Cyberbane-Guide-Price", n"Cyberbane-Guide-Price-Text", CBHudStandingTab());
  CBGuidePut(p, gangs, n"Cyberbane-Guide-Losing", n"Cyberbane-Guide-Losing-Text", 0);
  CBGuidePut(p, gangs, n"Cyberbane-Guide-Rivals", n"Cyberbane-Guide-Rivals-Text", CBHudRivalsTab());
  CBGuidePut(p, gangs, n"Cyberbane-Guide-RivalComing", n"Cyberbane-Guide-RivalComing-Text", CBHudRivalsTab());
  CBGuidePut(p, gangs, n"Cyberbane-Guide-RivalAhead", n"Cyberbane-Guide-RivalAhead-Text", CBHudRivalsTab());
  CBGuidePut(p, gangs, n"Cyberbane-Guide-RivalDeal", n"Cyberbane-Guide-RivalDeal-Text", CBHudRivalsTab());

  let streets = n"Cyberbane-Guide-ChapterStreets";
  CBGuidePut(p, streets, n"Cyberbane-Guide-Events", n"Cyberbane-Guide-Events-Text", CBHudStandingTab());
  CBGuidePut(p, streets, n"Cyberbane-Guide-Money", n"Cyberbane-Guide-Money-Text", 0);
  CBGuidePut(p, streets, n"Cyberbane-Guide-Bianca", n"Cyberbane-Guide-Bianca-Text", 0);

  let crew = n"Cyberbane-Guide-ChapterCrew";
  CBGuidePut(p, crew, n"Cyberbane-Guide-CrewFind", n"Cyberbane-Guide-CrewFind-Text", CBHudCrewTab(), 0);
  CBGuidePut(p, crew, n"Cyberbane-Guide-CrewCall", n"Cyberbane-Guide-CrewCall-Text", CBHudCrewTab(), 0);
  CBGuidePut(p, crew, n"Cyberbane-Guide-CrewLoyalty", n"Cyberbane-Guide-CrewLoyalty-Text", CBHudCrewTab(), 1);
  CBGuidePut(p, crew, n"Cyberbane-Guide-CrewWork", n"Cyberbane-Guide-CrewWork-Text", CBHudCrewTab(), 0);
  CBGuidePut(p, crew, n"Cyberbane-Guide-CrewJobs", n"Cyberbane-Guide-CrewJobs-Text", CBHudCrewTab(), 4);
  CBGuidePut(p, crew, n"Cyberbane-Guide-CrewHome", n"Cyberbane-Guide-CrewHome-Text", CBHudCrewTab(), 4);
  CBGuidePut(p, crew, n"Cyberbane-Guide-CrewSquads", n"Cyberbane-Guide-CrewSquads-Text", CBHudCrewTab(), 3);
  CBGuidePut(p, crew, n"Cyberbane-Guide-CrewLeave", n"Cyberbane-Guide-CrewLeave-Text", CBHudCrewTab(), 0);

  let war = n"Cyberbane-Guide-ChapterWar";
  CBGuidePut(p, war, n"Cyberbane-Guide-WarStart", n"Cyberbane-Guide-WarStart-Text", CBHudCrewTab(), 2);
  CBGuidePut(p, war, n"Cyberbane-Guide-WarEnd", n"Cyberbane-Guide-WarEnd-Text", CBHudCrewTab(), 2);
  CBGuidePut(p, war, n"Cyberbane-Guide-Territory", n"Cyberbane-Guide-Territory-Text", CBHudTurfTab());
  CBGuidePut(p, war, n"Cyberbane-Guide-Share", n"Cyberbane-Guide-Share-Text", CBHudFactionsTab());

  let you = n"Cyberbane-Guide-ChapterYou";
  CBGuidePut(p, you, n"Cyberbane-Guide-Titles", n"Cyberbane-Guide-Titles-Text", CBHudTitlesTab());
  CBGuidePut(p, you, n"Cyberbane-Guide-Story", n"Cyberbane-Guide-Story-Text", CBHudHistoryTab());
  CBGuidePut(p, you, n"Cyberbane-Guide-Settings", n"Cyberbane-Guide-Settings-Text", 0);
  CBGuidePut(p, you, n"Cyberbane-Guide-Trouble", n"Cyberbane-Guide-Trouble-Text", 0);

  let book = CBGuideBook.Get(game);
  if IsDefined(book) {
    book.AddTo(p);
  }
  return p;
}

// A page's words: its opening text, then each part it has under its heading, in this order, a point to a line. A part
// nobody wrote, in this language or in English, is left out.
public func CBGuideText(page: ref<CBGuidePage>) -> String {
  if !IsDefined(page) {
    return "";
  }
  let base = NameToString(page.name);
  let text = CBT(page.text);
  text += CBGuidePart(base + "-How", n"Cyberbane-Guide-Head-How");
  text += CBGuidePart(base + "-Do", n"Cyberbane-Guide-Head-Do");
  text += CBGuidePart(base + "-Tips", n"Cyberbane-Guide-Head-Tips");
  text += CBGuidePart(base + "-Settings", n"Cyberbane-Guide-Head-Settings");
  return text;
}

// One part: its heading, then a line for each point. CBT hands back the key itself for a text that does not exist.
func CBGuidePart(key: String, head: CName) -> String {
  let body = CBT(StringToName(key));
  if StrLen(body) == 0 || Equals(body, key) {
    return "";
  }
  let points = StrSplit(body, "\n");
  let part = "\n\n" + CBT(head);
  for point in points {
    if StrLen(point) > 0 {
      part += "\n" + CBTf(n"Cyberbane-Guide-Point", [point]);
    }
  }
  return part;
}

// The page to open on from a Hub screen, or from one of the Crew screen's views: the first one about it, else the first of all.
public func CBGuideAbout(pages: array<ref<CBGuidePage>>, tab: Int32, view: Int32) -> Int32 {
  let first = -1;
  let i = 0;
  while i < ArraySize(pages) {
    if pages[i].tab == tab {
      if tab != CBHudCrewTab() || pages[i].view == view {
        return i;
      }
      if first < 0 {
        first = i;
      }
    }
    i += 1;
  }
  return Max(first, 0);
}

// The guide's list as rows: a page by its number, and before each chapter's first page the chapter, as minus that page less one.
public func CBGuideRows(pages: array<ref<CBGuidePage>>) -> array<Int32> {
  let rows: array<Int32>;
  let i = 0;
  while i < ArraySize(pages) {
    if i == 0 || NotEquals(pages[i].chapter, pages[i - 1].chapter) {
      ArrayPush(rows, -i - 1);
    }
    ArrayPush(rows, i);
    i += 1;
  }
  return rows;
}

// Its add-on card, while that is on the Hub: an add-on may keep its cards elsewhere.
public func CBGuideCard(game: GameInstance, page: ref<CBGuidePage>) -> ref<CBHubCardSpec> {
  let hub = CBApiHub.Get(game);
  return IsDefined(hub) && IsDefined(page) && IsNameValid(page.card) ? hub.Card(page.card) : null;
}
