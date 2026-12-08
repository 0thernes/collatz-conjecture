# SPDX-License-Identifier: MIT
"""Ported from 0thernes/unsolved-mathematics tests (2026-12-08 Collatz move).

- Hypothesis property test of the exact affine identity 2^d T^d(x) = 3^k x + c(w)
  (Python mirror of thm_collatz_exact_intercept_law; Python, not a Lean check).
- C1-BUG-01 regression: ruff B023 closure check on the experiment scripts.
"""

from __future__ import annotations

import shutil
import subprocess
from pathlib import Path

import pytest

ROOT = Path(__file__).resolve().parent.parent
EXP = ROOT / "dossier" / "experiments"


def _T(x: int) -> int:
    return x // 2 if x % 2 == 0 else (3 * x + 1) // 2


def _word_intercept(w: list[bool]) -> int:
    if not w:
        return 0
    b, *ws = w
    if not b:
        return 2 * _word_intercept(ws)
    return (3 ** sum(ws)) + 2 * _word_intercept(ws)


hypothesis = pytest.importorskip("hypothesis")
from hypothesis import given, settings  # noqa: E402
from hypothesis import strategies as st  # noqa: E402


@given(
    x=st.integers(min_value=-10_000, max_value=100_000),
    d=st.integers(min_value=0, max_value=14),
)
@settings(max_examples=150, deadline=None)
def test_property_collatz_exact_affine_identity(x: int, d: int):
    """Exact integer affine identity 2^d * T^d(x) = 3^k * x + c(w) holds for ALL integers x."""
    cur = x
    w: list[bool] = []
    for _ in range(d):
        w.append((cur % 2) != 0)
        cur = _T(cur)
    k = sum(w)
    assert (2**d) * cur == (3**k) * x + _word_intercept(w)


def test_regression_v070_collatz_b023_closure_fix():
    """Guard against C1-BUG-01 (B023 closure bug) in the experiment scripts."""
    ruff_bin = shutil.which("ruff")
    if not ruff_bin:
        pytest.skip("ruff not installed")
    proc = subprocess.run(
        [ruff_bin, "check", "--select", "E9,F63,F7,F82,B023", str(EXP)],
        cwd=ROOT,
        capture_output=True,
        text=True,
    )
    assert proc.returncode == 0, f"ruff E9/F82/B023 failed:\n{proc.stdout}\n{proc.stderr}"
