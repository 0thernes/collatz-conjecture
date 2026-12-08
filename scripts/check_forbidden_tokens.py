#!/usr/bin/env python3
# SPDX-License-Identifier: Apache-2.0
"""Fail if a proof module in lean/ uses sorry, admit, native_decide or declares an axiom.

Comments and strings are stripped first. lean/Challenge.lean is exempt: it holds the
statement-only `:= sorry` stubs for `lake comparator` by design.
"""
import pathlib
import re
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent / "lean"
FILES = sorted((ROOT / "CollatzLean").glob("*.lean")) + [ROOT / n for n in ("Solution.lean", "NonVacuity.lean", "Adversarial.lean", "CollatzLean.lean")]
TOK = re.compile(r"\b(sorry|admit|native_decide|sorryAx|ofReduceBool)\b|^\s*axiom\s", re.M)


def strip(src: str) -> str:
    out, i, depth, n = [], 0, 0, len(src)
    while i < n:
        if src.startswith("/-", i):
            depth += 1; i += 2; continue
        if depth and src.startswith("-/", i):
            depth -= 1; i += 2; continue
        if depth:
            out.append("\n" if src[i] == "\n" else " "); i += 1; continue
        if src.startswith("--", i):
            j = src.find("\n", i); i = n if j < 0 else j; continue
        if src[i] == '"':
            j = i + 1
            while j < n and src[j] != '"':
                j += 2 if src[j] == "\\" else 1
            out.append('""'); i = j + 1; continue
        out.append(src[i]); i += 1
    return "".join(out)


bad = []
for f in FILES:
    for m in TOK.finditer(strip(f.read_text(encoding="utf-8"))):
        bad.append(f"{f.relative_to(ROOT.parent)}: {m.group(0).strip()}")
if bad:
    print("FORBIDDEN TOKENS:\n" + "\n".join(bad)); sys.exit(1)
print(f"OK: {len(FILES)} proof modules free of sorry/admit/native_decide/axiom.")
