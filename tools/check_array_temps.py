# Fails when an array search or size intrinsic is handed an array straight from a function call.
#
# ArrayContains(CBGangRivalsOf(c, a), b) made the game read the searched-for name as an address and crash (the Gangs page,
# 2.5.0), and ArraySize(CBCrewReadyOrder(...)) read the high half of an address ("Your crew: 32758 of 2 ready", 2.6.7). The
# array has to be in a named local first. Run by tools/check_array_temps.ps1 (build.ps1, validate.ps1).
import os
import re
import sys

ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'src', 'r6', 'scripts', 'Cyberbane')
INTRINSICS = ('ArraySize', 'ArrayContains', 'ArrayFindFirst', 'ArrayFindLast', 'ArrayLast', 'ArrayCount')
CALL = re.compile(r'[A-Za-z_][A-Za-z0-9_.]*\s*\(')


def code_part(line):
    i = line.find('//')
    while i >= 0:
        if line[:i].count('"') % 2 == 0:
            return line[:i]
        i = line.find('//', i + 2)
    return line


def first_arg(text, start):
    depth = 0
    for i in range(start, len(text)):
        c = text[i]
        if c == '(':
            depth += 1
        elif c == ')':
            if depth == 0:
                return text[start:i]
            depth -= 1
        elif c == ',' and depth == 0:
            return text[start:i]
    return text[start:]


faults = 0
checked = 0
for dirpath, _, files in os.walk(ROOT):
    for name in files:
        if not name.endswith('.reds'):
            continue
        checked += 1
        path = os.path.join(dirpath, name)
        with open(path, encoding='utf-8', errors='replace') as f:
            for n, raw in enumerate(f, 1):
                line = code_part(raw.rstrip('\n'))
                for fn in INTRINSICS:
                    for m in re.finditer(r'\b' + fn + r'\(', line):
                        if CALL.search(first_arg(line, m.end())):
                            faults += 1
                            rel = os.path.relpath(path, ROOT)
                            print(f'{rel}:{n}: {fn} on an array straight from a call; put it in a named local first.')
if faults:
    print(f'{faults} array temporar{"y" if faults == 1 else "ies"} in {checked} scripts.')
    sys.exit(1)
print(f'Array searches: {checked} scripts, every array a named local.')
