module

-- SPDX-License-Identifier: MIT
public import CollatzLean

/-!
# NonVacuity — Concrete Witnesses Defeating Vacuous-Hypothesis Objections

Concrete instances showing the hypotheses of the headline theorems are satisfiable, including the
trivial cycle `1 → 2 → 1` (Bruckman test: no bound here may exclude it).
-/

namespace CollatzLean.NonVacuity


/-- Witness 1: Collatz descent certificate (`d=2, r=1, q=1 => T²(5) = 4 < 5`). -/
public theorem witness_descent_certificate :
    (3 : Int) ^ (oddCount T 2 1) < (2 : Int) ^ 2 ∧
    iter T 2 1 - 1 < ((2 : Int) ^ 2 - (3 : Int) ^ (oddCount T 2 1)) * 1 ∧
    iter T 2 ((2 : Int) ^ 2 * 1 + 1) = 4 := by
  exact ⟨by decide, by decide, by decide⟩

/-- Witness 2: Supercritical parity word `[T, T, F]` (`c = 5 ≥ 1`, `ρ = -5`). -/
public theorem witness_positivity_localization :
    let w := [true, true, false]
    (2 : Int) ^ w.length < (3 : Int) ^ wordOddCount w ∧
    wordIntercept w = 5 ∧
    (3 : Int) ^ wordOddCount w - (2 : Int) ^ w.length = 1 := by
  exact ⟨by decide, by decide, by decide⟩

/-- Witness 3: Subcritical positive fixed point `1 → 2 → 1` (`[T, F]`). -/
public theorem witness_subcritical_positive_cycle :
    let w := [true, false]
    (3 : Int) ^ wordOddCount w < (2 : Int) ^ w.length ∧
    wordIntercept w = 1 ∧
    iter T 2 1 = 1 := by
  exact ⟨by decide, by decide, by decide⟩

/-- Witness 14: Trivial 2-odd-step Collatz cycle `1 → 2 → 1 → 2 → 1` (`d = 4`, `o = 2`). -/
public theorem witness_collatz_two_odd_trivial_cycle :
    iter T 4 1 = 1 ∧ oddCount T 4 1 = 2 ∧ iter T 4 2 = 2 ∧ oddCount T 4 2 = 2 := by
  exact ⟨by decide, by decide, by decide, by decide⟩

/-- Witness 15: Odd-unit-lock Fine–Wilf sharpness on `w = [T, F]` vs `v = [T, F, T]`:
    distinct rational spines (`1` vs `-5`) agree on 3 bits (`2^3 | sep`), fail at `2^4` (`|w|+|v|-gcd = 4`). -/
public theorem witness_odd_unit_lock_fine_wilf :
    let w := [true, false]
    let v := [true, false, true]
    wordIntercept w * spineDenom v ≠ wordIntercept v * spineDenom w ∧
    (wordIntercept w * spineDenom v - wordIntercept v * spineDenom w) % ((2 : Int) ^ 3) = 0 ∧
    (wordIntercept w * spineDenom v - wordIntercept v * spineDenom w) % ((2 : Int) ^ 4) ≠ 0 := by
  exact ⟨by decide, by decide, by decide⟩

/-- Witness 16: Catalytic zero-workspace reversible cylinder evaluation at `d=2, q=1, r=1, acc=10, cat=999`. -/
public theorem witness_catalytic_cylinder :
    catCollatzStep 2 1 1 10 999 = (14, 999) := by
  decide

/-- Witness 17: Trivial 3-odd-step Collatz cycle `1 → 2 → 1 → 2 → 1 → 2 → 1` (`d = 6`, `o = 3`). -/
public theorem witness_collatz_three_odd_trivial_cycle :
    iter T 6 1 = 1 ∧ oddCount T 6 1 = 3 ∧ iter T 6 2 = 2 ∧ oddCount T 6 2 = 3 := by
  exact ⟨by decide, by decide, by decide, by decide⟩

/-- Witness 18: Sharp attainment of `collatz_intercept_upper_bound` on `w = [F, F, T, T]` (`c = 20 = 2^2 * (3^2 - 2^2)`). -/
public theorem witness_collatz_intercept_bound_sharp :
    let w := [false, false, true, true]
    wordIntercept w = 20 ∧
    (2 : Int) ^ (w.length - wordOddCount w) *
      ((3 : Int) ^ (wordOddCount w) - (2 : Int) ^ (wordOddCount w)) = 20 := by
  exact ⟨by decide, by decide⟩

/-- Witness 19: Chiral mod-3 phase-lock asymmetry & exact sign conjugacy on `x = 5` (`T(5)=8≡2`, `TMinus(5)=7≡1`, `T³(-5) = -TMinus³(5) = -5`). -/
public theorem witness_collatz_mod3_chiral_asymmetry :
    T 5 % 3 = 2 ∧ TMinus 5 % 3 = 1 ∧ iter T 3 (-5) = - iter TMinus 3 5 := by
  exact ⟨by decide, by decide, by decide⟩

/-- Witness 20: Trivial 4-odd-step Collatz cycle `1 ↔ 2` repeated 4 times (`d = 8`, `o = 4`). -/
public theorem witness_collatz_four_odd_trivial_cycle :
    iter T 8 1 = 1 ∧ oddCount T 8 1 = 4 ∧ iter T 8 2 = 2 ∧ oddCount T 8 2 = 4 := by
  exact ⟨by decide, by decide, by decide, by decide⟩

/-- Witness 21: Product identity on the trivial cycle `1 → 2 → 1` (`d = 2`): `2² · 1 = 3·1 + 1`. -/
public theorem witness_collatz_product_identity_trivial :
    iter T 2 1 = 1 ∧ (2 : Int) ^ 2 * oddOrbitProd 2 1 = oddOrbitLiftProd 2 1 := by
  exact ⟨by decide, by decide⟩

/-- Witness 22: the verification hypothesis `hver` is satisfiable (it holds for `B = 8`), and the
    descent theorem has content (`27` needs `j = 59` shortcut steps to fall below itself). -/
public theorem witness_collatz_verified_hypothesis_B8 :
    (∀ n : Int, 1 ≤ n → n ≤ 8 → ∃ k : Nat, iter T k n = 1) ∧
    iter T 58 27 ≥ 27 ∧ iter T 59 27 < 27 := by
  refine ⟨?_, by decide +kernel, by decide +kernel⟩
  intro n h1 h8
  have : n = 1 ∨ n = 2 ∨ n = 3 ∨ n = 4 ∨ n = 5 ∨ n = 6 ∨ n = 7 ∨ n = 8 := by omega
  rcases this with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact ⟨0, rfl⟩
  · exact ⟨1, by decide⟩
  · exact ⟨5, by decide⟩
  · exact ⟨2, by decide⟩
  · exact ⟨4, by decide⟩
  · exact ⟨6, by decide⟩
  · exact ⟨11, by decide⟩
  · exact ⟨3, by decide⟩

/-- Mutation map: the shortcut `5x+1` map (for regression tests only). -/
public def T5 (x : Int) : Int := if x % 2 == 0 then x / 2 else (5 * x + 1) / 2

public theorem witness_collatz_5x1_short_cycle :
    iter T5 7 13 = 13 ∧ oddCount T5 7 13 = 3 := by
  exact ⟨by decide, by decide⟩

end CollatzLean.NonVacuity
