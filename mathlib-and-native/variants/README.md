# CollatzVariants: the strange cousins of 3x+1, in Lean 4

Lean `v4.33.1` (after the #14576 soundness fix) and Mathlib `v4.33.1` (rev 0df444a).
Build with `lake build` and check the trust base with `lake env lean Axioms.lean`.
There is **no `sorry`, no `native_decide`, and no custom `axiom`**. Every theorem uses only
the standard axioms (`propext`, `Classical.choice`, `Quot.sound`), or a subset of them.

**What this is not:** it is not a proof of the Collatz conjecture. It proves known facts
about related maps. These facts are sanity witnesses that any claimed proof has to survive,
plus structure results (Terras, the 2-adic bijection, FRACTRAN embedding).

## Maps
| Lean | Map |
|---|---|
| `C3`  | n ↦ n/2 if even, 3n+1 if odd (on ℤ) |
| `C3m` | n ↦ n/2 if even, 3n−1 if odd |
| `C5`  | n ↦ n/2 if even, 5n+1 if odd |
| `T`   | shortcut n ↦ n/2 or (3n+1)/2 (on ℤ) |
| `T2`  | the same shortcut map on the 2-adic integers ℤ_[2] |

## Cycles.lean: cycles of 3x+1 on negatives, 3x−1, and 5x+1
| Theorem | Plain English |
|---|---|
| `C3_period_neg1` | −1 → −2 → −1 is a cycle of exact length 2 |
| `C3_period_neg5`, `C3_orbit_neg5` | −5 → −14 → −7 → −20 → −10 → −5, exact length 5 |
| `C3_period_neg17`, `C3_orbit_neg17` | the −17 cycle, exact length 18 (all 18 members listed) |
| `C3_period_1`, `C3_fixed_0` | 1 → 4 → 2 → 1 has length 3, and 0 is fixed |
| `C3_neg_cycles_disjoint` | the three negative cycles are different cycles |
| `C3_neg`, `C3_iterate_neg`, `semiconj_neg` | 3x+1 on −n is exactly −(3x−1 on n), for every number of steps |
| `C3m_period_1/5/17` | 3x−1 cycles at 1 (length 2), 5 (length 5), 17 (length 18). The 17 cycle is derived *through* the conjugacy |
| `C5_period_1/13/17`, `C5_orbit_*` | 5x+1 cycles: 1 (length 7), 13 (length 10), 17 (length 10) |
| `C5_cycles_disjoint` | those three 5x+1 cycles are distinct |
| `minimalPeriod_eq_of` | helper: "returns at step n and not earlier" means minimal period n |

## Bounded.lean: kernel-checked finite witnesses
| Theorem | Plain English |
|---|---|
| `C3_all_enter_known_cycles` | every integer with \|n\| ≤ 100 reaches one of the 5 known cycles (0, 1, −1, −5, −17) within 130 steps |
| `collatz_le_100` | every n from 1 to 100 reaches 1 |
| `C5_seven_escapes` | under 5x+1, 7 is above 10^60 after 2000 steps. This is evidence for divergence, which is still open |

## Terras.lean: the Terras parity-vector bijection (1976)
| Theorem | Plain English |
|---|---|
| `terras` | two integers have the same first k even/odd steps **iff** they are congruent mod 2^k |
| `terras_bijective` | the map from residues mod 2^k to length-k parity patterns is a bijection |
| `exists_unique_residue_of_pattern` | each length-k pattern comes from exactly one residue mod 2^k |
| `sameParity_add`, `T_add_pow` | key shift identity: adding 2^k·a leaves the first k parities unchanged |

## TwoAdic.lean + TwoAdicBij.lean: Collatz on ℤ₂ (Lagarias 1985, Bernstein–Lagarias 1996)
| Theorem | Plain English |
|---|---|
| `T2_even`, `T2_odd` | T₂ halves x, or (3x+1), exactly |
| `T2_intCast`, `T2_iterate_intCast` | T₂ restricted to ordinary integers is the usual map |
| `T2_fixed_iff` | the only fixed points in ℤ₂ are 0 and −1 |
| `T2_congr`, `dvd_of_T2_congr` | x ≡ y mod 2^(k+1) iff they have the same parity and T₂x ≡ T₂y mod 2^k |
| `pdvd_iff_sameParity` | 2-adic Terras: x ≡ y mod 2^k iff their first k parities agree |
| `parSeq_injective` | a 2-adic integer is determined by its infinite parity sequence |
| `parSeq_surjective` | **every** infinite even/odd sequence is realised by some 2-adic integer |
| `parSeq_bijective` | the parity-sequence map ℤ₂ → {0,1}^ℕ is a bijection |

Context: the Terras *density* theorem already has a full Lean proof
(github.com/lechmazur/terras_density_one), and Bernstein–Lagarias is being formalized at
ccchallenge.org. This file does not redo density. It provides the 2-adic conjugacy's
underlying bijection directly on Mathlib's `PadicInt`, which may be reusable there.

## Conway.lean: generalized Collatz maps, FRACTRAN, and Conway undecidability
| Theorem / def | Plain English | Status |
|---|---|---|
| `GenCollatz`, `GenCollatz.step/Integral/Halts` | Conway-form map: on residue r = n mod m, multiply by num r / den r; halt means entering a marked residue class | definition |
| `fractran_residue_invariant` | which FRACTRAN instruction fires depends only on n mod (product of denominators) | proved |
| `fractran_is_genCollatz` | every FRACTRAN program *is* an integral generalized Collatz map (the total step agrees everywhere) | proved |
| `fractran_iterate_eq` | the agreement holds for any number of steps | proved |
| `halts_iff` | the program halts iff the Collatz-form orbit enters a halting residue class | proved |
| `FractranHaltingUndecidable` | Conway's theorem: FRACTRAN halting is not a computable predicate | **stated only (a Prop), not proved** |
| `conway_transfer` | Conway's FRACTRAN statement is *equivalent* to undecidability of generalized-Collatz halting | proved |
| `primegame_19/69/280/707` | PRIMEGAME started at 2 reaches 2^2, 2^3, 2^5, 2^7 at steps 19, 69, 280, 707 | proved (kernel) |
| `primegame_first_pow2` | no power of 2 is visited at steps 1 to 18 | proved |

The missing piece for a full Conway theorem is a Minsky-machine (or Turing-machine) to
FRACTRAN compiler, proved correct, plus Mathlib's undecidability of halting (`ComputablePred`,
`Nat.Partrec.Code`). This is WIP and has not been started.

## Layout
`CollatzVariants/{Cycles,Bounded,Terras,TwoAdic,TwoAdicBij,Conway}.lean`, root `CollatzVariants.lean`,
axiom audit `Axioms.lean`. Clue log: `dossier/inbox/variants.md`.
