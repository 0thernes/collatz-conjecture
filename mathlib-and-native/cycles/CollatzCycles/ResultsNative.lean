import CollatzCycles.Sieve
import CollatzCycles.Cycles

/-!
# Headline results — use `native_decide` (FLAGGED)

These additionally depend on `Lean.ofReduceBool` (trusting the Lean compiler).
See `Axioms.lean`.
-/

namespace Collatz

/-- ⚠ native_decide. All `1 ≤ n < 2^24 = 16777216` reach 1. -/
theorem verified_2_24 : VerifiedBelow (2 ^ 24) :=
  verifiedBelow_of_allBelow (fuel := 1000) (by native_decide)

/-- ⚠ native_decide. Survivor counts of the sieve for `k = 17..22`. -/
theorem survivors_count_native :
    (survivors 18).length = 7495 ∧ (survivors 20).length = 27328 ∧
    (survivors 22).length = 93222 := by
  refine ⟨?_, ?_, ?_⟩ <;> native_decide

/-- ⚠ native_decide. A minimal counterexample is `≥ 2^24` and lies in one of
93222 residue classes mod `2^22` (≈ 2.22%). -/
theorem minCounterexample_native {n : ℕ} (h : IsMinCounterexample n) :
    2 ^ 24 ≤ n ∧ n % 2 ^ 22 ∈ survivors 22 := by
  have h1 := minCounterexample_ge verified_2_24 h
  exact ⟨h1, minCounterexample_mod_survivor h (by omega)⟩

/-- ⚠ native_decide. Cycle certificates for `V = 2^24`, all `k ≤ 12275`. -/
theorem allK_2_24 : allK (2 ^ 24) 12275 = true :=
  allK_of_allKB _ _ (by native_decide)

/-- ⚠ native_decide. **No nontrivial `T`-cycle has at most 12275 odd terms.** -/
theorem no_nontrivial_cycle_12275 {n p : ℕ} (hn : 1 ≤ n) (hp : 1 ≤ p) (hcyc : T^[p] n = n)
    (hk : ((Finset.range p).filter (fun j => T^[j] n % 2 = 1)).card ≤ 12275) :
    n = 1 ∨ n = 2 :=
  no_nontrivial_cycle_le verified_2_24 allK_2_24 hn hp hcyc hk

/-- ⚠ native_decide. Certificates for `V = 2^71`, all `k ≤ 30000`. -/
theorem allK_2_71 : allK (2 ^ 71) 30000 = true :=
  allK_of_allKB _ _ (by native_decide)

/-- ⚠ native_decide; CONDITIONAL on Barina's computation (all `n < 2^71` converge,
published claim, NOT checked here). Then no nontrivial cycle has `≤ 30000` odd terms.
(Weaker than Eliahou/Hercher-style bounds; included as a parametric pipeline.) -/
theorem no_nontrivial_cycle_barina (hBarina : VerifiedBelow (2 ^ 71)) {n p : ℕ}
    (hn : 1 ≤ n) (hp : 1 ≤ p) (hcyc : T^[p] n = n)
    (hk : ((Finset.range p).filter (fun j => T^[j] n % 2 = 1)).card ≤ 30000) :
    n = 1 ∨ n = 2 :=
  no_nontrivial_cycle_le hBarina allK_2_71 hn hp hcyc hk

end Collatz
