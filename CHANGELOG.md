# Changelog

Format follows [Keep a Changelog](https://keepachangelog.com/). History is also recorded in GitHub Issues.

## [0.1.0] — 2026-12-08

### Added
- **Standalone repo created.** Per the owner's rule, every unsolved problem gets its own public repo; `0thernes/unsolved-mathematics` stays an archive/atlas.
- **`lean/` verified core** (Lean 4.35.0, zero Mathlib, `autoImplicit = false`): `CollatzLean/{Defs,Collatz,CollatzCycleBounds,CollatzContFrac,CollatzContFracTests}.lean`, plus `Challenge`, `Solution`, `NonVacuity`, `Adversarial`, `VerifyAxioms`, `comparator.json`, `STATEMENT_FIDELITY.md`, `AXIOMS_OUTPUT.txt`.
  - 36 theorems from the atlas's `Collatz.lean` (cycle equation, Terras bijection, 1–4 odd-step cycle exclusion, 3-adic/chiral facts, …).
  - 7 theorems from atlas commit `8380c1d` (`CollatzCycleBounds`): product identity, ratio sandwich, kernel-checked descent to `2^18`, nontrivial positive cycles have `≥ 971` odd steps and period `≥ 1539`, and the parametric verification-bound transfer.
  - 6 theorems from pass 2 (`CollatzContFrac`): best upper approximation of `log₂3`, certificate-checked cycle bounds; **conditional** on `hver`: `≥ 10 781 274` odd steps for `B = 2^40`, `≥ 397 573 379` for `2^60`, `≥ 72 057 431 991` odd steps and period `≥ 114 208 327 604` for Barina's `2^71` (NOT proved here).
  - 49 headline theorems, 13 non-vacuity witnesses, 14 adversarial refutations, 7 continued-fraction tests = 83 audited declarations, all within `{propext, Classical.choice, Quot.sound}`.
- **`mathlib-and-native/`** quarantined: `cycles/` (Mathlib, minimal-counterexample framework, mod-`2^k` sieve soundness, `n < 2^17` kernel verification, no cycle with ≤ 970 odd terms, generic-multiplier cycle bounds, mutation tests; includes a `native_decide` file with explicit ⚠ labels) and `variants/` (negative cycles −1/−5/−17, 3x−1 conjugacy, 5x+1 cycles, Terras bijection, 2-adic bijection on `PadicInt`, FRACTRAN = generalized Collatz).
- `docs/`: anomaly dossier (`COLLATZ-WTF-*`), compute report, red-team checklist and report, literature map. `compute/`: C/Python sources, data, OEIS extracts, plots. `contfrac/`: certificate generators.
- `AGENTS.md` (R1–R8), `CLAIMS.md`, `ROADMAP.md`, `CITATION.cff`, Apache-2.0 / CC-BY-4.0 licenses.

### Non-claim
The Collatz Conjecture remains OPEN. No nontrivial cycle is excluded in general, and divergence is not addressed.

### Addendum (2026-12-08)
- `lake env leanchecker-paranoid --fresh Solution` was run on the authoring box and exited with code 0 (no output). `lake check --paranoid` / `lake comparator` remain not run (no bwrap).

### Added (2026-12-08)
- README: explicit links to the atlas White Papers ([AMS-LaTeX atlas white paper PDF](https://github.com/0thernes/unsolved-mathematics/blob/main/paper/Donahue_2026_unsolved_mathematics_atlas.pdf) and [Collatz multi-model case-study white paper](https://github.com/0thernes/unsolved-mathematics/blob/main/docs/WHITEPAPER-COLLATZ-MULTI-MODEL-CASE-STUDY-2026-07-01.md)).
