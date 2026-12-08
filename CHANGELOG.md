# Changelog

Format follows [Keep a Changelog](https://keepachangelog.com/). History is also recorded in GitHub Issues.

## [Unreleased] — 2026-12-08

### Added
- `tests/test_collatz_properties.py`: the Hypothesis affine-identity property test and the C1-BUG-01 `ruff` B023 guard on `dossier/experiments`, ported from the atlas when it dropped its Collatz tests. CI now installs `hypothesis` and `ruff`. Local run: 25 passed.
- `dossier/site/`: verbatim archive of the atlas `scripts/build_site.py` at `d87bfa0` (Collatz Hydra / Chimera / Ouroboros dashboard generators), not wired into this repo's build.

### Changed
- The atlas side of the move is done: `0thernes/unsolved-mathematics` no longer holds Collatz Lean modules, experiments, native engines or tests, and keeps only a catalog entry pointing here.

## [0.2.0] — 2026-12-08

### Added (full Collatz working-code move from the atlas)
- Ported the remaining atlas Collatz Lean modules into `lean/CollatzLean/` under the `CollatzLean` namespace (from `FormalAtlas`):
  - `Collatz.lean` §IX (base-3 / Steiner theorems from atlas v0.11.0 Operation Chimera, `3f9c81a`);
  - `CollatzFrontierChain.lean` (20 theorems from atlas v0.12.0 Operation Ouroboros, `b461458`);
  - the Defs they need (`base3*`, `TShift`/`TMul`, Syracuse, brackets, 2-circuit words).
- Merged their Challenge/Solution/NonVacuity/Adversarial/VerifyAxioms/comparator entries with the existing continued-fraction results. Headline theorems: 49 → **74**; audited declarations: 83 → **125** (74 + 21 + 23 + 7).
- Copied the atlas dossier `problems/collatz-conjecture/` (492 files) to `dossier/` (experiments, native C/C++/Rust/Zig/asm engines, papers, status) with provenance and link rewrites.
- Ported atlas Collatz oracles / dossier regressions / native parity tests to `tests/`; CI workflow (informational) for Lean + pytest + native engines; `scripts/check_forbidden_tokens.py`.
- Docs: `docs/benchmarks.md`, `docs/COLLATZ-TOOLSTACK-AND-CATALYTIC-AUDIT.md`.

### Provenance
Source atlas commits: `8380c1d` (CollatzCycleBounds), `3f9c81a` (v0.11.0 Chimera), `b461458` (v0.12.0 Ouroboros), tip `d87bfa0` at the time of the move. The Collatz Conjecture remains OPEN.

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
