import Mathlib

/-!
# Cycles of the bizarre cousins of 3x+1

* `C3`  : the classical Collatz map `n ↦ n/2` (even), `3n+1` (odd), on all of `ℤ`.
* `C3m` : the `3x-1` map, `n ↦ n/2` (even), `3n-1` (odd).
* `C5`  : the `5x+1` map, `n ↦ n/2` (even), `5n+1` (odd).

We prove the known cycles exist **and** have the exact stated minimal period.
All facts are checked by the Lean kernel (`decide`), no `native_decide`.
-/

namespace CollatzVariants

/-- Classical Collatz map on `ℤ`. -/
def C3 (n : ℤ) : ℤ := if n % 2 = 0 then n / 2 else 3 * n + 1
/-- The `3x - 1` map on `ℤ`. -/
def C3m (n : ℤ) : ℤ := if n % 2 = 0 then n / 2 else 3 * n - 1
/-- The `5x + 1` map on `ℤ`. -/
def C5 (n : ℤ) : ℤ := if n % 2 = 0 then n / 2 else 5 * n + 1

open Function

/-- A point with `f^[n] x = x` and no earlier return has minimal period exactly `n`. -/
theorem minimalPeriod_eq_of {α : Type*} {f : α → α} {x : α} {n : ℕ} (hn : 0 < n)
    (h : f^[n] x = x) (hmin : ∀ m < n, 0 < m → f^[m] x ≠ x) :
    minimalPeriod f x = n := by
  have hp : IsPeriodicPt f n x := h
  have hle := hp.minimalPeriod_le hn
  have hpos : 0 < minimalPeriod f x := hp.minimalPeriod_pos hn
  rcases lt_or_eq_of_le hle with hlt | heq
  · exact absurd (iterate_minimalPeriod (f := f) (x := x)) (hmin _ hlt hpos)
  · exact heq

/-! ## 3x+1 on negative integers -/

theorem C3_cycle_neg1 : C3^[2] (-1) = -1 := by decide
theorem C3_cycle_neg5 : C3^[5] (-5) = -5 := by decide
theorem C3_cycle_neg17 : C3^[18] (-17) = -17 := by decide
/-- The trivial positive cycle `1 → 4 → 2 → 1`. -/
theorem C3_cycle_1 : C3^[3] 1 = 1 := by decide
/-- `0` is a fixed point. -/
theorem C3_fixed_0 : C3 0 = 0 := by decide

theorem C3_period_neg1 : minimalPeriod C3 (-1) = 2 :=
  minimalPeriod_eq_of (by norm_num) C3_cycle_neg1 (by decide)
theorem C3_period_neg5 : minimalPeriod C3 (-5) = 5 :=
  minimalPeriod_eq_of (by norm_num) C3_cycle_neg5 (by decide)
theorem C3_period_neg17 : minimalPeriod C3 (-17) = 18 :=
  minimalPeriod_eq_of (by norm_num) C3_cycle_neg17 (by decide)
theorem C3_period_1 : minimalPeriod C3 1 = 3 :=
  minimalPeriod_eq_of (by norm_num) C3_cycle_1 (by decide)

/-- The explicit `-17` cycle, all 18 elements. -/
theorem C3_orbit_neg17 :
    (List.range 18).map (fun k => C3^[k] (-17)) =
      [-17, -50, -25, -74, -37, -110, -55, -164, -82, -41, -122, -61, -182, -91,
       -272, -136, -68, -34] := by decide

theorem C3_orbit_neg5 :
    (List.range 5).map (fun k => C3^[k] (-5)) = [-5, -14, -7, -20, -10] := by decide

/-- The three negative cycles are pairwise disjoint (smallest-magnitude elements
`-1`, `-5`, `-17` are distinct representatives, and the orbits share no element). -/
theorem C3_neg_cycles_disjoint :
    (∀ i < 2, ∀ j < 5, C3^[i] (-1) ≠ C3^[j] (-5)) ∧
    (∀ i < 2, ∀ j < 18, C3^[i] (-1) ≠ C3^[j] (-17)) ∧
    (∀ i < 5, ∀ j < 18, C3^[i] (-5) ≠ C3^[j] (-17)) := by decide

