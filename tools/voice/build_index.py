"""Index every line V speaks in the game: its words (female and male V) and the .wem take for each.

Input is the game's own localization files, extracted and serialized to JSON with WolvenKit CLI 9.1.0
(see tools/voice/README.md):
  - subtitles\\**\\*.json        stringId -> femaleVariant / maleVariant (the words)
  - voiceovermap*.json          stringId -> femaleResPath / maleResPath (the .wem takes)

A take is V's when its file name starts with "v_" (v_q103_m_..., v_vset_...). Run with python -I, since the input is
the game's data:

  python -I tools/voice/build_index.py <serialized json dir> [more dirs] -o vlines.json
"""

import argparse
import json
import os
import sys


def load(path):
    with open(path, encoding="utf-8") as f:
        return json.load(f)


def entries(doc):
    try:
        return doc["Data"]["RootChunk"]["root"]["Data"]["entries"]
    except (KeyError, TypeError):
        return []


def depot(res):
    try:
        return res["DepotPath"]["$value"] or ""
    except (KeyError, TypeError):
        return ""


def is_v(path):
    return os.path.basename(path).lower().startswith("v_")


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("dirs", nargs="+")
    ap.add_argument("-o", "--out", required=True)
    args = ap.parse_args()

    words = {}   # stringId -> (female, male, source file)
    takes = {}   # stringId -> (female wem, male wem)
    for root in args.dirs:
        for name in sorted(os.listdir(root)):
            if not name.endswith(".json"):
                continue
            doc = load(os.path.join(root, name))
            kind = doc.get("Data", {}).get("RootChunk", {}).get("root", {}).get("Data", {}).get("$type", "")
            if kind == "locVoiceoverMap":
                for e in entries(doc):
                    f, m = depot(e.get("femaleResPath")), depot(e.get("maleResPath"))
                    if is_v(f) or is_v(m):
                        takes[str(e.get("stringId"))] = (f, m)
            elif kind == "localizationPersistenceSubtitleEntries":
                for e in entries(doc):
                    sid = str(e.get("stringId"))
                    if sid not in words:
                        words[sid] = (e.get("femaleVariant") or "", e.get("maleVariant") or "", name)

    lines = []
    for sid, (f, m) in takes.items():
        w = words.get(sid)
        if not w:
            continue
        text_f = w[0]
        text_m = w[1] or w[0]   # an empty male variant means both say the same words
        lines.append({"id": sid, "f": text_f, "m": text_m, "wem_f": f, "wem_m": m, "src": w[2]})
    lines.sort(key=lambda x: (x["src"], x["id"]))
    with open(args.out, "w", encoding="utf-8") as out:
        json.dump(lines, out, ensure_ascii=False, indent=0)
    print(f"V's lines with words and takes: {len(lines)} (takes {len(takes)}, subtitle lines {len(words)})")


if __name__ == "__main__":
    sys.exit(main())
