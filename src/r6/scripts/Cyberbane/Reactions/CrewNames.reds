// Cyberbane - Crew names and threads
//
// Names V gives crew members, kept as CBNameToLetters has them like the crew's own name; an empty name gives back the
// one they came with. Also which phone thread each member texts from.

// ---- A name of V's choosing, kept in a save -------------------------------------------------------------------------
//
// A save here can hold numbers but no text, so a name is a list of numbers, a letter each. The plain letters are their
// places in CBCrewNameAlphabet, one up, which is what every save already holds. Any other letter (Chinese, Cyrillic, one
// with an accent) gets a number of its own the first time a name uses it, from CBNameLetterBook. The crew's name, a
// member's, a nickname and a squad's all go through this one pair.

public func CBCrewNameAlphabet() -> String = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789 -'.&!"

// Letters from outside the set are numbered from here up, well clear of the set's own places.
func CBNameLetterFrom() -> Int32 = 1000

// The letters outside the plain set that names have used on this save, each once and in the order they came.
public class CBNameLetterBook extends ScriptableSystem {
  private persistent let m_letters: array<CName>;

  public static func Get(game: GameInstance) -> ref<CBNameLetterBook> {
    let c = GameInstance.GetScriptableSystemsContainer(game);
    return IsDefined(c) ? c.Get(n"CBNameLetterBook") as CBNameLetterBook : null;
  }

  public func NumberOf(letter: String) -> Int32 {
    let key = StringToName(letter);
    let i = 0;
    while i < ArraySize(this.m_letters) {
      if Equals(this.m_letters[i], key) {
        return CBNameLetterFrom() + i;
      }
      i += 1;
    }
    ArrayPush(this.m_letters, key);
    return CBNameLetterFrom() + ArraySize(this.m_letters) - 1;
  }

  public func Letter(number: Int32) -> String {
    let i = number - CBNameLetterFrom();
    return i >= 0 && i < ArraySize(this.m_letters) ? NameToString(this.m_letters[i]) : "";
  }
}

// What V typed, as numbers: at most `most` letters, spaces at the ends trimmed. Of the plain signs only the set's are
// kept, since the others mean something to the game's text boxes.
public func CBNameToLetters(text: String, most: Int32) -> array<Int32> {
  let out: array<Int32>;
  let a = CBCrewNameAlphabet();
  let book = CBNameLetterBook.Get(GetGameInstance());
  let trimmed = CBCrewNameTrim(text);
  let count = UTF8StrLen(trimmed);
  let i = 0;
  while i < count && ArraySize(out) < most {
    let letter = UTF8StrMid(trimmed, i, 1);
    let at = StrLen(letter) == 1 ? StrFindFirst(a, letter) : -1;
    if at >= 0 {
      ArrayPush(out, at + 1);
    } else {
      if StrLen(letter) > 1 && IsDefined(book) {
        ArrayPush(out, book.NumberOf(letter));
      }
    }
    i += 1;
  }
  return out;
}

public func CBNameFromLetters(letters: array<Int32>) -> String {
  let a = CBCrewNameAlphabet();
  let book: ref<CBNameLetterBook>;
  let out = "";
  for c in letters {
    if c > 0 && c <= StrLen(a) {
      out += StrMid(a, c - 1, 1);
    } else {
      if c >= CBNameLetterFrom() {
        if !IsDefined(book) {
          book = CBNameLetterBook.Get(GetGameInstance());
        }
        out += IsDefined(book) ? book.Letter(c) : "";
      }
    }
  }
  return out;
}

// Spaces off both ends, the wide one of a Chinese or Japanese keyboard too.
func CBCrewNameTrim(text: String) -> String {
  let s = text;
  let wide = "\u{3000}";
  let going = true;
  while going && StrLen(s) > 0 {
    going = false;
    if StrBeginsWith(s, " ") { s = StrRight(s, StrLen(s) - 1); going = true; }
    if StrEndsWith(s, " ") { s = StrLeft(s, StrLen(s) - 1); going = true; }
    if StrBeginsWith(s, wide) { s = StrRight(s, StrLen(s) - StrLen(wide)); going = true; }
    if StrEndsWith(s, wide) { s = StrLeft(s, StrLen(s) - StrLen(wide)); going = true; }
  }
  return s;
}

