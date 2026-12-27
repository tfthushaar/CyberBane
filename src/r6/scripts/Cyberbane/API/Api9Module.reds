module Cyberbane.Api9

// Cyberbane's extension API, level 9.
//
// The marker for level 9: while this module exists, every call in CyberbaneAPI's level 9 block exists, with the names and
// arguments in README's "For mod authors". Guard calls to them with `@if(ModuleExists("Cyberbane.Api9"))`.

public func CyberbaneApi9Present() -> Bool {
  return CBApiLevel() >= 9;
}
