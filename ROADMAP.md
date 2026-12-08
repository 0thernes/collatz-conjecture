<!-- SPDX-License-Identifier: CC-BY-4.0 -->
# ROADMAP

Status of the Collatz Conjecture: **OPEN**. Targets below are partial results, not attempts at a one-shot proof.

1. [x] Cycle equation, Terras parity bijection, cylinder laws, no cycles with 1–4 odd steps, 3-adic and chiral facts (`lean/CollatzLean/Collatz.lean`).
2. [x] Eliahou-style product identity, ratio sandwich, kernel-checked descent to `2^18`, `o ≥ 971` for nontrivial positive cycles (`CollatzCycleBounds.lean`).
3. [x] Continued-fraction best-approximation route; certificate checker; conditional bounds for `B ∈ {2^40, 2^60, 2^71}` (`CollatzContFrac.lean`).
4. [ ] Prove (not assume) larger verification bounds with a kernel-checked mod-`2^k` sieve (current kernel-only: all `n < 2^17` in the Mathlib project; `2^18` descent in `lean/`).
5. [ ] Steiner 1-cycles / Simons 2-cycles with a linear-forms-in-logs bound as an explicit hypothesis.
6. [ ] Audit/extend Hercher 2023 `m`-cycle bounds (ccchallenge.org lists the formalizations as awaiting audit).
7. [ ] Divergence: nothing proved; no known technique excludes even one divergent orbit.
8. [x] Atlas Collatz work merged in (v0.2.0): Chimera base-3/Steiner theorems, Ouroboros frontier chain (20 theorems), dossier, native engines, tests.
9. [ ] Reconcile the two derivations of the `2^40`/`2^71` conditional bounds into one.
10. [ ] Zero-Mathlib 2-adic conjugacy (the Mathlib `PadicInt` version lives in `mathlib-and-native/variants`).

## Non-goals
No claim of a proof of Collatz. No heuristic counts as proof.
