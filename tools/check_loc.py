"""Cyberbane localization check (2.7.1). Run by build.ps1 and validate.ps1; exits 1 on any fault.

  python -I tools/check_loc.py                      check
  python -I tools/check_loc.py --changed-since REF  also list keys added or changed since a git ref (for translators)

Checks, over src/r6/scripts/Cyberbane:
  - every key the code asks for (CBT(n"..."), CBTf(n"...", ...), Mod Settings names, descriptions, categories and dropdown
    values) is defined in Localization/en-us/English.reds;
  - no key is defined twice;
  - every CBTf call passes as many slot values as its English uses ({0} {1} ...), and a CBT call's English uses none;
  - every Define method of the English class is called from DefineTexts, and every call has a method;
  - every name in the Rival name pools (Data/Names.reds, the compound handles made from them, and the fallback handles in
    Rivals/RivalSystem.reds) has its Cyberbane-Name- key, with the name itself as its English (CBNameText);
  - every kind of entry filed in the History (CBFileLog) has its words there. One without showed its own internal name.
  - every page of the Hub's guide fits its place in English with room to spare for longer languages: twenty lines of
    seventy letters with all its parts, put together the way the guide does (UI/Guide.reds, CBGuideText) and counted the
    way the Hub counts them (UI/Hud.reds, CBHudWrapCount); and every part belongs to a page.

  python -I tools/check_loc.py --name-lines         print a this.Text line for every pool name, for DefineNames
"""
import os, re, subprocess, sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.join(os.path.dirname(HERE), 'src', 'r6', 'scripts', 'Cyberbane')
ENG = os.path.join(ROOT, 'Localization', 'en-us', 'English.reds')
NAMES = os.path.join(ROOT, 'Data', 'Names.reds')
RIVALS = os.path.join(ROOT, 'Rivals', 'RivalSystem.reds')

TEXT_RE = re.compile(r'this\.Text\("([^"]+)",\s*"((?:\\.|[^"\\])*)"(?:\s*,\s*"((?:\\.|[^"\\])*)")?\)')


def strip_comments(src):
    out, i, n = [], 0, len(src)
    while i < n:
        c = src[i]
        if c == '"':
            j = i + 1
            while j < n and src[j] != '"':
                j += 2 if src[j] == '\\' else 1
            out.append(src[i:j + 1])
            i = j + 1
            continue
        if src.startswith('//', i):
            j = src.find('\n', i)
            i = n if j < 0 else j
            continue
        if src.startswith('/*', i):
            j = src.find('*/', i + 2)
            i = n if j < 0 else j + 2
            continue
        out.append(c)
        i += 1
    return ''.join(out)


def english(path):
    src = strip_comments(open(path, encoding='utf-8').read())
    defs, dups = {}, []
    for m in TEXT_RE.finditer(src):
        k = m.group(1)
        if k in defs:
            dups.append(k)
        defs[k] = m.group(2) + ('\x00' + m.group(3) if m.group(3) is not None else '')
    methods = set(re.findall(r'protected func (Define[A-Za-z0-9_]*)\(\)', src))
    body = re.search(r'protected func DefineTexts\(\) -> Void \{(.*?)\n  \}', src, re.S)
    called = set(re.findall(r'this\.(Define[A-Za-z0-9_]*)\(\);', body.group(1))) if body else set()
    return defs, dups, methods, called


def name_slug(name):
    # CBEpithetSlug: only the ASCII letters and digits.
    return ''.join(c for c in name if c.isascii() and c.isalnum())


def strings_in(text):
    return re.findall(r'(?<![A-Za-z0-9_])"((?:\\.|[^"\\])*)"', text)


def pool_names():
    """Every name a Rival pool can hand out, in the order CBSeedNames builds them."""
    src = strip_comments(open(NAMES, encoding='utf-8').read())
    start = src.index('func CBSeedNames')
    end = src.index('new CBEpithets()', start)
    seed = src[start:end]
    names = []
    pos = 0
    for m in re.finditer(r'CBAddCompoundHandles\(c,\s*n"[^"]+",\s*\[(.*?)\],\s*\[(.*?)\]\);', seed, re.S):
        names += strings_in(seed[pos:m.start()])
        names += [h + t for h in strings_in(m.group(1)) for t in strings_in(m.group(2))]
        pos = m.end()
    names += strings_in(seed[pos:])
    rivals = strip_comments(open(RIVALS, encoding='utf-8').read())
    fb = re.search(r'func CBFallbackHandle\(.*?\n\}', rivals, re.S)
    if fb:
        names += strings_in(fb.group(0))
    out, seen = [], set()
    for n in names:
        if n and n not in seen:
            seen.add(n)
            out.append(n)
    return out


