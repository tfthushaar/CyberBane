// Cyberbane - Localization (spec §15), via Codeware localization.
//
// This file carries a module header so it can import Codeware's localization types. The provider registers itself
// automatically (ModLocalizationProvider queues its registration in OnAttach).

module Cyberbane.Localization

import Codeware.Localization.*

public class CBLocalizationProvider extends ModLocalizationProvider {
  // Each language's package is built once a session: its DefineTexts is the whole of the mod's text, and Codeware asks
  // for a package more than once (for its own lookup and for the game's).
  private let m_english: ref<ModLocalizationPackage>;
  private let m_langs: array<CName>;
  private let m_packs: array<ref<ModLocalizationPackage>>;
  private let m_checked: Bool;

  public func GetPackage(language: CName) -> ref<ModLocalizationPackage> {
    if !this.m_checked {
      this.m_checked = true;
      CBTranslationCheck();
    }
    if Equals(language, n"en-us") {
      if !IsDefined(this.m_english) {
        this.m_english = new CBLocalizationEnUs();
      }
      return this.m_english;
    }
    let i = ArrayFindFirst(this.m_langs, language);
    if i >= 0 && i < ArraySize(this.m_packs) {
      return this.m_packs[i];
    }
    let found = CBFindTranslation(language);
    ArrayPush(this.m_langs, language);
    ArrayPush(this.m_packs, found);
    return found;
  }

  public func GetFallback() -> CName {
    return n"en-us";
  }
}

// A line for a key without asking the game (CBT, when the game hands back nothing at all): Codeware's own table first,
// which holds the player's language and is filled by script even when the game's lookup is not (LocalizationSystem,
// GetText answers the key itself for a key it lacks), then Cyberbane's English, read from its own package, built once
// when first needed and kept. "" for a key the English does not have.
public func CBEnglishText(key: CName) -> String {
  let k = NameToString(key);
  let ls = LocalizationSystem.GetInstance(GetGameInstance());
  if IsDefined(ls) {
    let own = ls.GetText(k);
    if StrLen(own) > 0 && NotEquals(own, k) {
      return own;
    }
  }
  let pack = CBEnglishPack();
  if !IsDefined(pack) {
    return "";
  }
  let entries = pack.GetEntries(EntryType.Interface);
  if !IsDefined(entries) {
    return "";
  }
  let entry = entries.Get(LocalizationEntry.Hash(k)) as LocalizationEntry;
  return IsDefined(entry) ? entry.GetVariant(PlayerGender.Default) : "";
}

// Cyberbane's English package, built once a launch when first needed and kept (null during a world transition).
func CBEnglishPack() -> ref<ModLocalizationPackage> {
  let rt = CyberbaneRuntime.Get();
  if !IsDefined(rt) {
    return null;
  }
  let pack = rt.englishPack as ModLocalizationPackage;
  if !IsDefined(pack) {
    pack = new CBLocalizationEnUs();
    rt.englishPack = pack;
  }
  return pack;
}

// What a translator needs after an update, in the log as their package loads: how much of the English it covers, the
// lines still in English, keys the English does not have (misspelt, or lines Cyberbane dropped), and lines that lost
// or gained a numbered slot, where a name or a number would go missing or {1} show as it is. The full lists:
// tools/translate.py check.
func CBTranslationReport(language: CName, pkg: ref<ModLocalizationPackage>) -> Void {
  let english = CBEnglishPack();
  if !IsDefined(english) || !IsDefined(pkg) {
    return;
  }
  let ours = english.GetEntries(EntryType.Interface);
  let theirs = pkg.GetEntries(EntryType.Interface);
  if !IsDefined(ours) || !IsDefined(theirs) {
    return;
  }
  let lang = NameToString(language);
  let total = 0;
  let missing = 0;
  let missingList = "";
  let slots = 0;
  let slotList = "";
  let englishLines = english.GetEntriesList(EntryType.Interface);   // a local, never a temporary (crash rules)
  for value in englishLines {
    let e = value as LocalizationEntry;
    if IsDefined(e) {
      total += 1;
      let hash = LocalizationEntry.Hash(e.GetKey());
      if !theirs.KeyExist(hash) {
        missing += 1;
        if missing <= 25 {
          missingList += (missing > 1 ? ", " : "") + e.GetKey();
        }
      } else {
        let t = theirs.Get(hash) as LocalizationEntry;
        let gap = "";
        if IsDefined(t) {
          gap = CBSlotGap(e.GetVariant(PlayerGender.Default), t.GetVariant(PlayerGender.Female));
          if StrLen(gap) == 0 {
            gap = CBSlotGap(e.GetVariant(PlayerGender.Default), t.GetVariant(PlayerGender.Male));
          }
        }
        if StrLen(gap) > 0 {
          slots += 1;
          if slots <= 25 {
            slotList += (slots > 1 ? ", " : "") + e.GetKey() + " (" + gap + ")";
          }
        }
      }
    }
  }
  let extra = 0;
  let extraList = "";
  let theirLines = pkg.GetEntriesList(EntryType.Interface);
  for value in theirLines {
    let t = value as LocalizationEntry;
    if IsDefined(t) && !ours.KeyExist(LocalizationEntry.Hash(t.GetKey())) {
      extra += 1;
      if extra <= 25 {
        extraList += (extra > 1 ? ", " : "") + t.GetKey();
      }
    }
  }
  FTLog(s"[Cyberbane][Localization] \(lang): \(total - missing) of \(total) lines translated, \(missing) still in English.");
  if missing > 0 {
    FTLog(s"[Cyberbane][Localization] \(lang), still in English\(missing > 25 ? " (the first 25)" : ""): \(missingList)");
  }
  if extra > 0 {
    FTLog(s"[Cyberbane][Localization] \(lang), \(extra) keys Cyberbane does not have (misspelt, or lines it dropped)\(extra > 25 ? ", the first 25" : ""): \(extraList)");
  }
  if slots > 0 {
    FTLog(s"[Cyberbane][Localization] \(lang), \(slots) lines whose numbered slots differ from the English\(slots > 25 ? ", the first 25" : ""): \(slotList)");
  }
}

