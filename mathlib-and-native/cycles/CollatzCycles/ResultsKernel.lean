import CollatzCycles.Kernel.Verify17
import CollatzCycles.Kernel.Sieve16
import CollatzCycles.Kernel.Cycle970

/-!
# Headline results — KERNEL-CHECKED ONLY (no `native_decide`)

Axioms: only `propext`, `Classical.choice`, `Quot.sound` (see `Axioms.lean`).
-/

namespace Collatz

/-- A minimal counterexample (if one exists) is `≥ 2^17`, and its residue mod `2^16`
lies in one of only 2114 classes (≈ 3.23% of residues). -/
theorem minCounterexample_kernel {n : ℕ} (h : IsMinCounterexample n) :
    2 ^ 17 ≤ n ∧ n % 2 ^ 16 ∈ survivors 16 := by
  have h1 := minCounterexample_ge verified_2_17 h
  exact ⟨h1, minCounterexample_mod_survivor h (by omega)⟩

/-- Concrete mod-16 form: a minimal counterexample is `≡ 7, 11 or 15 (mod 16)`. -/
theorem minCounterexample_mod16 {n : ℕ} (h : IsMinCounterexample n) :
    n % 16 = 7 ∨ n % 16 = 11 ∨ n % 16 = 15 := by
  have h1 := minCounterexample_ge verified_2_17 h
  have := minCounterexample_mod_survivor (k := 4) h (by omega)
  rw [survivors_4] at this
  simpa using this

/-- **No nontrivial `T`-cycle has at most 970 odd terms** (kernel-checked). -/
theorem no_nontrivial_cycle_970 {n p : ℕ} (hn : 1 ≤ n) (hp : 1 ≤ p) (hcyc : T^[p] n = n)
    (hk : ((Finset.range p).filter (fun j => T^[j] n % 2 = 1)).card ≤ 970) :
    n = 1 ∨ n = 2 :=
  no_nontrivial_cycle_le verified_2_17 allK_2_17 hn hp hcyc hk

end Collatz
