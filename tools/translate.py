"""Make and keep a translation of Cyberbane, CyberBane MADMAX or the Corpo Expansion.

Needs Python 3.8 or newer and nothing else. Run it from anywhere:

  python translate.py new de-de            (add madmax or corpo for the expansions: new de-de madmax)
      Writes a translation file ready to work on, beside you: Cyberbane_de_de/German.reds, every line still in English,
      the class and module already named for your language. Each line ends with the English as a comment (// EN: ...),
      so the original stays in front of you while you replace the text.

  python translate.py update Cyberbane_de_de/German.reds
      After the mod updates: rewrites your file against the new English, in its order. Everything you translated is
      kept. New lines come in English, marked "// NEW"; a line whose English changed is marked "// CHANGED" with the
      old English beside it; lines the mod dropped are set aside, commented out, at the bottom. Your old file is kept
      as German.reds.bak. Search your file for NEW and CHANGED, translate, delete the marks.

  python translate.py check Cyberbane_de_de/German.reds
      Says how much is translated and lists every problem the game would show: a numbered slot like {0} lost or added
      (a name or a number goes missing, or "{1}" shows as it is), a talk tag in square brackets dropped, a line that
      lost its leading space, keys the mod does not have (misspelt).

The English is found by itself when you run this from the game folder (the one with bin and r6) or from the mod's
repository; update and check tell the three mods apart by your file's class name. Otherwise say where it is:
--english "C:/Games/Cyberpunk 2077/r6/scripts/Cyberbane/Localization/en-us/English.reds".
"""

import os
import re
import sys

# The three mods: the English package's class, the prefix the mod finds a translation by, the folder name to suggest.
MODS = {
    "CBLocalizationEnUs": ("Cyberbane", "CyberbaneText_", "Cyberbane"),
    "MMLocalizationEnUs": ("CyberBane MADMAX", "CyberbaneMadmaxText_", "CyberbaneMadmax"),
    "CCLocalizationEnUs": ("CyberBane - Corpo Expansion", "CyberbaneCorpoText_", "CyberbaneCorpo"),
}

# The game's interface languages, and a file name for each.
LANGUAGES = {
    "ar-ar": "Arabic", "cz-cz": "Czech", "de-de": "German", "es-es": "Spanish", "es-mx": "SpanishLatam",
    "fr-fr": "French", "hu-hu": "Hungarian", "it-it": "Italian", "jp-jp": "Japanese", "kr-kr": "Korean",
    "pl-pl": "Polish", "pt-br": "PortugueseBrazil", "ru-ru": "Russian", "th-th": "Thai", "tr-tr": "Turkish",
    "ua-ua": "Ukrainian", "zh-cn": "ChineseSimplified", "zh-tw": "ChineseTraditional",
}

STRING = r'"((?:[^"\\]|\\.)*)"'
TEXT_LINE = re.compile(r'^(\s*)this\.Text\(\s*' + STRING + r'\s*,\s*' + STRING + r'(?:\s*,\s*' + STRING + r')?\s*\);(.*)$')
EN_NOTE = re.compile(r'//\s*EN:\s*' + STRING)
METHOD = re.compile(r'^\s*(?:protected |public |private )?func (Define\w*)\(\)')
CLASS = re.compile(r'^\s*public class (\w+) extends ModLocalizationPackage')
MODULE = re.compile(r'^\s*module\s+([\w.]+)')
SLOT = re.compile(r'\{\d\}')
MARKS = ("// NEW", "// CHANGED")


# What to call each mod on the command line (new de-de madmax).
MOD_WORDS = {"cyberbane": "CBLocalizationEnUs", "madmax": "MMLocalizationEnUs", "nomad": "MMLocalizationEnUs",
             "corpo": "CCLocalizationEnUs"}


def english_class(path):
    for line in read_lines(path):
        m = CLASS.match(line)
        if m:
            return m.group(1)
    return None


def find_english(given, want_class=None, want_prefix=None):
    """The English file: the one given, else the one here for the mod asked for (by its English class, or by the class
    prefix a translation carries), else the only one here."""
    if given:
        return given
    found = [t for t in english_candidates(bool(want_class or want_prefix)) if english_class(t) in MODS]
    if want_class:
        found = [t for t in found if english_class(t) == want_class]
    if want_prefix:
        found = [t for t in found if MODS[english_class(t)][1] == want_prefix]
    # Another mod's English is never the answer: every line would read as misspelt, or the wrong mod be written out.
    if not found and (want_class or want_prefix):
        mod = next(m[0] for c, m in MODS.items() if c == want_class or m[1] == want_prefix)
        sys.exit(f"This is for {mod}, and its English is not here. Run this from the game folder with {mod} installed, "
                 "or say where its English.reds is with --english PATH.")
    if len(found) > 1 and not want_class and not want_prefix:
        cb = [t for t in found if english_class(t) == "CBLocalizationEnUs"]
        if cb:
            print("Several mods are here; making Cyberbane's. For an expansion: new <language> madmax, or corpo.")
            found = cb
    if len(found) == 1:
        return found[0]
    if len(found) > 1:
        sys.exit("More than one English file fits; say which with --english PATH:\n  " + "\n  ".join(found))
    sys.exit("Could not find the English file. Run this from the game folder, or say where it is with --english PATH "
             "(the mod's r6/scripts/<mod>/Localization/en-us/English.reds).")


