module Cyberbane.Api11

// Cyberbane's extension API, level 11.
//
// The marker for level 11: while this module exists, every call in CyberbaneAPI's level 11 block exists, with the names and
// arguments in README's "For mod authors". Guard calls to them with `@if(ModuleExists("Cyberbane.Api11"))`.

public func CyberbaneApi11Present() -> Bool {
  return CBApiLevel() >= 11;
}
