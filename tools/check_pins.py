"""Crash rule 19: Cyberbane never reads a map pin it may not own, and never reads a pin while the world map is making it.

Run from anywhere:  python -I tools/check_pins.py [scripts folder]   (check_pins.ps1 runs it for build and validate)
Exits 1 on any break.

  - A pin's name (GetDisplayName) is read in one place only, CBPinCaption (UI/RivalPin.reds), which reads it only for
    the variants Cyberbane's own pins wear. 3.0.9 read every pin's name, and pins of the game's or another mod's with
    no name behind them ended the game.
  - A wrapped CreateMappinUIProfile hands the pin on to wrappedMethod and decides by the variant it is handed. On the
    world map (WorldMapMenuGameController) and in the world (WorldMappinsContainerController) it never reads the pin at
    all: the world map makes its pins in parallel jobs while the game adds and takes pins away. Anywhere else a read
    comes only after CBOurPinVariant(mappinVariant).
  - No other method of WorldMapMenuGameController that is handed a pin reads it.
  - The world map's gang rows (UI/TurfMap.reds): the wrapped OnGangListItemSpawned hands the row's widget on to
    wrappedMethod and touches it no other way, and what goes in the row is decided by data only (CBMapGangInstead and
    its helpers read the hovered district's record, the row's record and Cyberbane's books: no pin, no widget).
"""
import pathlib
import re
import sys

SRC = pathlib.Path(sys.argv[1]) if len(sys.argv) > 1 else \
      pathlib.Path(__file__).resolve().parent.parent / "src" / "r6" / "scripts" / "Cyberbane"
NO_READ = {"WorldMapMenuGameController", "WorldMappinsContainerController"}
ROW_DECIDERS = {"CBMapGangInstead", "CBMapRowOfLoser", "CBMapListsGang"}


def code_of(text: str) -> str:
    """The text with comments blanked, keeping every offset."""
    out = re.sub(r"/\*.*?\*/", lambda m: re.sub(r"[^\n]", " ", m.group(0)), text, flags=re.S)
    return re.sub(r"//[^\n]*", lambda m: " " * len(m.group(0)), out)


def functions(code: str):
    """(annotation class or "", name, parameters, body) for every function with a body."""
    for m in re.finditer(r"func\s+(\w+)\s*\(", code):
        start = code.find("{", m.end())
        semi = code.find(";", m.end())
        if start < 0 or (0 <= semi < start and "=" not in code[m.end():semi] and "{" not in code[m.end():semi]):
            continue
        depth, i = 0, start
        while i < len(code):
            if code[i] == "{":
                depth += 1
            elif code[i] == "}":
                depth -= 1
                if depth == 0:
                    break
            i += 1
        head = code[max(0, m.start() - 300):m.start()]
        wrap = re.findall(r"@wrapMethod\((\w+)\)", head)
        between = head[head.rfind("@wrapMethod"):] if wrap else ""
        cls = wrap[-1] if wrap and "}" not in between else ""
        yield cls, m.group(1), code[m.end():start], code[start:i + 1]


def main() -> int:
    breaks = []
    for path in sorted(SRC.rglob("*.reds")):
        code = code_of(path.read_text(encoding="utf-8"))
        rel = path.relative_to(SRC)
        for cls, name, params, body in functions(code):
            pinny = re.search(r"IMappin|GetMappin\(|\bmappin\b", params + body)
            if pinny and "GetDisplayName(" in body and name != "CBPinCaption":
                breaks.append(f"{rel}: {name} reads a pin's name; only CBPinCaption may")
            # MappinUtils.GetDistrictRecord is the district's record by its enum, the one thing it may ask the map's side.
            if name in ROW_DECIDERS and re.search(r"Mappin|ink[A-Z]\w*|GetController|GetWidget|\bthis\.",
                                                  body.replace("MappinUtils.GetDistrictRecord(", "")):
                breaks.append(f"{rel}: {name} decides a map gang row from more than data")
            if cls == "WorldMapMenuGameController" and name == "OnGangListItemSpawned":
                widget = re.search(r"(\w+)\s*:\s*ref<inkWidget>", params)
                uses = re.findall(r"[^\n]*\b" + widget.group(1) + r"\b[^\n]*", body) if widget else []
                if not widget or any("wrappedMethod(" + widget.group(1) not in u for u in uses):
                    breaks.append(f"{rel}: {cls}.{name} touches the row's widget other than handing it to wrappedMethod")
            if not cls or not re.search(r"\w+\s*:\s*wref<IMappin>", params):
                continue
            pin = re.search(r"(\w+)\s*:\s*wref<IMappin>", params).group(1)
            reads = [r for r in re.finditer(r"\b" + pin + r"\b", body)
                     if not re.match(r"\s*\(\s*$", body[max(0, r.start() - 14):r.start()].replace("wrappedMethod", ""))
                     and not body[max(0, r.start() - 14):r.start()].rstrip().endswith("wrappedMethod(")]
            if not reads:
                continue
            if cls in NO_READ or (cls == "WorldMapMenuGameController"):
                breaks.append(f"{rel}: {cls}.{name} reads the pin it is handed; decide by the variant instead")
                continue
            if name == "CreateMappinUIProfile":
                gate = body.find("CBOurPinVariant(mappinVariant)")
                if gate < 0 or gate > reads[0].start():
                    breaks.append(f"{rel}: {cls}.{name} reads the pin before CBOurPinVariant(mappinVariant)")
    for b in breaks:
        print("BREAK   " + b)
    print(f"Pins: {len(breaks)} break(s) of crash rule 19.")
    return 1 if breaks else 0


if __name__ == "__main__":
    sys.exit(main())