def slots_in(text):
    found = set(int(x) for x in re.findall(r'\{(\d+)\}', text))
    return (max(found) + 1) if found else 0


def call_args(src, start):
    """src[start] is '(' of CBTf; returns the number of items in its second argument's array literal, or -1."""
    depth, i, n = 0, start, len(src)
    arr_depth, items, in_arr, seen_item = None, 0, False, False
    while i < n:
        c = src[i]
        if c == '"':
            j = i + 1
            while j < n and src[j] != '"':
                if src[j] == '\\' and j + 1 < n and src[j + 1] == '(':
                    # interpolation: skip to its close
                    d, j = 1, j + 2
                    while j < n and d > 0:
                        if src[j] == '(':
                            d += 1
                        elif src[j] == ')':
                            d -= 1
                        elif src[j] == '"':
                            j += 1
                            while j < n and src[j] != '"':
                                j += 2 if src[j] == '\\' else 1
                        j += 1
                    continue
                j += 2 if src[j] == '\\' else 1
            if in_arr and depth == arr_depth:
                seen_item = True
            i = j + 1
            continue
        if c in '([':
            if c == '[' and not in_arr and depth == 1:
                in_arr, arr_depth = True, depth + 1
            elif in_arr and depth == arr_depth:
                seen_item = True   # an item that starts with a bracket: (a ? b : c), [..]
            depth += 1
        elif c in ')]':
            depth -= 1
            if in_arr and c == ']' and depth == arr_depth - 1:
                return items + (1 if seen_item else 0)
            if depth == 0:
                return -1
        elif c == ',' and in_arr and depth == arr_depth:
            items += 1
            seen_item = False
        elif not c.isspace() and in_arr and depth == arr_depth:
            seen_item = True
        i += 1
    return -1


# The functions that word a History entry (UI/Hud.reds, CBHudLogLine, and what it asks).
WORDED_IN = ('CBHudLogLine', 'CBHudTalkLogLine', 'CBHubWarLogLine', 'CBCrewHistoryLine', 'CBPactLogLine')


def filed_kinds(srcs):
    """Every kind CBFileLog is called with by name, and every kind the History has words for."""
    filed, worded = {}, set()
    for rel, src in srcs.items():
        for m in re.finditer(r'\bCBFileLog\(', src):
            depth, i, args = 1, m.end(), ['']
            while i < len(src) and depth > 0:
                c = src[i]
                depth += (c in '([') - (c in ')]')
                if c == ',' and depth == 1:
                    args.append('')
                elif depth > 0:
                    args[-1] += c
                i += 1
            kind = re.sub(r'\bEquals\([^()]*\)', '', args[1] if len(args) > 1 else '')   # what picks between two kinds
            for k in re.findall(r'n"(\w+)"', kind):
                filed.setdefault(k, rel)
        for f in WORDED_IN:
            m = re.search(r'func %s\(.*?\n\}' % f, src, re.S)
            if m:
                worded |= set(re.findall(r'n"(\w+)"', m.group(0)))
    return filed, worded


GUIDE_LINES, GUIDE_WIDTH = 20, 70
GUIDE_PARTS = ('How', 'Do', 'Tips', 'Settings')


def guide_page(defs, base):
    """A guide page's whole text as the Hub draws it (UI/Guide.reds, CBGuideText): its opening text, then each part it
    has under its heading, a point to a line."""
    text = defs[base + '-Text'].split('\x00')[0]
    for part in GUIDE_PARTS:
        body = defs.get(base + '-' + part, '').split('\x00')[0]
        if body:
            text += '\\n\\n' + defs.get('Cyberbane-Guide-Head-' + part, part).split('\x00')[0]
            text += ''.join('\\n- ' + point for point in body.split('\\n') if point)
    return text


def guide_lines(text):
    """How many lines a guide page takes on the Hub, wrapped at words."""
    lines = 0
    for para in text.replace('\\n', '\n').replace('\\"', '"').split('\n'):
        lines += 1
        run = 0
        for word in para.split(' '):
            need = len(word) if run == 0 else run + 1 + len(word)
            if need > GUIDE_WIDTH:
                lines += 1
                need = len(word)
            run = need
    return lines


