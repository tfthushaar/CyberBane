"""No Codeware reflection value is asked a question every object can answer.

Run from anywhere:  python -I tools/check_reflection.py [scripts folder]   (check_reflection.ps1 runs it for build and validate)
Exits 1 on any break.

Codeware 1.23.0 renamed ReflectionClass.IsA to IsSame. Cyberbane's translation loader still asked `cls.IsA(...)`, and
the old name went on compiling: it now meant the IsA every object has, asked of the reflection object itself, which is
never a translation package. Every translation stopped loading and nothing said why. A value that came from
`Reflection.` (a class, a type, a function, or one taken out of a list of them) is therefore never asked IsA,
IsExactlyA, GetClassName or Clone: if Codeware drops its own method of that name, ours quietly becomes another one.
"""
import pathlib
import re
import sys

sys.dont_write_bytecode = True   # no __pycache__ left in tools/ by the import below
sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
from check_pins import code_of, functions  # noqa: E402  (the same comment blanking and function splitting)

SRC = pathlib.Path(sys.argv[1]) if len(sys.argv) > 1 else \
      pathlib.Path(__file__).resolve().parent.parent / "src" / "r6" / "scripts" / "Cyberbane"
SHARED = r"(IsA|IsExactlyA|GetClassName|Clone)"


def reflection_names(params: str, body: str) -> set:
    """Every name in this function that holds something reflection handed back."""
    names = set(re.findall(r"(\w+)\s*:\s*(?:w?ref<)?Reflection\w+", params + body))
    names |= set(re.findall(r"\blet\s+(\w+)(?:\s*:[^=;]+)?=\s*Reflection\.", body))
    names |= set(re.findall(r"\b(\w+)\s*=\s*Reflection\.", body))
    grew = True
    while grew:
        grew = False
        for new, old in re.findall(r"\bfor\s+(\w+)\s+in\s+(\w+)", body) + \
                        re.findall(r"\blet\s+(\w+)(?:\s*:[^=;]+)?=\s*(\w+)\.Get\w*\(", body):
            if old in names and new not in names:
                names.add(new)
                grew = True
    return names


def main() -> int:
    breaks = []
    for path in sorted(SRC.rglob("*.reds")):
        code = code_of(path.read_text(encoding="utf-8"))
        rel = path.relative_to(SRC)
        for _cls, name, params, body in functions(code):
            for var in sorted(reflection_names(params, body)):
                for m in re.finditer(rf"\b{re.escape(var)}\.{SHARED}\(", body):
                    breaks.append(f"{rel}: {name} asks the reflection value '{var}' {m.group(1)}()")
            for m in re.finditer(rf"Reflection\.\w+\([^;]*?\)\.{SHARED}\(", body):
                breaks.append(f"{rel}: {name} asks a reflection value {m.group(1)}() straight off Reflection")
    for b in breaks:
        print("BREAK " + b)
    print(f"Reflection: {len(breaks)} question(s) asked of a reflection value that every object can answer.")
    return 1 if breaks else 0


if __name__ == "__main__":
    sys.exit(main())
