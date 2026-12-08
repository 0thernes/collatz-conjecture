<!-- SPDX-License-Identifier: CC-BY-4.0 -->
# CLAIMS

| ID | Claim | Tag | Evidence | Caveat |
|---|---|---|---|---|
| C-01 | The Collatz Conjecture is **not** claimed solved or proved by this repository. | `open-conjecture` | whole repo | — |
| C-02 | 83 audited declarations in `lean/` (49 headline theorems, 13 witnesses, 14 adversarial refutations, 7 continued-fraction tests) depend only on `[propext, Classical.choice, Quot.sound]` (or a subset). | `kernel-checked` | `lean/AXIOMS_OUTPUT.txt`, `lake build`, `leanchecker-paranoid --fresh Solution` | Lean v4.35.0; `lake check --paranoid`/`comparator` not run on the authoring box (no bwrap). |
| C-03 | Every nontrivial positive cycle of the shortcut map has all elements `> 2^18`, at least 971 odd steps and period `≥ 1539`. | `kernel-checked` | `collatz_nontrivial_cycle_odd_steps_ge_971`, `…_971_cf` | Far weaker than the literature (Eliahou 1993, Hercher 2023). Cycles only. |
| C-04 | **If** every `1 ≤ n ≤ 2^71` reaches 1 (Barina 2025), every nontrivial positive cycle has `≥ 72 057 431 991` odd steps and period `≥ 114 208 327 604`. | `conditional` | `collatz_nontrivial_cycle_odd_steps_ge_of_barina` | The `2^71` verification is a published computation, NOT proved here. Equals the number the literature reports. |
| C-05 | Analogous conditional bounds for `B = 2^40` (`≥ 17 087 915` period, Eliahou's number) and `B = 2^60`. | `conditional` | `…_of_verified_2pow40/60` | Same caveat. |
| C-06 | No cycle with 1, 2, 3 or 4 odd steps other than `{1,2}`; none of period ≤ 7; no nonzero multiple of 3 on any cycle. | `kernel-checked` | `thm_collatz_positive_cycle_{one,two,three,four}_odd`, `thm_collatz_cycle_no_div3` | |
| C-07 | The bounds fail, as they must, for the trivial cycle, negative cycles (−1, −5, −17), `3n−1`, and `5x+1`. | `kernel-checked` | `lean/Adversarial.lean`, `NonVacuity.lean` (`witness_collatz_5x1_short_cycle`), `CollatzContFracTests` | |
| C-08 | `mathlib-and-native/` results hold under the labels in its README (K / N⚠ / C). | mixed | `mathlib-and-native/*/AXIOMS_OUTPUT.txt` | `native_decide` trusts the compiler. |
| C-09 | The anomaly dossier and compute report are observations, not proofs. | `computed` / `heuristic` / `speculative` | `docs/COLLATZ-WTF-*`, `docs/COLLATZ-COMPUTE-REPORT.md` | Individual entries carry their own evidence tags. |