// The numbered slots ({0} to {9}) one line has and the other does not, as "{1} {2}"; "" when they match.
func CBSlotGap(english: String, theirs: String) -> String {
  let out = "";
  let i = 0;
  while i < 10 {
    let mark = "{" + IntToString(i) + "}";
    if NotEquals(StrContains(english, mark), StrContains(theirs, mark)) {
      out += (StrLen(out) > 0 ? " " : "") + mark;
    }
    i += 1;
  }
  return out;
}

// The translation for a language, if one is installed: a package class whose name ends in CyberbaneText_<language>.
func CBFindTranslation(language: CName, opt quiet: Bool) -> ref<ModLocalizationPackage> {
  let want = "CyberbaneText_" + StrReplaceAll(NameToString(language), "-", "_");
  let classes = Reflection.GetDerivedClasses(n"Codeware.Localization.ModLocalizationPackage");
  if ArraySize(classes) == 0 {
    classes = Reflection.GetDerivedClasses(n"ModLocalizationPackage");
  }
  for cls in classes {
    // GetDerivedClasses already hands back only packages, and the `as` below checks the made object's class. Never ask
    // a ReflectionClass IsA: Codeware 1.23.0 renamed that test IsSame, and the old name then compiled against every
    // object's own IsA, asked of the reflection object itself, so it was false for every translation (tools/check_reflection.py).
    if IsDefined(cls) && !cls.IsAbstract() && !cls.IsNative() && StrEndsWith(NameToString(cls.GetName()), want) {
      // The compiler warns this cast "cannot succeed": MakeHandle is declared to return an ISerializable, which 2.5's
      // script declarations don't relate to IScriptable (2.31's call the same cast redundant), so no cast is quiet on
      // both. `as` checks the object's real class at run time; CBTranslationCheck proves it once a launch.
      let pkg = cls.MakeHandle() as ModLocalizationPackage;
      if IsDefined(pkg) {
        if !quiet {
          FTLog(s"[Cyberbane][Localization] Translation for \(NameToString(language)) loaded from \(NameToString(cls.GetName())).");
          CBTranslationReport(language, pkg);
        }
        return pkg;
      }
      if !quiet {
        FTLog(s"[Cyberbane][Localization] Translation class \(NameToString(cls.GetName())) found for \(NameToString(language)), but it could not be made: English stays.");
      }
    }
  }
  return null;
}

// Once a launch: Cyberbane's own one-line package, made the way a translation is, so the log says whether translations
// can load on this setup before anybody has shipped one.
func CBTranslationCheck() -> Void {
  let pkg = CBFindTranslation(n"cb-check", true);
  if IsDefined(pkg) {
    FTLog("[Cyberbane][Localization] Translations can load here: Cyberbane's test package was made the way a translation is.");
  } else {
    FTLog("[Cyberbane][Localization] Translations cannot load here: Cyberbane's test package could not be made. Please report this with your log.");
  }
}

public class CyberbaneText_cb_check extends ModLocalizationPackage {
  protected func DefineTexts() -> Void {
    this.Text("Cyberbane-LoaderCheck", "ok");
  }
}
