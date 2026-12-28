module Cyberbane.Api10

// Cyberbane's extension API, level 10.
//
// The marker for level 10: while this module exists, every call in CyberbaneAPI's level 10 block exists, with the names and
// arguments in README's "For mod authors". Guard calls to them with `@if(ModuleExists("Cyberbane.Api10"))`.

public func CyberbaneApi10Present() -> Bool {
  return CBApiLevel() >= 10;
}
