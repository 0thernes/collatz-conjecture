
## [collatz-lean executor] Clue: the 2^18 bound already forces 971 odd steps, and the bottleneck is o = 306 then o = 971
- **What:** With every cycle element > 2^18, the cleared-denominator window `3^o < 2^d ≤ (3+1/L)^o` is empty for every o < 971. The first o values to survive as L grows are 147 (L=2^12), 253 (2^14), 306 (2^16), 971 (2^18), 2966 (2^20). 306 and 665 are continued-fraction denominators of log2(3) (485/306, 1054/665). The surviving o values track the convergents.
- **Evidence:** PROVED in Lean (o ≥ 971, d ≥ 1539, `collatz_nontrivial_cycle_odd_steps_ge_971`) + COMPUTED (the table of first surviving o, Python).
- **Why a clue:** cycle exclusion is governed entirely by how well p/q approximates log2 3. A continued-fraction (best-approximation) lemma in Lean would replace the o-by-o enumeration and let the Barina 2^71 hypothesis give ~10^11 odd steps.

## [collatz-lean executor] Weird: the kernel checks 65,536 trajectories in about 60 s with no native code
- **What:** `decide +kernel` verified the stopping-time descent for every n ≡ 3 (mod 4) up to 2^18 (4 chunks), using GMP-accelerated kernel Nat arithmetic. At 10^6 in one chunk the elaborator is OOM-killed. Chunking avoids this.
- **Evidence:** COMPUTED (timings on the box), PROVED in Lean (`collatz_descent_verified_le_2pow18`, standard axioms only).
- **Why a clue:** this gives a trusted-kernel path to finite verification that the repo rule (no native_decide) allows. A mod-2^k sieve certificate could push it much further for the same kernel cost.

## [collatz-lean executor] Weird: n = 27 needs 59 shortcut steps before it first drops below 27
- **What:** `iter T 58 27 ≥ 27` and `iter T 59 27 < 27` (shortcut map).
- **Evidence:** PROVED in Lean (`witness_collatz_verified_hypothesis_B8`).
- **Why a clue:** stopping times are wildly non-uniform even at tiny n. This is the classic outlier and a useful regression test.

## [collatz-lean executor] Mutation regressions hold: 5x+1, 3x-1 and negatives all break the bound as they should
- **What:** 5x+1 has the positive cycle 13→33→83→208→104→52→26→13 (3 odd steps). 3x-1 has 5→7→10→5 (2 odd steps). On the negatives, 3x+1 has the cycles -1 (1 odd step), -5 (2) and -17 (7 odd steps, period 11).
- **Evidence:** PROVED in Lean (`witness_collatz_5x1_short_cycle`, `adv_collatz_odd_step_bound_fails_3nminus1`, `adv_collatz_odd_step_bound_needs_positivity`).
- **Why a clue:** this confirms that the a=3 dependence sits only in the finite descent check and the window table, and that positivity enters through L ≥ 1 in the sandwich, as the red-team checklist requires.

## [collatz-lean executor] Repo observation: Alex's atlas already has an anomaly log format
- **What:** `problems/collatz-conjecture/experiments/COLLATZ-WTF-FINDINGS-BOUNDARY-ATLAS-2026-07-05.md`, `COLLATZ-WTF-ODDNESS-FIELD-GUIDE-2026-07-05.md` and `FAILED-ATTEMPTS-WEIRDNESS-ATLAS-2026-07-05.md` are the repo's native places for weird findings. Finding classes R7: bug/error/issue/problem/concern/dilemma/conflict/gap/hole/blindspot.
- **Evidence:** PUBLISHED CLAIM (repo files).
- **Why a clue:** future clues should also be mirrored there.

## [collatz-lean executor] Odd (not Collatz): Hypothesis finds a Lonely Runner n=2 test failure at speeds (1, 66)
- **What:** `tests/test_properties.py::test_property_lonely_runner_n2_exact_rational_witness` fails with "Failed Lonely Runner n=2 for (1, 66)". The test and code involved are unrelated to the Collatz change.
- **Evidence:** COMPUTED (pytest run on 2026-12-04, box).
- **Why a clue:** most likely the Python witness search grid is too coarse for large speed ratios (a test `bug`), not a counterexample to the Lonely Runner theorem (n=2 is proved). It should be logged as a finding in the repo.
