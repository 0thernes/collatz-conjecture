<!-- SPDX-License-Identifier: CC-BY-4.0 -->
# mathlib-and-native — quarantined results with explicit trust labels

Nothing here is imported by the verified core in `../lean/`. These are separate Lake projects
(Lean v4.33.1 ≥ v4.32.2, Mathlib `v4.33.1`); each needs a Mathlib download and several GB of disk to build.
They were built and `#print axioms`-checked in place on 2026-12-08 (output in each `AXIOMS_OUTPUT.txt`).

| Project | Trust | What it holds |
|---|---|---|
| `cycles/` (`CollatzCycles`) | **K**: `propext, Classical.choice, Quot.sound` (kernel, incl. `decide +kernel`) for `Basic`, `Sieve`, `Verify`, `Cycles`, `Mutations`, `ResultsKernel`, `Kernel/*`. **N ⚠**: `ResultsNative.lean` uses `native_decide` (adds `…_native.native_decide.ax…` axioms: trusts the compiler). | Minimal-counterexample framework; residue-class sieve soundness; every `n < 2^17` reaches 1; a minimal counterexample is ≡ 7, 11 or 15 mod 16; no nontrivial cycle has ≤ 970 odd terms (K); generic-multiplier `cycle_bounds`; mutation tests (5x+1). N⚠: `n < 2^24`, sieve counts to `2^22`, no cycle with ≤ 12275 odd terms, Barina-conditional ≤ 30000. |
| `variants/` (`CollatzVariants`) | Standard axioms only, no `native_decide` (3 theorems need no axioms; some need only `propext` / `[propext, Quot.sound]`). | Negative cycles −1 (len 2), −5 (len 5), −17 (len 18); `3x+1` on `−n` = −(`3x−1` on `n`); 3x−1 cycles at 1/5/17; 5x+1 cycles at 1/13/17; Terras parity-vector bijection; 2-adic parity-sequence bijection on `PadicInt`; FRACTRAN programs are generalized Collatz maps; PRIMEGAME facts. `FractranHaltingUndecidable` is a stated `Prop` only, NOT proved. |

Labels: **K** kernel-checked, standard axioms · **N ⚠** also trusts the compiler via `native_decide` · **C** conditional on a named hypothesis.

## Skipped / not ported into the verified core (and why)
- Everything needing Mathlib (`PadicInt` 2-adic results, Terras bijection in Mathlib form): no zero-Mathlib equivalent exists in `lean/` yet beyond `thm_terras_parity_word_bijection` and `thm_collatz_2adic_isometry`.
- Everything using `native_decide` (`ResultsNative.lean`): banned in the verified core. Re-proving by `decide +kernel` in chunks is a roadmap item.
- Overlap with `lean/`: the cycle product formula / sandwich / `o ≥ 971` already exist there; `cycles/` re-derives them over `Nat` with a generic multiplier `a`.