def main():
    if '--name-lines' in sys.argv:
        for n in pool_names():
            print('    this.Text("Cyberbane-Name-%s", "%s");' % (name_slug(n), n))
        return
    faults = []
    defs, dups, methods, called = english(ENG)
    for k in dups:
        faults.append('defined twice: %s' % k)
    for m in sorted(methods - called - {'DefineTexts'}):
        faults.append('English method never called from DefineTexts: %s' % m)
    for m in sorted(called - methods):
        faults.append('DefineTexts calls a method that does not exist: %s' % m)
    for k in defs:
        if k.startswith('Cyberbane-Guide-') and k.endswith('-Text'):
            n = guide_lines(guide_page(defs, k[:-5]))
            if n > GUIDE_LINES:
                faults.append('%s takes %d lines on the Hub with its parts, over %d: shorten it' % (k[:-5], n, GUIDE_LINES))
        part = re.match(r'(Cyberbane-Guide-.+)-(?:How|Do|Tips|Settings)$', k)
        if part and not k.startswith('Cyberbane-Guide-Head-') and part.group(1) + '-Text' not in defs:
            faults.append('%s belongs to no page: %s-Text is not defined' % (k, part.group(1)))
    used = 0
    srcs = {}
    for d, _, fs in os.walk(ROOT):
        for f in fs:
            if not f.endswith('.reds'):
                continue
            path = os.path.join(d, f)
            rel = os.path.relpath(path, ROOT)
            src = strip_comments(open(path, encoding='utf-8').read())
            srcs[rel] = src
            for m in re.finditer(r'\bCBT\(n"([^"]+)"\)', src):
                used += 1
                k = m.group(1)
                if k not in defs:
                    faults.append('%s: CBT key not defined: %s' % (rel, k))
                elif slots_in(defs[k]) > 0:
                    faults.append('%s: CBT used for a line with slots (use CBTf): %s' % (rel, k))
            for m in re.finditer(r'\bCBTf\(n"([^"]+)",', src):
                used += 1
                k = m.group(1)
                if k not in defs:
                    faults.append('%s: CBTf key not defined: %s' % (rel, k))
                    continue
                n = call_args(src, m.start() + 4)
                want = slots_in(defs[k])
                if n != want:
                    faults.append('%s: CBTf %s passes %d slot(s), its English uses %d' % (rel, k, n, want))
            for m in re.finditer(r'@runtimeProperty\("ModSettings\.(?:displayName|description|category|displayValues\.[A-Za-z0-9_]+)",\s*"([^"]+)"\)', src):
                k = m.group(1)
                used += 1
                if k.startswith('Cyberbane-') and k not in defs:
                    faults.append('%s: Mod Settings key not defined: %s' % (rel, k))
    filed, worded = filed_kinds(srcs)
    for k in sorted(set(filed) - worded):
        faults.append('%s: files "%s" in the History, which has no words for it (UI/Hud.reds, CBHudLogLine)' % (filed[k], k))
    by_slug = {}
    for n in pool_names():
        s = name_slug(n)
        if s in by_slug and by_slug[s] != n:
            faults.append('two pool names share the key Cyberbane-Name-%s: "%s" and "%s"' % (s, by_slug[s], n))
            continue
        by_slug[s] = n
        k = 'Cyberbane-Name-' + s
        if k not in defs:
            faults.append('pool name without its key, add to DefineNames: this.Text("%s", "%s");' % (k, n))
        elif defs[k].split('\x00')[0] != n:
            faults.append('%s should read "%s"' % (k, n))
    print('Localization: %d keys defined, %d uses checked, %d pool names.' % (len(defs), used, len(by_slug)))
    if '--changed-since' in sys.argv:
        ref = sys.argv[sys.argv.index('--changed-since') + 1]
        try:
            old = subprocess.run(['git', 'show', '%s:src/r6/scripts/Cyberbane/Localization/en-us/English.reds' % ref],
                                 cwd=os.path.dirname(HERE), capture_output=True, text=True, encoding='utf-8').stdout
            olddefs = {m.group(1): m.group(2) for m in TEXT_RE.finditer(strip_comments(old))}
        except Exception:
            olddefs = {}
        for k in defs:
            if k not in olddefs:
                print('  new      %s' % k)
            elif olddefs[k] != defs[k].split('\x00')[0]:
                print('  changed  %s' % k)
    if faults:
        for f in faults:
            print('FAULT ' + f)
        print('%d localization fault(s).' % len(faults))
        sys.exit(1)
    print('OK: localization keys and slots line up.')


main()
