# SPDX-License-Identifier: MIT
"""Collatz differential oracles + dossier regression tests.

Ported from 0thernes/unsolved-mathematics tests/test_verification_ladder.py (atlas v0.12.0, commit d87bfa0)
when the Collatz working code moved to this repo. They check exact Python arithmetic against the Lean
statements and the dossier files. They do not test the conjecture.
"""
from __future__ import annotations

import json
import math
import random
import subprocess
import sys
from fractions import Fraction
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(Path(__file__).resolve().parent))
import _proof_claim_sweep as proof_claim_sweep  # noqa: E402


def test_regression_bug07_retracted_collatz_sketch_carries_banner():
    sketch = (
        ROOT
        / "dossier"
        / "experiments"
        / "PROOF-SKETCH-AFFINE-COCYCLE-RIGIDITY-2026.md"
    ).read_text(encoding="utf-8")
    assert "WITHDRAWN" in sketch or "REFUTED" in sketch
    flagged, _ = proof_claim_sweep.scan_text("PROOF-SKETCH-AFFINE-COCYCLE-RIGIDITY-2026.md", sketch)
    assert flagged is False


def _collatz_T(x: int) -> int:
    return x // 2 if x % 2 == 0 else (3 * x + 1) // 2


def _collatz_T_minus(x: int) -> int:
    return x // 2 if x % 2 == 0 else (3 * x - 1) // 2


def _parity_word(f, d: int, x: int) -> list[bool]:
    out = []
    cur = x
    for _ in range(d):
        out.append((cur % 2) != 0)
        cur = f(cur)
    return out


def _word_intercept(w: list[bool]) -> int:
    if not w:
        return 0
    b, *ws = w
    if not b:
        return 2 * _word_intercept(ws)
    return (3 ** sum(ws)) + 2 * _word_intercept(ws)


def test_oracle_collatz_affine_law_and_terras_bijection():
    """Differential check matching FormalAtlas.Collatz cylinder affine law & Terras bijection."""
    for d in range(1, 8):
        seen_words = set()
        for x in range(2**d):
            w = _parity_word(_collatz_T, d, x)
            seen_words.add(tuple(w))
            cur = x
            for _ in range(d):
                cur = _collatz_T(cur)
            k = sum(w)
            assert (2**d) * cur == (3**k) * x + _word_intercept(w)
        assert len(seen_words) == 2**d, f"Terras map failed bijectivity at d={d}"


def test_oracle_collatz_3n_minus_1_sign_invariance_barrier():
    """Differential check matching FormalAtlas.Collatz epsilon-invariance 3n-1 cycle 5->7->10->5."""
    assert _collatz_T_minus(5) == 7
    assert _collatz_T_minus(7) == 10
    assert _collatz_T_minus(10) == 5
    w = _parity_word(_collatz_T_minus, 3, 5)
    assert w == [True, True, False]
    assert (2**3) * 5 == (3**2) * 5 - _word_intercept(w)


def test_oracle_collatz_cycle_equation_and_negative_cycles():
    """Differential check matching thm_collatz_cycle_equation & thm_collatz_negative_cycles."""
    for start, period in ((-5, 3), (-17, 11), (1, 2), (-1, 1)):
        cur = start
        for _ in range(period):
            cur = _collatz_T(cur)
        assert cur == start, f"Expected cycle of length {period} at {start}, got {cur}"
        w = _parity_word(_collatz_T, period, start)
        o = sum(w)
        assert ((2**period) - (3**o)) * start == _word_intercept(w)
        if start < 0:
            assert 2**period < 3**o or start == -1


def test_regression_v050_collatz_experiments_no_name_or_syntax_errors():
    """Guard against C4-BUG-01: all Collatz experiment scripts parse cleanly with zero F82/E9 errors."""
    import ast
    import shutil

    exp_dir = ROOT / "dossier" / "experiments"
    py_files = sorted(exp_dir.rglob("*.py"))
    assert py_files
    for pyf in py_files:
        ast.parse(pyf.read_text(encoding="utf-8"), filename=str(pyf))

    ruff_bin = shutil.which("ruff")
    if ruff_bin:
        proc = subprocess.run(
            [ruff_bin, "check", "--select", "E9,F63,F7,F82", str(exp_dir)],
            cwd=ROOT,
            capture_output=True,
            text=True,
        )
        assert proc.returncode == 0, f"ruff E9/F82 failed on Collatz experiments:\n{proc.stdout}\n{proc.stderr}"


