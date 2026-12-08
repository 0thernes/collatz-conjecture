# CollatzCycles: cycle and descent half of Collatz, in Lean 4

Toolchain: **Lean v4.33.1** (≥ v4.32.2, so it includes the fix for kernel soundness bug #14576), Mathlib `v4.33.1`.
Build: `lake build`. Axioms: `lake env lean CollatzCycles/Axioms.lean` (output saved in `AXIOMS_OUTPUT.txt`).
**No `sorry` and no custom axioms.** Every `native_decide` use is flagged ⚠ and confined to `ResultsNative.lean`.

> **Nothing here proves the Collatz conjecture.** These are partial results. They shrink the space where a
> counterexample could live, and they rule out cycles with few odd steps.

## Labels (red-team L8)
- **K** = Lean-proved with axioms `propext, Classical.choice, Quot.sound` only (kernel-checked, incl. `decide +kernel`)
- **N** = Lean-proved but also trusts the compiler via `native_decide` (`Lean.ofReduceBool`)
- **C** = conditional on a named hypothesis (published computation)

## Theorem map (plain English)

### `Basic.lean`: definitions and the minimal-counterexample framework
| Theorem | Label | Meaning |
|---|---|---|
| `col`, `T` | | Classical map (n/2 or 3n+1) and accelerated map (n/2 or (3n+1)/2) |
| `collatzConj_iff_TConj` | K | "Every n ≥ 1 reaches 1 under 3n+1" ⇔ same for the accelerated map |
| `TConj_iff_descent`, `collatzConj_iff_descent` | K | The conjecture ⇔ "every n ≥ 2 eventually drops below itself" |
| `exists_min_counterexample` | K | If any counterexample exists, a smallest one exists |
| `minCounterexample_never_descends` | K | The smallest counterexample n₀ is ≥ 2, and its orbit never goes below n₀ |
| `not_min_of_descends` | K | Any descent certificate for n rules n out as the minimal counterexample |

### `Sieve.lean`: residue-class descent mod 2^k
| Theorem | Label | Meaning |
|---|---|---|
| `step_spec`, `symIter_spec` | K | For n = r + 2^k·m, the first k steps are an exact affine function A·m + B, computed symbolically from r |
| `descends_of_check` | K | If the checker certifies class r mod 2^k, every n ≡ r (mod 2^k) with n ≥ 2^k drops below itself within k steps |
| `minCounterexample_mod_survivor` | K | The minimal counterexample (if ≥ 2^k) lies in an uncertified "survivor" class mod 2^k |
| `survivors_1..5` | K | Survivors mod 2,4,8,16,32: [1], [3], [3,7], [7,11,15], [7,15,27,31] |

### `Verify.lean`: bounded trajectory verification
| Theorem | Label | Meaning |
|---|---|---|
| `allBelow_spec`, `allIn_spec`, `descent_of_chunks` | K | Soundness of the checkers |
| `verifiedBelow_of_allBelow` | K | Checker true ⇒ every 1 ≤ n < V reaches 1 (strong induction on descent) |
| `minCounterexample_ge` | K | If every n < V reaches 1, the minimal counterexample is ≥ V |
| `verified_2_10` | K | Every n < 1024 reaches 1 |

### `Cycles.lean`: cycles (generic multiplier a, so it is visible where 3 is used)
| Theorem | Label | Meaning |
|---|---|---|
| `cycle_bounds` | K | **For any odd a**: a T_a-cycle of length p with k odd terms and minimum m satisfies a^k < 2^p and 2^p·m^k ≤ (a·m+1)^k (product formula) |
| `cycle_trivial_of_check` | K | For a = 3: if every n < V reaches 1 and the numeric certificate `checkK V k` holds, any cycle with k odd terms is the trivial cycle {1,2} |
| `no_nontrivial_cycle_le` | K | Same for all k ≤ K via `allK` |
| `checkK_of_checkB` | K | A cheaper Bernoulli-type certificate implies the exact one, so huge V such as 2^71 are tractable |
| `trivial_cycle` | K | Bruckman test: 1→2→1 really is a cycle (p=2, k=1), and nothing here excludes it |

### `Mutations.lean`: red-team regression tests
| Theorem | Label | Meaning |
|---|---|---|
| `five_cycle`, `five_cycle_bounds`, `five_check_fails` | K | 5x+1 has the real cycle 13→33→83→208→104→52→26. `cycle_bounds` holds for it, and the exclusion certificate fails for it. The cycle argument only bites via 3-specific computation. |

### Headline results
| Theorem | Label | Statement |
|---|---|---|
| `verified_2_17` (`Kernel/Verify17`) | **K** | Every 1 ≤ n < 2^17 = 131072 reaches 1 (8 kernel chunks) |
| `survivors_count_kernel` | **K** | Sieve survivors: mod 2^6: 8, 2^8: 19, 2^10: 64, 2^12: 226, 2^14: 734, 2^16: 2114 |
| `minCounterexample_kernel` | **K** | A minimal counterexample is ≥ 2^17 and lies in one of 2114 classes mod 2^16 (3.23%) |
| `minCounterexample_mod16` | **K** | A minimal counterexample is ≡ 7, 11 or 15 (mod 16) |
| `no_nontrivial_cycle_970` | **K** | **No nontrivial cycle has ≤ 970 odd terms** |
| `verified_2_24` | N ⚠ | Every n < 2^24 = 16,777,216 reaches 1 |
| `survivors_count_native` | N ⚠ | Survivors mod 2^18: 7495, 2^20: 27328, 2^22: 93222 |
| `minCounterexample_native` | N ⚠ | A minimal counterexample is ≥ 2^24 and lies in one of 93222 classes mod 2^22 (2.22%) |
| `no_nontrivial_cycle_12275` | N ⚠ | **No nontrivial cycle has ≤ 12275 odd terms** |
| `no_nontrivial_cycle_barina` | N ⚠ + C | If all n < 2^71 converge (Barina 2025, published, not checked here), no nontrivial cycle has ≤ 30000 odd terms. The certificate actually holds much further (≥ 200000 in Python). |

## What fraction remains unresolved (sieve)
Survivor counts mod 2^k, k = 1..24 (k ≤ 16 kernel-proved at even k; 18, 20, 22 native; the rest computed in `scripts/explore.py`):
1, 1, 2, 3, 4, 8, 13, 19, 38, 64, 128, 226, 367, 734, 1295, 2114, 4228, 7495, 14990, 27328, 46611, 93222, 168807, 286581 (OEIS A076227).
At 2^24, 1.71% of residues remain. The count exactly doubles at "dead" levels k = 3, 6, 9, 11, 14, 17, 19, 22, where no class gets resolved.
The sieve can never reach 0% at a finite level, because the class 2^k − 1 always survives (a known fact, checked numerically, not yet in Lean).

## Honest scope / relation to the literature
- The cycle result is the classical min-element/product argument with computation, a weak form of
  Eliahou 1993 / Hercher 2023 (those bounds are far stronger and are awaiting audit on ccchallenge.org). It is
  NOT new mathematics. It is a fully machine-checked, sorry-free pipeline, parametric in the verification bound V.
- Böhm–Sontacchi is formalised elsewhere (ccchallenge), so it was not redone. The affine form `symIter_spec` covers
  the needed special case for the sieve.
- Dead ends and near-misses are logged in `dossier/inbox/cycles.md`.

## Red-team checklist status
T1: statements are about the actual map on ℕ, final statements are explicit. T2: `cycle_bounds` is generic in a, and 3 enters only via
`T = Tg 3` + numeric certificates (`Mutations.lean`). T3: positivity is used (`1 ≤ n` hypotheses, `iter_T_pos`). T4: only cycles
are addressed here; divergence is **not** addressed. T7: the trivial cycle is explicitly preserved (`trivial_cycle`, conclusion `n = 1 ∨ n = 2`).
T8: toolchain v4.33.1, `#print axioms` on all headline theorems (`AXIOMS_OUTPUT.txt`).

## Path / WIP
1. **Steiner 1-cycles / Simons 2-cycles**: needs the circuit equation a(2^{k+l} − 3^k) = 2^l − 1 (the odd-run lemma is easy
   with the `symIter` machinery), plus a linear-forms-in-logs bound as a named hypothesis and a continued-fraction search. Not started.
2. **Kernel-only bigger V**: the chunked checker scales linearly. 2^20 is feasible as ~64 chunks (~15 min of kernel time).
3. **Sieve to k = 24+ inside Lean** (native), and a lemma that 2^k − 1 always survives.
4. Audit Eliahou/Hercher formalisations on ccchallenge rather than strengthening `checkK` (literature-agent steer).
