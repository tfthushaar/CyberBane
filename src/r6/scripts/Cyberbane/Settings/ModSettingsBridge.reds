// Cyberbane - Mod Settings bridge
//
// Every call into Mod Settings goes through here, compiled only when its module is installed. Without it Cyberbane runs
// on its default settings.

@if(ModuleExists("ModSettingsModule"))
public func CBModSettingsMods() -> array<CName> {
  return ModSettings.GetMods();
}

@if(!ModuleExists("ModSettingsModule"))
public func CBModSettingsMods() -> array<CName> {
  let none: array<CName>;
  return none;
}

@if(ModuleExists("ModSettingsModule"))
public func CBModSettingsListen(s: ref<IScriptable>) -> Void {
  ModSettings.RegisterListenerToClass(s);
  ModSettings.RegisterListenerToModifications(s);
}

@if(!ModuleExists("ModSettingsModule"))
public func CBModSettingsListen(s: ref<IScriptable>) -> Void {
}

@if(ModuleExists("ModSettingsModule"))
public func CBModSettingsUnlisten(s: ref<IScriptable>) -> Void {
  ModSettings.UnregisterListenerToClass(s);
  ModSettings.UnregisterListenerToModifications(s);
}

@if(!ModuleExists("ModSettingsModule"))
public func CBModSettingsUnlisten(s: ref<IScriptable>) -> Void {
}

// Whether Mod Settings is installed, for the log.
@if(ModuleExists("ModSettingsModule"))
public func CBModSettingsPresent() -> Bool = true

@if(!ModuleExists("ModSettingsModule"))
public func CBModSettingsPresent() -> Bool = false

// The categories of one mod's page, asked only of a mod on Mod Settings' own list. Mod Settings 0.2.24 and older take the
// game down when asked about a mod they have no page for (ModSettings.cpp, GetCategories: mods[modName]->classes on the
// null it inserts), and 0.2.21 is the last build for game 2.31: asking about Street Allegiance on a game without it
// crashed every 2.31 player in 3.0.6. The only call that names a mod goes through here.
@if(ModuleExists("ModSettingsModule"))
func CBModSettingsCategories(mod: CName) -> array<CName> {
  let mods = ModSettings.GetMods();
  if !ArrayContains(mods, mod) {
    let none: array<CName>;
    return none;
  }
  return ModSettings.GetCategories(mod);
}

// The stored value of an enum setting another mod keeps in Mod Settings, found by its mod and label keys. -1 when there
// is no such setting.
@if(ModuleExists("ModSettingsModule"))
public func CBModSettingsEnumByLabel(mod: CName, label: CName) -> Int32 {
  let cats = CBModSettingsCategories(mod);
  let c = 0;
  while c < ArraySize(cats) {
    let vars = ModSettings.GetVars(mod, cats[c]);
    let v = 0;
    while v < ArraySize(vars) {
      let e = vars[v] as ModConfigVarEnum;
      if IsDefined(e) && Equals(e.GetDisplayName(), label) {
        return e.GetValue();
      }
      v += 1;
    }
    c += 1;
  }
  return -1;
}

@if(!ModuleExists("ModSettingsModule"))
public func CBModSettingsEnumByLabel(mod: CName, label: CName) -> Int32 = -1

// Every switch and choice another mod keeps in Mod Settings, in one pass: each one's label, and its value (a switch as
// 0 or 1, a choice as its stored value). False when Mod Settings has nothing of that mod's.
@if(ModuleExists("ModSettingsModule"))
public func CBModSettingsReadMod(mod: CName, out labels: array<CName>, out values: array<Int32>) -> Bool {
  ArrayClear(labels);
  ArrayClear(values);
  let cats = CBModSettingsCategories(mod);
  let c = 0;
  while c < ArraySize(cats) {
    let vars = ModSettings.GetVars(mod, cats[c]);
    let v = 0;
    while v < ArraySize(vars) {
      let b = vars[v] as ModConfigVarBool;
      if IsDefined(b) {
        ArrayPush(labels, b.GetDisplayName());
        ArrayPush(values, b.GetValue() ? 1 : 0);
      } else {
        let e = vars[v] as ModConfigVarEnum;
        if IsDefined(e) {
          ArrayPush(labels, e.GetDisplayName());
          ArrayPush(values, e.GetValue());
        }
      }
      v += 1;
    }
    c += 1;
  }
  return ArraySize(labels) > 0;
}

@if(!ModuleExists("ModSettingsModule"))
public func CBModSettingsReadMod(mod: CName, out labels: array<CName>, out values: array<Int32>) -> Bool {
  ArrayClear(labels);
  ArrayClear(values);
  return false;
}
