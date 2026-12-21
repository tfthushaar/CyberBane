module Cyberbane.Api8

// Cyberbane's extension API, level 8.
//
// The marker for level 8: while this module exists, every call in CyberbaneAPI's level 8 block exists, with the names and
// arguments in README's "For mod authors". Guard calls to them with `@if(ModuleExists("Cyberbane.Api8"))`.

public func CyberbaneApi8Present() -> Bool {
  return CBApiLevel() >= 8;
}
