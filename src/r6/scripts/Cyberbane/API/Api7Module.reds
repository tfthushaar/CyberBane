module Cyberbane.Api7

// Cyberbane's extension API, level 7.
//
// The marker for level 7: while this module exists, every call in CyberbaneAPI's level 7 block exists, with the names and
// arguments in README's "For mod authors". Guard calls to them with `@if(ModuleExists("Cyberbane.Api7"))`.

public func CyberbaneApi7Present() -> Bool {
  return CBApiLevel() >= 7;
}