def english_candidates(asked):
    here = os.path.dirname(os.path.abspath(__file__))
    tries = []
    repo = os.path.dirname(here)
    # The mod's own repository; the other two's beside it as well, when it is known which mod is wanted.
    beside = os.path.dirname(repo)
    repos = [repo]
    if asked:
        try:
            repos += [os.path.join(beside, n) for n in sorted(os.listdir(beside)) if "cyberbane" in n.lower()]
        except OSError:
            pass   # nothing to read there: the game folder is still looked through below
    for one in repos:
        scripts = os.path.join(one, "src", "r6", "scripts")
        if os.path.isdir(scripts):
            for name in sorted(os.listdir(scripts)):
                tries.append(os.path.join(scripts, name, "Localization", "en-us", "English.reds"))
    for folder in ("Cyberbane", "CyberbaneMadmax", "CyberbaneCorpo"):
        tries.append(os.path.join(os.getcwd(), "r6", "scripts", folder, "Localization", "en-us", "English.reds"))
    seen = []
    for t in tries:
        if os.path.isfile(t) and os.path.abspath(t) not in [os.path.abspath(x) for x in seen]:
            seen.append(t)
    return seen


def read_lines(path):
    # The game reads these files as UTF-8 only; an editor set to ANSI or Unicode saves something it cannot read.
    try:
        with open(path, encoding="utf-8-sig") as f:
            text = f.read()
    except UnicodeDecodeError:
        sys.exit(f"{path} is not saved as UTF-8, so the game could not read it. Open it in your editor, save it again "
                 "with the encoding set to UTF-8 (Notepad: File > Save as > Encoding), and run this again. Nothing was "
                 "changed.")
    # Only real line ends: splitlines() also cuts at separators somebody pasted inside a text.
    lines = text.split("\n")
    if lines and lines[-1] == "":
        lines.pop()
    return lines


class English:
    """The English file, in order: every line kept, and for each this.Text line its key and texts."""

    def __init__(self, path):
        self.path = path
        self.lines = read_lines(path)
        self.cls = None
        self.module = None
        self.keys = []          # in file order
        self.texts = {}         # key -> tuple of the raw texts
        self.at = {}            # key -> index into lines
        self.method = {}        # key -> Define method it is in
        method = ""
        for i, line in enumerate(self.lines):
            m = CLASS.match(line)
            if m and not self.cls:
                self.cls = m.group(1)
            m = MODULE.match(line)
            if m and not self.module:
                self.module = m.group(1)
            m = METHOD.match(line)
            if m:
                method = m.group(1)
            m = TEXT_LINE.match(line)
            if m:
                key = m.group(2)
                texts = tuple(t for t in (m.group(3), m.group(4)) if t is not None)
                if key not in self.texts:
                    self.keys.append(key)
                self.texts[key] = texts
                self.at[key] = i
                self.method[key] = method
        if self.cls not in MODS:
            sys.exit(f"{path} is not one of the mods' English files (its class is {self.cls}).")
        self.mod, self.prefix, self.folder = MODS[self.cls]


class Translation:
    """A translator's file: their class and module, and for each key their texts and the English they worked from."""

    def __init__(self, path):
        self.path = path
        self.lines = read_lines(path)
        self.cls = None
        self.module = None
        self.texts = {}
        self.indent = {}
        self.en = {}            # key -> the English noted on the line (// EN: "..."), if any
        for line in self.lines:
            m = CLASS.match(line)
            if m and not self.cls:
                self.cls = m.group(1)
            m = MODULE.match(line)
            if m and not self.module:
                self.module = m.group(1)
            m = TEXT_LINE.match(line)
            if m:
                key = m.group(2)
                self.texts[key] = tuple(t for t in (m.group(3), m.group(4)) if t is not None)
                self.indent[key] = m.group(1)
                note = EN_NOTE.search(m.group(5) or "")
                if note:
                    self.en[key] = note.group(1)


def braces(line):
    """Opening minus closing braces on a line, outside its strings and its comment ({0} in a text is a slot)."""
    code = re.sub(STRING, '""', line).split("//", 1)[0]
    return code.count("{") - code.count("}")


