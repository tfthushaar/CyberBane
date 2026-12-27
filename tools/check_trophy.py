"""Every weapon a gang NPC can carry either is a weapon V can own, or turns into V's own version of it.

Run:  python -I tools/check_trophy.py [game tweaks folder]
Exits 1 on any break.

A Rival's trophy is the first weapon of theirs V can own (Rivals/RivalMoments.reds, CBTrophyRecordOf). Gorilla arms on a
Tyger Claw are `Items.NPC_Strong_Arms`, tagged NPCMeleeware and HideInUI: given as it was, "you took his gorilla arms"
put an item nowhere V could see. This walks TweakDB as text the way the game builds it (a record takes its parent's
fields, and `tags +=` adds to its parent's tags), and checks the two answers Cyberbane gives:

  - CBWeaponVCanOwn: neither NPCMeleeware nor HideInUI among the record's tags;
  - CBPlayerChromeFor: an NPC arm maps by its item type to `Items.Advanced<Family>[<Element>]<Quality>`, and every
    record that can come back must exist, be one V can own, and be a weapon (CBRivalTrophy looks it up as one);
  - the iconics Cyberbane drops (Spawn/Loot.reds, CBLootIconics) pass the same gate (CBLootValid), so each must exist
    and be V's to own, or it would never drop.
"""
import pathlib
import re
import sys

TWEAKS = pathlib.Path(sys.argv[1]) if len(sys.argv) > 1 else \
         pathlib.Path(r"D:/SteamLibrary/steamapps/common/Cyberpunk 2077/tools/redmod/tweaks")
DB = TWEAKS / "base" / "gameplay" / "static_data" / "database"

FAMILIES = {"Cyb_StrongArms": "StrongArms", "Cyb_MantisBlades": "MantisBlades",
            "Cyb_NanoWires": "NanoWires", "Cyb_Launcher": "ProjectileLauncher"}
ELEMENTS = ["", "Electric", "Thermal", "Chemical"]
QUALITIES = ["Uncommon", "Rare", "Epic", "Legendary"]   # CBQualityName 1..4, what CBArmouryChromeRecord steps down
NOT_V = {"NPCMeleeware", "HideInUI"}

HEAD = re.compile(r"^([A-Za-z_][\w.]*)\s*:\s*([A-Za-z_][\w.]*)\s*$")
TAGS = re.compile(r"^\s*(?:CName\[\]\s+)?tags\s*(\+?=)\s*$|^\s*(?:CName\[\]\s+)?tags\s*(\+?=)\s*\[(.*?)\]\s*;", re.S)
FIELD = re.compile(r'^\s*(?:fk<\s*\w+\s*>\s+)?(itemType)\s*=\s*"([^"]+)"', re.M)


def records():
    """name -> (parent, tag op, tags, itemType) for every top-level record of package Items."""
    out = {}
    for f in DB.rglob("*.tweak"):
        text = f.read_text(encoding="utf-8", errors="replace")
        if not re.search(r"^package Items\b", text, re.M):
            continue
        lines = text.splitlines()
        i = 0
        while i < len(lines):
            m = HEAD.match(lines[i])
            if not m or i + 1 >= len(lines) or not lines[i + 1].startswith("{"):
                i += 1
                continue
            name, parent = m.group(1), m.group(2)
            depth, j, body = 0, i + 1, []
            while j < len(lines):
                depth += lines[j].count("{") - lines[j].count("}")
                body.append(lines[j])
                if depth <= 0 and j > i + 1:
                    break
                j += 1
            block = "\n".join(body)
            op, tags = None, []
            tm = re.search(r"^\s*(?:CName\[\]\s+)?tags\s*(\+?=)\s*\[(.*?)\]", block, re.S | re.M)
            if tm:
                op = tm.group(1)
                tags = re.findall(r'"([^"]+)"', tm.group(2))
            it = FIELD.search(block)
            out["Items." + name] = (parent if "." in parent else "Items." + parent, op, tags,
                                    it.group(2).split(".")[-1] if it else None)
            i = j + 1
    return out


def resolve(db, name, seen=None):
    """(tags, itemType) of a record with everything it takes from its parents."""
    seen = seen or set()
    if name not in db or name in seen:
        return set(), None
    seen.add(name)
    parent, op, tags, kind = db[name]
    ptags, pkind = resolve(db, parent, seen)
    have = set(tags) if op == "=" else ptags | set(tags)
    return have, kind or pkind


def is_weapon(db, name, seen=None):
    """Does the record come down from the weapon schema (WeaponItem, package RTDB, so not in the list itself)?"""
    seen = seen or set()
    while name in db and name not in seen:
        seen.add(name)
        name = db[name][0]
    return name == "Items.WeaponItem"


def npc_weapons():
    """Every Items.* record an NPC record of a gang or corporation hands out as an equipment item."""
    found = set()
    for f in (DB / "characters").rglob("*.tweak"):
        found |= set(re.findall(r'item\s*=\s*"(Items\.[\w]+)"', f.read_text(encoding="utf-8", errors="replace")))
    return found


def iconics():
    """The records CBLootIconics lists, from the script."""
    loot = pathlib.Path(__file__).resolve().parent.parent / "src" / "r6" / "scripts" / "Cyberbane" / "Spawn" / "Loot.reds"
    text = loot.read_text(encoding="utf-8", errors="replace")
    body = re.search(r"func CBLootIconics\(\)[^{]*\{(.*?)\n\}", text, re.S)
    return re.findall(r't"(Items\.\w+)"', body.group(1)) if body else []


def main():
    if not DB.is_dir():
        print(f"check_trophy: no game tweaks at {TWEAKS}, skipped (pass the folder as the first argument)")
        return 0
    db = records()
    breaks = []
    mapped = 0
    for w in sorted(npc_weapons()):
        if w not in db:
            continue
        tags, kind = resolve(db, w)
        if not (tags & NOT_V):
            continue
        family = FAMILIES.get(kind)
        if family is None:
            continue   # not a weapon V could have the like of (a fist, a prop): CBTrophyRecordOf moves on
        for element in ELEMENTS:
            for q in QUALITIES:
                rec = f"Items.Advanced{family}{element}{q}"
                if rec not in db:
                    breaks.append(f"{w} ({kind}) would look for {rec}, which the game does not have")
                    continue
                rtags, _ = resolve(db, rec)
                if rtags & NOT_V:
                    breaks.append(f"{rec} is not V's to own: {sorted(rtags & NOT_V)}")
                if not is_weapon(db, rec):
                    breaks.append(f"{rec} is not a weapon record: CBRivalTrophy would say nothing was worth taking")
        mapped += 1
    for family in FAMILIES.values():
        rtags, _ = resolve(db, f"Items.{family}")
        if rtags & NOT_V:
            breaks.append(f"Items.{family} (V's own) carries {sorted(rtags & NOT_V)}: the rule would refuse V's arms")
    pool = iconics()
    if not pool:
        breaks.append("CBLootIconics lists nothing this check can read")
    for rec in pool:
        if rec not in db:
            breaks.append(f"iconic {rec} is not a record the game has")
            continue
        rtags, _ = resolve(db, rec)
        if rtags & NOT_V:
            breaks.append(f"iconic {rec} is not V's to own: {sorted(rtags & NOT_V)}")
    for b in breaks:
        print("BREAK", b)
    print(f"check_trophy: {mapped} NPC-only arms map to V's own, {len(pool)} iconics checked; {len(breaks)} breaks")
    return 1 if breaks else 0


if __name__ == "__main__":
    sys.exit(main())