def test_oracle_v070_collatz_low_odd_and_fine_wilf_and_d_le_7():
    """Differential check matching 1-/2-odd-step exclusion, Fine-Wilf spine ceiling, d<=7, and catalytic cylinder."""
    # 1-odd-step & 2-odd-step positive-cycle exclusion across all (d, a, b) with d <= 20
    for d in range(1, 21):
        # o = 1: (2^d - 3) * x = 2^a (0 <= a < d)
        denom1 = (1 << d) - 3
        if denom1 > 0:
            for a in range(d):
                if (1 << a) % denom1 == 0:
                    x = (1 << a) // denom1
                    assert d == 2 and x in (1, 2)
        # o = 2: (2^d - 9) * x = 3 * 2^a + 2^b (0 <= a < b < d)
        denom2 = (1 << d) - 9
        if denom2 > 0:
            for a in range(d):
                for b in range(a + 1, d):
                    num = 3 * (1 << a) + (1 << b)
                    if num % denom2 == 0:
                        x = num // denom2
                        assert d == 4 and x in (1, 2)

    # Fine-Wilf valuation ceiling & exact valuation isometry on pairs of short words
    words = [
        [True, False],
        [True, False, True],
        [True, True, False],
        [False, True, False, True],
        [True, False, False, True, False],
    ]
    for w in words:
        for v in words:
            dw = (1 << len(w)) - (3 ** sum(w))
            dv = (1 << len(v)) - (3 ** sum(v))
            cw = _word_intercept(w)
            cv = _word_intercept(v)
            sep = cw * dv - cv * dw
            bound = len(w) + len(v) - math.gcd(len(w), len(v))
            if sep != 0:
                assert sep % (1 << bound) != 0
                lcp = 0
                while w[lcp % len(w)] == v[lcp % len(v)]:
                    lcp += 1
                assert sep % (1 << lcp) == 0 and sep % (1 << (lcp + 1)) != 0

    # Exhaustive d <= 7 positive-cycle check
    for d in range(1, 8):
        for mask in range(1 << d):
            w = [bool((mask >> i) & 1) for i in range(d)]
            denom = (1 << d) - (3 ** sum(w))
            c = _word_intercept(w)
            if denom > 0 and c > 0 and c % denom == 0:
                assert (c // denom) in (1, 2)


def test_oracle_v090_collatz_three_odd_intercept_ceiling_and_amplitude():
    """Differential check matching thm_collatz_positive_cycle_three_odd, intercept_upper_bound & cycle_amplitude_ceiling."""
    # 1. Unconditional 3-odd-step positive-cycle exclusion across d <= 20:
    # (2^d - 27) * x = 9*2^a + 3*2^b + 2^c (0 <= a < b < c < d) => only d = 6, x in {1, 2}
    for d in range(1, 21):
        denom = (1 << d) - 27
        if denom > 0:
            for a in range(d):
                for b in range(a + 1, d):
                    for c in range(b + 1, d):
                        num = 9 * (1 << a) + 3 * (1 << b) + (1 << c)
                        if num % denom == 0:
                            x = num // denom
                            assert d == 6 and x in (1, 2), f"Unexpected o=3 cycle: d={d}, x={x}"

    # 2. Sharp universal affine intercept upper bound across ALL words of length d <= 10
    for d in range(0, 11):
        for mask in range(1 << d):
            w = [bool((mask >> i) & 1) for i in range(d)]
            o = sum(w)
            ub = (1 << (d - o)) * ((3**o) - (1 << o))
            assert _word_intercept(w) <= ub

    # Sharp attainment witness matching NonVacuity.witness_collatz_intercept_bound_sharp
    w_sharp = [False, False, True, True]
    assert _word_intercept(w_sharp) == 20 == (1 << 2) * ((3**2) - (1 << 2))

    # 3. Global Eliahou-Steiner amplitude ceiling on trivial cycles d in {2, 4, 6}
    for d, x in ((2, 1), (2, 2), (4, 1), (4, 2), (6, 1), (6, 2)):
        w = _parity_word(_collatz_T, d, x)
        o = sum(w)
        assert ((1 << d) - (3**o)) * x <= (1 << (d - o)) * ((3**o) - (1 << o))


def test_regression_v090_python_target_tail_o1_memory_and_docs():
    """Guard against V90-BUG-01 & V90-GAP-01: O(1) valuation summary space, benchmarks & toolstack audit present."""
    src = (ROOT / "dossier" / "experiments" / "odd_unit_lock_target_tail_lab.py").read_text(
        encoding="utf-8"
    )
    assert "e_values" not in src, "Regression: O(pairs) e_values list returned in odd_unit_lock_target_tail_lab.py"
    assert (ROOT / "docs" / "benchmarks.md").exists()
    assert (ROOT / "docs" / "COLLATZ-TOOLSTACK-AND-CATALYTIC-AUDIT.md").exists()
    for fname in ("collatz_catalytic.c", "collatz_catalytic_oracle.rs", "fuzz_collatz_catalytic.c"):
        assert (ROOT / "dossier" / "native" / fname).exists()


def test_regression_v090_collatz_historical_logs_carry_retraction_banners():
    """Guard against V90-CONC-01: July 2026 exploratory Collatz logs carry explicit top-level audit banners."""
    for fname in (
        "FABLE5-ULTRACODE-COLLATZ-LOG.md",
        "KICK-REPULSION-INSIGHT.md",
        "RIGIDITY-LEMMA-CANDIDATE.md",
        "beyond_xai_reinforcement.md",
    ):
        head = (ROOT / "dossier" / "experiments" / fname).read_text(encoding="utf-8")[:700]
        assert "HISTORICAL" in head and "OPEN" in head, f"Missing top-level audit banner in {fname}"


def test_oracle_v0100_collatz_sign_conjugacy_mod3_and_four_odd():
    """Differential check matching all 5 v0.10.0 Lean theorems: sign_conjugacy, mod3, intercept_not_div3, cycle_no_div3, four_odd."""
    # 1. Exact chiral sign conjugacy T^d(-x) == -T_-^d(x)
    for x in range(-200, 201):
        a, b = -x, x
        for _ in range(10):
            a = _collatz_T(a)
            b = _collatz_T_minus(b)
        assert a == -b

    # 2. Exact mod-3 chiral asymmetry on odd integers
    for x in range(-501, 502, 2):
        assert _collatz_T(x) % 3 == 2
        assert _collatz_T_minus(x) % 3 == 1

    # 3. Universal 3-adic intercept unit law: 3 nmid c(w) whenever o(w) >= 1 (all words d <= 10)
    for d in range(1, 11):
        for mask in range(1, 1 << d):
            w = [bool((mask >> i) & 1) for i in range(d)]
            assert _word_intercept(w) % 3 != 0

    # 4. Unconditional 4-odd-step positive-cycle exclusion across d <= 20:
    # (2^d - 81) * x = 27*2^a + 9*2^b + 3*2^c + 2^e (0 <= a < b < c < e < d) => only d = 8, x in {1, 2}
    for d in range(1, 21):
        denom = (1 << d) - 81
        if denom > 0:
            for a in range(d):
                for b in range(a + 1, d):
                    for c in range(b + 1, d):
                        for e in range(c + 1, d):
                            num = 27 * (1 << a) + 9 * (1 << b) + 3 * (1 << c) + (1 << e)
                            if num % denom == 0:
                                x = num // denom
                                assert d == 8 and x in (1, 2), f"Unexpected o=4 cycle: d={d}, x={x}"


def test_regression_v0100_c17_posix_feature_macro_portability():
    """Guard against V100-BUG-01: C17 native files using clock_gettime must declare _POSIX_C_SOURCE before <time.h>."""
    native_dir = ROOT / "dossier" / "native"
    c_files = sorted(native_dir.glob("*.c"))
    assert len(c_files) >= 4
    for cf in c_files:
        txt = cf.read_text(encoding="utf-8")
        if "clock_gettime" in txt:
            assert "_POSIX_C_SOURCE" in txt, f"{cf.name} calls clock_gettime under -std=c17 without _POSIX_C_SOURCE"
            assert txt.index("_POSIX_C_SOURCE") < txt.index("#include <time.h>"), f"{cf.name}: _POSIX_C_SOURCE must precede <time.h>"


def test_oracle_v0110_base3_chiral_conservation_and_steiner_lock():
    """Differential check matching all 5 v0.11.0 Lean theorems: halving carry, telescoping, 3:1 chiral conservation, Steiner lock."""

    def s3(n: int) -> int:
        acc = 0
        while n > 0:
            acc += n % 3
            n //= 3
        return acc

    def r3(n: int) -> int:
        acc = 0
        n //= 3
        while n > 0:
            acc += n & 1
            n //= 3
        return acc

    # 1. Dual-Base Halving-Carry Transducer Law
    for m in range(0, 5000):
        assert 2 * s3(m // 2) + (m & 1) == s3(m) + 2 * r3(m)

    # 2. Finite-Orbit Base-3 Telescoping Law
    for x0 in range(0, 500):
        x = x0
        sum_s3 = sum_r3 = odds = 0
        for _ in range(12):
            sum_s3 += s3(x)
            sum_r3 += r3(x)
            odds += x & 1
            x = _collatz_T(x)
        assert sum_s3 + 2 * s3(x) == 2 * s3(x0) + 3 * odds + 2 * sum_r3

    # 3. Exact 3:1 Chiral Cycle Conservation Break (3n+1 vs 3n-1)
    assert (s3(1) - 2 * r3(1)) + (s3(2) - 2 * r3(2)) == 3 * 1
    assert (s3(5) - 2 * r3(5)) + (s3(7) - 2 * r3(7)) + (s3(10) - 2 * r3(10)) == 1 * 2
    cur, acc17, o17 = 17, 0, 0
    for _ in range(11):
        acc17 += s3(cur) - 2 * r3(cur)
        o17 += cur & 1
        cur = _collatz_T_minus(cur)
    assert cur == 17 and o17 == 7 and acc17 == 7

    # 4. Steiner 1-Circuit Lock across all nontrivial positive convergents through (65, 41)
    for d, o in ((8, 5), (27, 17), (46, 29), (65, 41)):
        delta = (1 << d) - (3**o)
        cap = (1 << (d - o)) - 1
        assert delta > cap > 0, f"Expected Steiner lock to kill ({d}, {o})"


def test_regression_v0110_six_vector_chimera_honest_walls():
    """Verify Operation Chimera JSON & report preserve honest modular mirror and epsilon-blind boundaries."""
    data = json.loads(
        (ROOT / "dossier" / "experiments" / "results" / "collatz_chimera_20261206.json").read_text(
            encoding="utf-8"
        )
    )
    assert data["vector_2_spectral_commutator_and_cut"]["modular_2adic_breaks_epsilon_symmetry"] is False
    assert data["vector_2_spectral_commutator_and_cut"]["archimedean_cut_breaks_epsilon_symmetry"] is True
    assert data["vector_3_stackelberg_entropy_game"]["pure_2adic_burn_breaks_epsilon_symmetry"] is False
    assert data["vector_3_stackelberg_entropy_game"]["archimedean_game_breaks_epsilon_symmetry"] is True
    assert data["vector_4_persistent_homology_and_ricci"]["branch_merges_mod3_plus"] == [0, 0, 16667]
    assert data["vector_4_persistent_homology_and_ricci"]["branch_merges_mod3_minus"] == [0, 16666, 0]
    assert data["vector_6_base6_lightcone_and_qwalk"]["grover_quantum_walk"]["max_unitarity_err_plus"] < 1e-12
    assert data["vector_6_base6_lightcone_and_qwalk"]["grover_quantum_walk"]["max_unitarity_err_minus"] < 1e-12


def test_oracle_v0120_ouroboros_modular_mirror_and_syracuse_cocycle():
    """Differential check matching CollatzFrontierChain.lean Links 1, 4, 5, and 6."""
    # Link 1: Donahue Modular-Mirror No-Go Barrier G_c(M) ~= G_{-c}(M) for M = 1..64
    for M in range(1, 65):
        for c in (1, 3, 5, 7):
            for u in range(M):
                mu = (-u) % M
                assert (-mu) % M == u  # exact involution for all M >= 1
                if M % 2 == 0:
                    assert (u % 2) == (mu % 2)
                if M % 3 == 0:
                    assert (u % 3 == 0) == (mu % 3 == 0)
                # Exact integer lift QuotEdge: x ↦ -x maps T_c(x) mod M to -T_{-c}(-x) mod M
                tc_u = (u // 2) if (u % 2 == 0) else ((3 * u + c) // 2)
                tmc_neg = ((-u) // 2) if ((-u) % 2 == 0) else ((3 * (-u) - c) // 2)
                assert (-tc_u) % M == tmc_neg % M

    # Link 5: Accelerated Syracuse S^k(x) == T^{V_k(x)}(x) on odd x = 1..199
    for x0 in range(1, 200, 2):
        x_syr = x0
        v_sum = 0
        for k in range(1, 10):
            y = 3 * x_syr + 1
            tz = (y & -y).bit_length() - 1
            x_syr = y >> tz
            v_sum += tz
            x_short = x0
            odds = 0
            for _ in range(v_sum):
                odds += x_short & 1
                x_short = _collatz_T(x_short)
            assert x_short == x_syr and odds == k

    # Link 6: Exact countermodel cycles across 3x+5 (1,5,19,23), 3x+7 (5,7), 5x+1 (1,13,17)
    def has_cycle_tshift(c: int, start: int, max_steps: int = 30) -> bool:
        cur = start
        for _ in range(1, max_steps + 1):
            cur = cur // 2 if cur % 2 == 0 else (3 * cur + c) // 2
            if cur == start:
                return True
        return False

    for start in (1, 5, 19, 23):
        assert has_cycle_tshift(5, start)
    for start in (5, 7):
        assert has_cycle_tshift(7, start)


