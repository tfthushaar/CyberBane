module Cyberbane.Api6

// Cyberbane's extension API, level 6.
//
// The marker for level 6: while this module exists, every call in CyberbaneAPI's level 6 block, CBIntelListener and the
// level 6 signals exist, with the names and arguments in README's "For mod authors". Guard calls to them with
// `@if(ModuleExists("Cyberbane.Api6"))`.

public func CyberbaneApi6Present() -> Bool {
  return CBApiLevel() >= 6;
}
