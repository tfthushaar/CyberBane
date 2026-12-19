// Cyberbane - The words the player reads, looked up by key
//
// Every line Cyberbane shows the player is a key now, with its English in Localization/en-us/English.reds and any other
// language in a package of the translator's own (Localization/CyberbaneLocalization.reds finds it by name). Log lines
// are not: they are for bug reports.

import Cyberbane.Localization.*

public func CBT(key: CName) -> String {
  let s = GetLocalizedTextByKey(key);
  if StrLen(s) > 0 {
    return s;
  }
  // The game handed back nothing. On a setup whose mod texts never load (Codeware's localization not running) that is
  // every line, and the player read keys instead of words: there, Cyberbane reads its own English.
  if CBLocalizationDown() {
    let english = CBEnglishText(key);
    if StrLen(english) > 0 {
      return english;
    }
  }
  return NameToString(key);
}

// Is the game not handing Cyberbane its words at all? Asked of a line every language has. Not known until V is in the
// world: before the game's localization has loaded the answer is empty everywhere, and a line kept then (a title's name)
// stays a key, looked up again when shown (CBDisplay), so a translated game still shows it translated. Settled once a
// session either way.
public func CBLocalizationDown() -> Bool {
  let rt = CyberbaneRuntime.Get();
  if !IsDefined(rt) {
    return false;
  }
  if rt.locState == 0 {
    if StrLen(GetLocalizedTextByKey(n"Cyberbane-Probe")) > 0 {
      rt.locState = 1;
    } else {
      let player = GetPlayer(GetGameInstance());
      if IsDefined(player) && player.IsAttached() {
        rt.locState = 2;
        FTLog("[Cyberbane][Localization] The game is not handing mods their texts: Cyberbane reads them from Codeware's table, or its own English. Mod Settings reads its labels itself, so they show as keys. Please report this with red4ext/logs/red4ext.log and the newest red4ext/plugins/Codeware/Codeware-*.log.");
      }
    }
  }
  return rt.locState == 2;
}

// Told once a session, in the world: the player saw keys in Mod Settings and in Cyberbane's own screens and had no way to
// know their setup, not the mod, was why.
public func CBLocalizationNotice(game: GameInstance) -> Void {
  let rt = CyberbaneRuntime.Get();
  if !IsDefined(rt) || rt.locTold {
    return;
  }
  if rt.locState == 0 {
    CBLocalizationDown();
  }
  // Asked once more: texts that only came in late are working now, and nothing is wrong.
  if rt.locState == 2 && StrLen(GetLocalizedTextByKey(n"Cyberbane-Probe")) > 0 {
    rt.locState = 1;
  }
  if rt.locState == 2 {
    rt.locTold = true;
    CBSystemNote(game, CBT(n"Cyberbane-Localization-NotLoading"), 12.0);
  }
}

// Text worked out once and kept (a title's name, a trait's), shown now: still a key if it was kept before the game's
// localization had loaded, so it is looked up again. The expansions' keys as well (CyberbaneCorpo-, CyberbaneMadmax-):
// in a translated game their History lines showed the key.
public func CBDisplay(kept: String) -> String {
  return StrBeginsWith(kept, "Cyberbane") && StrContains(kept, "-") && !StrContains(kept, " ") ? CBT(StringToName(kept)) : kept;
}

// A slot that opens a sentence starts it with a capital: "Heads up. the Tyger Claws just sent people your way." 207
// English lines put a name or a gang straight after a full stop, and the gang's name carries its article in lower case,
// so it is done here, where every line is filled in, never line by line.
public func CBTf(key: CName, slots: array<String>) -> String {
  let out = CBT(key);
  let i = 0;
  let n = ArraySize(slots);
  while i < n {
    let mark = "{" + IntToString(i) + "}";
    if StrContains(out, mark) {
      let capped = CBCapFirst(slots[i]);
      if NotEquals(capped, slots[i]) {
        out = CBTfCapAfter(out, mark, capped);
      }
      out = StrReplaceAll(out, mark, slots[i]);
    }
    i += 1;
  }
  return out;
}

func CBTfCapAfter(text: String, mark: String, capped: String) -> String {
  let out = text;
  // The ellipsis first, kept as it is under a marker no line uses, so ". " below never sees its last dot.
  out = StrReplaceAll(out, "... " + mark, "<CBEllipsis>" + mark);
  out = StrReplaceAll(out, ". " + mark, ". " + capped);
  out = StrReplaceAll(out, ".  " + mark, ".  " + capped);
  out = StrReplaceAll(out, "! " + mark, "! " + capped);
  out = StrReplaceAll(out, "? " + mark, "? " + capped);
  out = StrReplaceAll(out, ".\" " + mark, ".\" " + capped);
  out = StrReplaceAll(out, "!\" " + mark, "!\" " + capped);
  out = StrReplaceAll(out, "?\" " + mark, "?\" " + capped);
  out = StrReplaceAll(out, "\n" + mark, "\n" + capped);
  out = StrReplaceAll(out, "<CBEllipsis>" + mark, "... " + mark);
  return out;
}
