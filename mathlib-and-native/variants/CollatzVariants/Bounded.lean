import Mathlib
import CollatzVariants.Cycles

/-!
# Kernel-checked sanity witnesses

* `C3_all_enter_known_cycles` : every integer `n` with `|n| ≤ 100` enters one of the
  five known 3x+1 cycles on `ℤ` (`0`, `1→4→2`, `-1→-2`, the `-5` cycle, the `-17` cycle)
  within 130 steps. (Positive half: no counterexample to Collatz up to 100 — trivial
  next to the 2^71 computer verification, but checked by the Lean kernel.)
* `C5_seven_escapes` : under 5x+1 the orbit of 7 exceeds `10^60` after 2000 steps
  (numerical evidence for the conjectured divergence of 7; divergence itself is OPEN).
-/

namespace CollatzVariants

open Function

/-- Union of the five known 3x+1 cycles on `ℤ`. -/
def knownCycles : List ℤ :=
  [0, 1, 4, 2, -1, -2, -5, -14, -7, -20, -10,
   -17, -50, -25, -74, -37, -110, -55, -164, -82, -41, -122, -61, -182, -91,
   -272, -136, -68, -34]

/-- `enters f n` : the orbit of `n` hits `knownCycles` within `f` steps. -/
def enters : ℕ → ℤ → Bool
  | 0, n => knownCycles.contains n
  | f + 1, n => knownCycles.contains n || enters f (C3 n)

theorem enters_sound : ∀ (f : ℕ) (n : ℤ), enters f n = true → ∃ k ≤ f, C3^[k] n ∈ knownCycles := by
  intro f
  induction f with
  | zero => intro n h; exact ⟨0, le_rfl, by simpa [enters] using h⟩
  | succ f ih =>
    intro n h
    simp only [enters, Bool.or_eq_true] at h
    rcases h with h | h
    · exact ⟨0, by omega, by simpa using h⟩
    · obtain ⟨k, hk, hk'⟩ := ih _ h
      exact ⟨k + 1, by omega, by rwa [iterate_succ_apply]⟩

theorem enters_all : (List.range 201).all (fun i => enters 130 ((i : ℤ) - 100)) = true := by
  decide +kernel

theorem C3_all_enter_known_cycles (n : ℤ) (hn : |n| ≤ 100) :
    ∃ k ≤ 130, C3^[k] n ∈ knownCycles := by
  apply enters_sound
  have h := List.all_eq_true.mp enters_all (n + 100).toNat
    (List.mem_range.mpr (by rw [abs_le] at hn; omega))
  have e : (((n + 100).toNat : ℕ) : ℤ) - 100 = n := by
    rw [abs_le] at hn; omega
  rw [e] at h; exact h

theorem C3_pos (m : ℤ) (hm : 0 < m) : 0 < C3 m := by
  unfold C3; split_ifs <;> omega

/-- Corollary: no positive integer `≤ 100` is a Collatz counterexample. -/
theorem collatz_le_100 (n : ℤ) (h1 : 1 ≤ n) (h2 : n ≤ 100) : ∃ k, C3^[k] n = 1 := by
  -- every positive orbit stays positive, so it enters {1,4,2}; then it hits 1
  have hpos : ∀ k, 0 < C3^[k] n := by
    intro k
    induction k with
    | zero => show 0 < n; omega
    | succ k ih =>
      rw [iterate_succ_apply']
      exact C3_pos _ ih
  obtain ⟨k, -, hk⟩ := C3_all_enter_known_cycles n (by rw [abs_le]; omega)
  have hp := hpos k
  have h3 : C3^[k] n = 1 ∨ C3^[k] n = 4 ∨ C3^[k] n = 2 := by
    simp only [knownCycles, List.mem_cons, List.not_mem_nil, or_false] at hk
    omega
  rcases h3 with h | h | h
  · exact ⟨k, h⟩
  · exact ⟨2 + k, by rw [iterate_add_apply, h]; decide⟩
  · exact ⟨1 + k, by rw [iterate_add_apply, h]; decide⟩

set_option maxRecDepth 100000 in
theorem C5_seven_escapes : 10 ^ 60 < C5^[2000] 7 := by decide +kernel

end CollatzVariants