def text_line(indent, key, texts, english=None):
    out = indent + 'this.Text("' + key + '", ' + ", ".join('"' + t + '"' for t in texts) + ");"
    if english is not None:
        out += ' // EN: "' + english + '"'
    return out


def problems(english_text, their_text):
    """What the game would show wrong with one translated line, as short notes."""
    out = []
    ours = set(SLOT.findall(english_text))
    theirs = set(SLOT.findall(their_text))
    if ours - theirs:
        out.append("lost " + " ".join(sorted(ours - theirs)))
    if theirs - ours:
        out.append("has " + " ".join(sorted(theirs - ours)) + " the English does not")
    tag = re.match(r'^\[[^\]]*\] ', english_text)
    if tag and not re.match(r'^\[[^\]]*\] ', their_text):
        out.append("dropped the tag in square brackets and its space (" + tag.group(0).strip() + ")")
    if english_text.startswith(" ") and not their_text.startswith(" "):
        out.append("lost its leading space")
    if english_text.count("\\n") != their_text.count("\\n") and "\\n" in english_text:
        out.append("has a different number of \\n line breaks")
    return out


def language_of(code):
    code = code.lower().replace("_", "-")
    if code not in LANGUAGES:
        print(f"Note: {code} is not one of the game's interface languages ({', '.join(sorted(LANGUAGES))}). "
              "Going ahead anyway.")
    return code, LANGUAGES.get(code, code.replace("-", "_"))


def header(en, code, name):
    return [
        f"// {en.mod} in {name} ({code}).",
        "//",
        "// Made with translate.py. To translate: replace the text in each this.Text(...) line, between the second pair of",
        "// quotes, and leave the key (the first text) as it is. The English it came from is at the end of the line",
        '// (// EN: "..."): leave that too, it is how "translate.py update" spots the lines the mod changes later.',
        "// Numbered slots like {0} and {1} are filled in by the game: put them wherever your language needs them.",
        "// Keep a talk tag in square brackets and the space after it (\"[Greet] \"), a leading space, and \\n breaks.",
        "// A line you have not translated yet can stay English: it is used until you do.",
        "// Put this file in r6/scripts/" + en.folder + "_" + code.replace("-", "_") + "/ and share that folder as a mod of",
        "// your own, with " + en.mod + " as a requirement. The game's log (CET's gamelog.log) says when it loaded and",
        "// how much of it is translated.",
        "",
    ]


def build(en, tr, code, name, cls, module):
    """The file, in the English file's order: header, module, import, the class, each method with its lines."""
    out = header(en, code, name)
    out.append(f"module {module}")
    out.append("")
    out.append("import Codeware.Localization.*")
    out.append("")
    started = False
    depth = 0
    new = changed = 0
    for i, line in enumerate(en.lines):
        if not started:
            if CLASS.match(line):
                started = True
                depth = braces(line)
                out.append(f"public class {cls} extends ModLocalizationPackage {{")
            continue
        if depth <= 0:
            break       # the class is over: anything after it is the mod's own, never the translation's
        depth += braces(line)
        m = TEXT_LINE.match(line)
        if not m:
            out.append(line)
            continue
        key = m.group(2)
        if en.at.get(key) != i:
            continue    # a key the English sets twice: its last line is the one that counts
        english = en.texts[key][0]
        indent = m.group(1)
        if tr is None:
            out.append(text_line(indent, key, en.texts[key], english))
            continue
        if key not in tr.texts:
            new += 1
            out.append(indent + "// NEW: translate this line")
            out.append(text_line(indent, key, en.texts[key], english))
            continue
        was = tr.en.get(key)
        if was is not None and was != english:
            changed += 1
            out.append(indent + '// CHANGED: the English was "' + was + '"')
        out.append(text_line(tr.indent.get(key, indent), key, tr.texts[key], english))
    if tr is not None:
        dropped = [k for k in tr.texts if k not in en.texts]
        if dropped:
            # Before the class's closing brace.
            while out and out[-1].strip() == "":
                out.pop()
            closing = out.pop() if out and out[-1].strip() == "}" else None
            out.append("")
            out.append(f"  // {en.mod} no longer has these lines (or their keys are misspelt). Kept here, switched off,")
            out.append("  // in case you want the words back; delete them when you are done.")
            for k in dropped:
                out.append("  // " + text_line("", k, tr.texts[k]))
            if closing is not None:
                out.append(closing)
        return out, new, changed, len(dropped)
    return out, 0, 0, 0


