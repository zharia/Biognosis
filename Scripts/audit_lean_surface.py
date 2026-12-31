#!/usr/bin/env python3
"""Static assurance gate for the production Lean surface.

This is deliberately a conservative source audit, not a substitute for Lean's
kernel or theorem-level axiom inspection. It rejects proof holes and explicit
axiom/unsafe declarations in production BioLib modules.
"""
from pathlib import Path
import re
import sys

ROOT = Path(__file__).resolve().parents[1]
SOURCE = ROOT / "BioLib"
FILES = sorted(SOURCE.rglob("*.lean"))
if not FILES:
    print("No production Lean files found", file=sys.stderr)
    raise SystemExit(1)

def strip_comments(text: str) -> str:
    out = []
    i = 0
    depth = 0
    while i < len(text):
        if depth == 0 and text.startswith("/-", i):
            depth = 1
            i += 2
        elif depth and text.startswith("/-", i):
            depth += 1
            i += 2
        elif depth and text.startswith("-/", i):
            depth -= 1
            i += 2
        elif depth == 0 and text.startswith("--", i):
            end = text.find("\n", i)
            if end < 0:
                break
            out.append("\n")
            i = end + 1
        elif depth == 0:
            out.append(text[i])
            i += 1
        else:
            i += 1
    return "".join(out)

violations = []
for path in FILES:
    source = strip_comments(path.read_text(encoding="utf-8"))
    for pattern, label in [
        (r"\b(?:sorry|admit)\b", "proof hole"),
        (r"(?m)^\s*axiom\s+", "axiom declaration"),
        (r"(?m)^\s*unsafe\s+(?:def|theorem|opaque|instance)", "unsafe declaration"),
    ]:
        for match in re.finditer(pattern, source):
            line = source.count("\n", 0, match.start()) + 1
            violations.append(f"{path.relative_to(ROOT)}:{line}: {label}")

if violations:
    print("Lean source assurance audit failed:")
    print("\n".join(violations))
    raise SystemExit(1)

print(f"Lean source assurance audit passed: {len(FILES)} production modules; no proof holes, explicit axioms, or unsafe declarations.")