/-! ## Conjugacy: 3x+1 on negatives is 3x-1 on positives -/

theorem C3_neg (n : ℤ) : C3 (-n) = - C3m n := by
  unfold C3 C3m
  have hpar : (-n) % 2 = 0 ↔ n % 2 = 0 := by
    constructor <;> intro h <;> omega
  by_cases h : n % 2 = 0
  · have h' : (-n) % 2 = 0 := hpar.mpr h
    rw [if_pos h', if_pos h]
    omega
  · have h' : ¬ (-n) % 2 = 0 := fun h'' => h (hpar.mp h'')
    rw [if_neg h', if_neg h]
    ring

/-- `x ↦ -x` semiconjugates `C3m` to `C3`. -/
theorem semiconj_neg : Semiconj (fun n : ℤ => -n) C3m C3 := fun n => (C3_neg n).symm

theorem C3_iterate_neg (k : ℕ) (n : ℤ) : C3^[k] (-n) = - C3m^[k] n := by
  induction k generalizing n with
  | zero => rfl
  | succ k ih => rw [iterate_succ_apply, iterate_succ_apply, C3_neg, ih]

/-! ## 3x-1 cycles (obtained both directly and via the conjugacy) -/

theorem C3m_cycle_1 : C3m^[2] 1 = 1 := by decide
theorem C3m_cycle_5 : C3m^[5] 5 = 5 := by decide
theorem C3m_cycle_17 : C3m^[18] 17 = 17 := by
  have := C3_iterate_neg 18 17
  rw [C3_cycle_neg17] at this
  omega

theorem C3m_period_1 : minimalPeriod C3m 1 = 2 :=
  minimalPeriod_eq_of (by norm_num) C3m_cycle_1 (by decide)
theorem C3m_period_5 : minimalPeriod C3m 5 = 5 :=
  minimalPeriod_eq_of (by norm_num) C3m_cycle_5 (by decide)
theorem C3m_period_17 : minimalPeriod C3m 17 = 18 :=
  minimalPeriod_eq_of (by norm_num) C3m_cycle_17 (by decide)

/-! ## 5x+1 cycles -/

theorem C5_cycle_1 : C5^[7] 1 = 1 := by decide
theorem C5_cycle_13 : C5^[10] 13 = 13 := by decide
theorem C5_cycle_17 : C5^[10] 17 = 17 := by decide

theorem C5_period_1 : minimalPeriod C5 1 = 7 :=
  minimalPeriod_eq_of (by norm_num) C5_cycle_1 (by decide)
theorem C5_period_13 : minimalPeriod C5 13 = 10 :=
  minimalPeriod_eq_of (by norm_num) C5_cycle_13 (by decide)
theorem C5_period_17 : minimalPeriod C5 17 = 10 :=
  minimalPeriod_eq_of (by norm_num) C5_cycle_17 (by decide)

theorem C5_orbit_1 :
    (List.range 7).map (fun k => C5^[k] 1) = [1, 6, 3, 16, 8, 4, 2] := by decide
theorem C5_orbit_13 :
    (List.range 10).map (fun k => C5^[k] 13) =
      [13, 66, 33, 166, 83, 416, 208, 104, 52, 26] := by decide
theorem C5_orbit_17 :
    (List.range 10).map (fun k => C5^[k] 17) =
      [17, 86, 43, 216, 108, 54, 27, 136, 68, 34] := by decide

/-- The three 5x+1 cycles are distinct (pairwise disjoint orbits). -/
theorem C5_cycles_disjoint :
    (∀ i < 7, ∀ j < 10, C5^[i] 1 ≠ C5^[j] 13) ∧
    (∀ i < 7, ∀ j < 10, C5^[i] 1 ≠ C5^[j] 17) ∧
    (∀ i < 10, ∀ j < 10, C5^[i] 13 ≠ C5^[j] 17) := by decide

end CollatzVariants