def cmd_new(en, args):
    if not args:
        sys.exit("Which language? For example: python translate.py new de-de")
    code, name = language_of(args[0])
    under = code.replace("-", "_")
    folder = en.folder + "_" + under
    path = os.path.join(os.getcwd(), folder, name + ".reds")
    if os.path.exists(path):
        sys.exit(f"{path} is there already. To bring it up to date: python translate.py update \"{path}\"")
    out, _, _, _ = build(en, None, code, name, en.prefix + under, en.folder + "_" + under)
    os.makedirs(os.path.dirname(path), exist_ok=True)
    with open(path, "w", encoding="utf-8", newline="\n") as f:
        f.write("\n".join(out) + "\n")
    print(f"Wrote {path}: {len(en.keys)} lines to translate.")
    print(f"Copy the {folder} folder into the game's r6/scripts folder to try it, with the game set to {code}.")


def cmd_update(en, args):
    if not args:
        sys.exit("Which file? For example: python translate.py update Cyberbane_de_de/German.reds")
    path = args[0]
    tr = Translation(path)
    if not tr.cls or not tr.cls.startswith(en.prefix):
        sys.exit(f"{path}: its class should be named {en.prefix}<language>, for example {en.prefix}de_de "
                 f"(it is {tr.cls}). Is this a translation of {en.mod}?")
    under = tr.cls[len(en.prefix):]
    code = under.replace("_", "-")
    name = LANGUAGES.get(code, under)
    out, new, changed, dropped = build(en, tr, code, name, tr.cls, tr.module or (en.folder + "_" + under))
    backup = path + ".bak"
    with open(backup, "w", encoding="utf-8", newline="\n") as f:
        f.write("\n".join(tr.lines) + "\n")
    with open(path, "w", encoding="utf-8", newline="\n") as f:
        f.write("\n".join(out) + "\n")
    print(f"Updated {path} (your old file is {backup}).")
    print(f"  {new} new lines, marked // NEW")
    print(f"  {changed} lines whose English changed, marked // CHANGED")
    if not tr.en:
        print("  (your file had no // EN: notes yet, so changed English could not be spotted this time; it has them now)")
    print(f"  {dropped} lines the mod no longer has, set aside at the bottom")
    report(en, Translation(path))


def report(en, tr):
    translated = [k for k in en.keys if k in tr.texts]
    wordless = [k for k in en.keys if not re.search(r'[A-Za-z]{2}', en.texts[k][0])]
    same = [k for k in translated if k not in wordless and tr.texts[k][0] == en.texts[k][0]]
    done = len(translated) - len(same) - len([k for k in wordless if k in tr.texts])
    marked = sum(1 for line in tr.lines if line.strip().startswith(MARKS))
    print(f"{done} of {len(en.keys) - len(wordless)} lines translated; {len(same)} still read as the English; "
          f"{len(en.keys) - len(translated)} missing (they show in English); {len(wordless)} have no words to translate.")
    if marked:
        print(f"{marked} NEW or CHANGED marks still in the file.")
    bad = 0
    for k in translated:
        for t in tr.texts[k]:
            notes = problems(en.texts[k][0], t)
            if notes:
                bad += 1
                print(f"  {k}: " + "; ".join(notes))
                break
    extra = [k for k in tr.texts if k not in en.texts]
    for k in extra:
        print(f"  {k}: {en.mod} has no such key (misspelt, or a line it dropped)")
    if not bad and not extra:
        print("No problems found.")
    return bad + len(extra)


def cmd_check(en, args):
    if not args:
        sys.exit("Which file? For example: python translate.py check Cyberbane_de_de/German.reds")
    tr = Translation(args[0])
    if not tr.cls or not tr.cls.startswith(en.prefix):
        print(f"Its class should be named {en.prefix}<language>, for example {en.prefix}de_de (it is {tr.cls}): "
              f"{en.mod} finds a translation by that name.")
    sys.exit(1 if report(en, tr) else 0)


def main():
    args = sys.argv[1:]
    english = None
    if "--english" in args:
        i = args.index("--english")
        if i + 1 >= len(args):
            sys.exit("--english needs the path to English.reds")
        english = args[i + 1]
        del args[i:i + 2]
    if not args or args[0] not in ("new", "update", "check"):
        print(__doc__)
        sys.exit(0 if not args else 2)
    want_class = want_prefix = None
    if args[0] == "new" and len(args) > 2:
        want_class = MOD_WORDS.get(args[2].lower())
        if not want_class:
            sys.exit(f"Which mod is {args[2]}? One of: cyberbane, madmax, corpo.")
    if args[0] in ("update", "check") and len(args) > 1 and os.path.isfile(args[1]):
        cls = Translation(args[1]).cls or ""
        want_prefix = next((m[1] for m in MODS.values() if cls.startswith(m[1])), None)
    en = English(find_english(english, want_class, want_prefix))
    {"new": cmd_new, "update": cmd_update, "check": cmd_check}[args[0]](en, args[1:2])


if __name__ == "__main__":
    main()