// ---- The names of the crew ------------------------------------------------------------------------------------------

public class CBCrewGivenName {
  public persistent let member: Int32;
  public persistent let letters: array<Int32>;   // CBNameToLetters
}

public class CBCrewNameBook extends ScriptableSystem {
  private persistent let m_names: array<ref<CBCrewGivenName>>;

  public static func Get(game: GameInstance) -> ref<CBCrewNameBook> {
    let c = GameInstance.GetScriptableSystemsContainer(game);
    return IsDefined(c) ? c.Get(n"CBCrewNameBook") as CBCrewNameBook : null;
  }

  // The name V gave them, or "" when V has not.
  public func NameOf(member: Int32) -> String {
    if member <= 0 {
      return "";
    }
    for n in this.m_names {
      if IsDefined(n) && n.member == member {
        return CBNameFromLetters(n.letters);
      }
    }
    return "";
  }

  // At most CrewNameMaxLength letters, spaces at the ends trimmed. "" gives them back their own.
  public func SetName(member: Int32, text: String) -> Void {
    if member <= 0 {
      return;
    }
    let keep: array<ref<CBCrewGivenName>>;
    for n in this.m_names {
      if IsDefined(n) && n.member != member {
        ArrayPush(keep, n);
      }
    }
    let given = new CBCrewGivenName();
    given.member = member;
    given.letters = CBNameToLetters(text, CBConfig.CrewNameMaxLength());
    if ArraySize(given.letters) > 0 {
      ArrayPush(keep, given);
    }
    this.m_names = keep;
  }

  public func Clear() -> Void {
    ArrayClear(this.m_names);
  }
}

// The name V gave this member, or "".
public func CBCrewGivenNameOf(id: Int32) -> String {
  let nb = CBCrewNameBook.Get(GetGameInstance());
  let given = IsDefined(nb) ? nb.NameOf(id) : "";
  if StrLen(given) > 0 {
    return given;
  }
  // A friend from another mod goes by the game's own name for them: one who joined before names could hold any script
  // has none kept, and would be given a stranger's.
  let book = CBCrewBook.Get(GetGameInstance());
  let m = IsDefined(book) ? book.Find(id) : null;
  return IsDefined(m) && m.kind == CBCrewAlly() ? CBCharacterRecordName(m.record) : "";
}

// The first word of a name.
public func CBFirstWord(name: String) -> String {
  let space = StrFindFirst(name, " ");
  return space > 0 ? StrLeft(name, space) : name;
}

// Their name without a nickname, the one their own thread goes by for the whole session.
public func CBCrewThreadName(sys: ref<CyberbaneSystem>, m: ref<CBCrewMember>) -> String {
  if !IsDefined(m) {
    return CBCrewGroupSender(GetGameInstance());
  }
  let given = CBCrewGivenNameOf(m.id);
  return StrLen(given) > 0 ? given : CBCrewFullNameNicked(sys, m.kind, m.faction, m.rival, m.seed, false, m.seat);
}

// The crew's group chat: under the crew's name once V has given it one.
public func CBCrewGroupSender(game: GameInstance) -> String {
  let name = CBCrewNameOf(game);
  return StrLen(name) > 0 ? name : CBCrewSender();
}

// Whose own thread this is, or null.
public func CBCrewMemberOfThread(sys: ref<CyberbaneSystem>, book: ref<CBCrewBook>, name: String) -> ref<CBCrewMember> {
  if !IsDefined(book) || StrLen(name) == 0 {
    return null;
  }
  let i = 0;
  while i < book.Count() {
    let m = book.At(i);
    i += 1;
    if IsDefined(m) && Equals(CBCrewThreadName(sys, m), name) {
      return m;
    }
  }
  return null;
}
