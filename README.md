<!-- SPDX-License-Identifier: CC-BY-4.0 -->
# Collatz Conjecture (3x+1) — kernel-checked Lean 4 partial results

> **The Collatz Conjecture is OPEN.** Nothing in this repository proves it. This repo contains
> machine-checked *partial* results (mostly about cycles), computations, a red-team checklist, and a log of
> odd observations. Every claim carries a trust label. Divergent orbits are **not** addressed anywhere here.

**Conjecture.** For every integer `n ≥ 1`, repeatedly applying `n ↦ n/2` (even) or `n ↦ 3n+1` (odd) reaches `1`.
(Shortcut map used in Lean: `T x = x/2` or `(3x+1)/2`.)

Author: Alexander S. Donahue ([@0thernes](https://github.com/0thernes), ORCID 0009-0006-8168-9648), independent researcher.
Part of a family of single-problem repos; the umbrella catalogs are
[`unsolved-mathematics`](https://github.com/0thernes/unsolved-mathematics) (atlas dossier for Collatz:
[`problems/collatz-conjecture/`](https://github.com/0thernes/unsolved-mathematics/tree/main/problems/collatz-conjecture)) and
[`unsolved-problems-mega-atlas`](https://github.com/0thernes/unsolved-problems-mega-atlas). Those are archives; working code lives here.

**White papers (in the atlas):** [AMS-LaTeX atlas white paper (PDF)](https://github.com/0thernes/unsolved-mathematics/blob/main/paper/Donahue_2026_unsolved_mathematics_atlas.pdf) ([LaTeX source](https://github.com/0thernes/unsolved-mathematics/blob/main/paper/Donahue_2026_unsolved_mathematics_atlas.tex)) · [Collatz multi-model case-study white paper](https://github.com/0thernes/unsolved-mathematics/blob/main/docs/WHITEPAPER-COLLATZ-MULTI-MODEL-CASE-STUDY-2026-07-01.md).

## What is proved (verified core `lean/`, Lean 4.35.0, zero Mathlib, no `native_decide`)

All 83 audited declarations depend only on `[propext, Classical.choice, Quot.sound]` (or fewer). Full output: [`lean/AXIOMS_OUTPUT.txt`](lean/AXIOMS_OUTPUT.txt); every statement in plain Lean: [`lean/STATEMENT_FIDELITY.md`](lean/STATEMENT_FIDELITY.md).

Headline results (`thm_*` in `CollatzLean.Challenge`):

| Result | Meaning | Status |
|---|---|---|
| `thm_collatz_cycle_equation`, `thm_collatz_exact_intercept_law` | Exact affine law `2^d T^d(x) = 3^o x + c(w)`; cycle equation `(2^d − 3^o) x = c(w)` | kernel-checked |
| `thm_terras_parity_word_bijection`, `thm_collatz_2adic_isometry` | Terras (1976): first `d` parities ⇔ residue mod `2^d` | kernel-checked |
| `thm_collatz_positive_cycle_{one,two,three,four}_odd` | A positive cycle with ≤ 4 odd steps is the trivial cycle `{1,2}` | kernel-checked |
| `thm_collatz_cycle_no_div3` | No nonzero multiple of 3 lies on any cycle | kernel-checked |
| `thm_collatz_sign_conjugacy` | `T^d(−x) = −(3x−1 map)^d(x)` | kernel-checked |
| `thm_collatz_cycle_product_identity`, `thm_collatz_cycle_ratio_sandwich` | Eliahou-style: `2^d ∏odd x = ∏odd (3x+1)`; if odd elements ≥ L then `2^d L^o ≤ (3L+1)^o` | kernel-checked |
| `thm_collatz_descent_verified_le_2pow18` | every `3 ≤ n ≤ 2^18` falls below itself (computed by the Lean kernel via `decide +kernel`) | kernel-checked |
| `thm_collatz_nontrivial_cycle_odd_steps_ge_971` (and `_971_cf`) | any nontrivial positive cycle has ≥ **971** odd steps, period ≥ **1539** | kernel-checked |
| `thm_cf_best_upper_approx` | best one-sided rational approximation of `log₂3` in integer form (Farey neighbours) | kernel-checked |
| `thm_collatz_nontrivial_cycle_bound_of_verified_2pow40` | **if** all `n ≤ 2^40` reach 1: ≥ 10 781 274 odd steps, period ≥ 17 087 915 (Eliahou 1993's number) | **conditional** |
| `thm_collatz_nontrivial_cycle_bound_of_verified_2pow60` | **if** all `n ≤ 2^60` reach 1: ≥ 397 573 379 odd steps | **conditional** |
| `thm_collatz_nontrivial_cycle_odd_steps_ge_of_barina` | **if** all `n ≤ 2^71` reach 1: ≥ **72 057 431 991** odd steps, period ≥ **114 208 327 604** | **conditional** |

### What is an assumption
The `2^40 / 2^60 / 2^71` theorems take the hypothesis `hver : ∀ n, 1 ≤ n → n ≤ B → ∃ k, T^k n = 1` explicitly.
The `2^71` case is Barina's published computation (J. Supercomput. 81 (2025), Art. 810,
[doi:10.1007/s11227-025-07337-0](https://doi.org/10.1007/s11227-025-07337-0)); it is **not** reproved here, only plugged in.
The literature bounds (Eliahou, *Discrete Math.* 118 (1993); Hercher, *J. Integer Seq.* 26 (2023), m-cycles ≥ 92) are stronger or use more structure; these Lean theorems are an independent, kernel-checked reproduction of the minimum-element method, not new mathematics.
Related formalization work: [ccchallenge.org](https://ccchallenge.org/) (Böhm–Sontacchi, Tao 2022, Eliahou, Hercher, Bernstein–Lagarias), [lechmazur/terras_density_one](https://github.com/lechmazur/terras_density_one).

### Red-team guards (all proved)
The trivial cycle `1→2→1` is **not** excluded; the bounds fail for negative cycles (−1, −5, −17), for `3n−1` (cycle 5→7→10→5) and for `5x+1` (cycle 13→33→83→208→104→52→26); positivity and the multiplier 3 are used visibly. See `lean/Adversarial.lean`, `lean/NonVacuity.lean`, `lean/CollatzLean/CollatzContFracTests.lean`, and [`docs/COLLATZ-REDTEAM-CHECKLIST.md`](docs/COLLATZ-REDTEAM-CHECKLIST.md).
A 2026 "disproof" was once accepted via Lean kernel soundness bug #14576; this repo pins Lean ≥ v4.32.2 (core: v4.35.0).

## Build and verify
```bash
curl https://elan.lean-lang.org/elan-init.sh -sSf | sh   # once
cd lean
lake build                          # ~2-3 min, zero Mathlib, no downloads
lake env lean VerifyAxioms.lean     # prints #print axioms for all 83 declarations
```
`leanchecker-paranoid --fresh Solution` exited 0 on the authoring box (2026-12-08). Other stricter replays: `lake env leanchecker-paranoid --fresh Solution`; `lake check --paranoid` and `lake comparator --config comparator.json --paranoid` (need `bwrap`).

## Layout and trust labels
| Path | What | Trust |
|---|---|---|
| `lean/` | verified core: `CollatzLean/*.lean`, `Challenge/Solution/NonVacuity/Adversarial/VerifyAxioms`, `comparator.json` | standard axioms only; `Challenge.lean` has statement-only `sorry` (comparator pattern) |
| `mathlib-and-native/cycles` | Mathlib project: minimal-counterexample framework, mod-`2^k` sieve, all `n < 2^17` reach 1, no cycle with ≤ 970 odd terms; **`ResultsNative.lean` uses `native_decide`** (⚠ trusts compiler: `n < 2^24`, no cycle ≤ 12275 odd terms) | K / N⚠ / C, see its README |
| `mathlib-and-native/variants` | Mathlib: negative cycles, 3x−1, 5x+1, Terras, `PadicInt` parity bijection, FRACTRAN = generalized Collatz | standard axioms |
| `contfrac/` | scripts generating the certificate chains, thresholds staircase | computed |
| `compute/` | C/Python experiments, data, OEIS extracts, plots | computed (cross-checked against OEIS) |
| `docs/` | anomaly dossier (`COLLATZ-WTF-*`), compute report, red-team checklist/report, literature map | observations, not proofs |

## The weird stuff
[`docs/COLLATZ-WTF-ANOMALY-DOSSIER.md`](docs/COLLATZ-WTF-ANOMALY-DOSSIER.md) logs outliers, coincidences and strange phenomena with evidence tags (`PROVED in Lean`, `COMPUTED`, `PUBLISHED CLAIM`, `HEURISTIC`, `SPECULATIVE`) and why each might be a clue.

## Known gaps (R7 class `gap`)
No divergence result. The full six-kernel replay used by the atlas has not been run on this core. `lake check --paranoid` / `lake comparator` were not run on the authoring box (no `bwrap`). Bounds from `m`-cycle theory (Simons–de Weger, Hercher) are not formalized. See [`ROADMAP.md`](ROADMAP.md).

## Rules, citation, license
[`AGENTS.md`](AGENTS.md) (R1–R8: commits straight to `main`, no PRs), [`CLAIMS.md`](CLAIMS.md), [`CHANGELOG.md`](CHANGELOG.md), [`CITATION.cff`](CITATION.cff). Code: Apache-2.0 ([`LICENSE`](LICENSE)); docs: CC-BY-4.0 ([`LICENSE-DOCS`](LICENSE-DOCS)).
