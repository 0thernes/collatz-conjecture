module

-- SPDX-License-Identifier: MIT
public import CollatzLean

/-!
# Adversarial — Explicit Refutation of Weakened / False Variants

Deliberately false or overclaimed statements, PROVED false: dropping positivity (negative cycles
`-1, -5, -17`), changing the map (`3n-1`), or dropping nontriviality must break the claim.
-/

namespace CollatzLean.Adversarial

/-- 3. Single-step Collatz descent fails universally on positive integers (`T(3) = 5 ≥ 3`). -/
public theorem adv_collatz_no_universal_descent_d1 :
    ¬ (∀ x : Int, 0 < x → iter T 1 x < x) := by
  intro hall
  have h3 : iter T 1 3 < 3 := hall 3 (by decide)
  have hval : iter T 1 3 = 5 := by decide
  omega

/-- 4. Without `x > 0`, the Collatz no-nontrivial-cycle statement is FALSE (`x = -5`). -/
public theorem adv_collatz_positivity_required_for_no_nontrivial_cycles :
    ¬ (∀ x : Int, x ≠ 0 → x ≠ 1 → x ≠ 2 → iter T 3 x ≠ x) := by
  intro hall
  have h5 := hall (-5) (by decide) (by decide) (by decide)
  exact h5 (by decide)

/-- 5. Converse of positivity localization fails: `c(w) ≥ 3^o - 2^d` does NOT imply supercriticality. -/
public theorem adv_collatz_positivity_converse_false :
    ¬ (∀ w : List Bool,
      (3 : Int) ^ wordOddCount w - (2 : Int) ^ w.length ≤ wordIntercept w →
      (2 : Int) ^ w.length < (3 : Int) ^ wordOddCount w) := by
  intro hall
  have h := hall [true, false] (by decide)
  have hf : ¬ ((2 : Int) ^ ([true, false] : List Bool).length <
      (3 : Int) ^ wordOddCount [true, false]) := by decide
  exact hf h

/-- 16. No positive integer is a length-1 Collatz fixed point (`∃ x > 0, T(x) = x` is FALSE). -/
public theorem adv_collatz_no_d1_positive_fixed_point :
    ¬ (∃ x : Int, 0 < x ∧ iter T 1 x = x) := by
  intro ⟨x, hx, hfix⟩
  exact collatz_no_positive_cycle_d1 x hx hfix

/-- 17. No nontrivial positive integer `x ≥ 3` can lie on ANY 1-odd-step or 2-odd-step Collatz cycle. -/
public theorem adv_collatz_no_nontrivial_low_odd_cycle :
    ¬ (∃ d : Nat, ∃ x : Int, 1 ≤ d ∧ 3 ≤ x ∧ iter T d x = x ∧
        (oddCount T d x = 1 ∨ oddCount T d x = 2)) := by
  intro ⟨d, x, hd, hx, hcyc, hcases⟩
  rcases hcases with h1 | h2
  · have ⟨_, hx12⟩ := collatz_positive_cycle_one_odd d x hd (by omega) hcyc h1
    omega
  · have ⟨_, hx12⟩ := collatz_positive_cycle_two_odd d x hd (by omega) hcyc h2
    omega

/-- 19. No positive integer lies on ANY odd-period Collatz cycle through `d ≤ 7` (`d ∈ {1, 3, 5, 7}`). -/
public theorem adv_collatz_no_odd_period_le_7 :
    ¬ (∃ d : Nat, ∃ x : Int, 1 ≤ d ∧ d ≤ 7 ∧ d % 2 = 1 ∧ 0 < x ∧ iter T d x = x) := by
  intro ⟨d, x, hd1, hd7, hodd, hx, hcyc⟩
  exact collatz_no_positive_cycle_odd_le_7 d x hd1 hd7 hodd hx hcyc

/-- 20. Distinct periodic Collatz spines CANNOT match to 2-adic precision `|w| + |v| - gcd(|w|, |v|)`. -/
public theorem adv_collatz_distinct_spines_bounded_v2 :
    ¬ (∃ w v : List Bool, 1 ≤ w.length ∧ 1 ≤ v.length ∧
        wordIntercept w * spineDenom v ≠ wordIntercept v * spineDenom w ∧
        (wordIntercept w * spineDenom v - wordIntercept v * spineDenom w) %
          ((2 : Int) ^ (w.length + v.length - Nat.gcd w.length v.length)) = 0) := by
  intro ⟨w, v, hw, hv, hne, hdiv⟩
  exact collatz_fine_wilf_spine_ceiling w v hw hv hne hdiv

/-- 21. No nontrivial positive integer `x ≥ 3` can lie on ANY 3-odd-step Collatz cycle (all `d ≥ 1`). -/
public theorem adv_collatz_no_nontrivial_three_odd_cycle :
    ¬ (∃ d : Nat, ∃ x : Int, 1 ≤ d ∧ 3 ≤ x ∧ iter T d x = x ∧ oddCount T d x = 3) := by
  intro ⟨d, x, hd, hx, hcyc, ho⟩
  have ⟨_, hx12⟩ := collatz_positive_cycle_three_odd d x hd (by omega) hcyc ho
  omega

/-- 22. The universal affine intercept ceiling `2^(d - o) * (3^o - 2^o)` CANNOT be tightened to `<`
    even for nonempty words (`w = [F, F, T, T]` achieves exact equality `20 = 20`). -/
public theorem adv_collatz_intercept_bound_strict_false :
    ¬ (∀ w : List Bool, 1 ≤ w.length →
        wordIntercept w < (2 : Int) ^ (w.length - wordOddCount w) *
          ((3 : Int) ^ (wordOddCount w) - (2 : Int) ^ (wordOddCount w))) := by
  intro hall
  have h := hall [false, false, true, true] (by decide)
  have hne : ¬ (wordIntercept [false, false, true, true] <
      (2 : Int) ^ (([false, false, true, true] : List Bool).length -
        wordOddCount [false, false, true, true]) *
      ((3 : Int) ^ wordOddCount [false, false, true, true] -
        (2 : Int) ^ wordOddCount [false, false, true, true])) := by decide
  exact hne h

/-- 23. No nonzero multiple of 3 can EVER lie on ANY positive or negative Collatz cycle (`d ≥ 1`). -/
public theorem adv_collatz_no_mult3_nonzero_cycle :
    ¬ (∃ d : Nat, ∃ x : Int, 1 ≤ d ∧ x ≠ 0 ∧ x % 3 = 0 ∧ iter T d x = x) := by
  intro ⟨d, x, hd, hx, hdiv3, hcyc⟩
  exact collatz_cycle_no_div3 d x hd hx hcyc hdiv3

/-- 24. No nontrivial positive integer `x ≥ 3` can lie on ANY 4-odd-step Collatz cycle (all `d ≥ 1`). -/
public theorem adv_collatz_no_nontrivial_four_odd_cycle :
    ¬ (∃ d : Nat, ∃ x : Int, 1 ≤ d ∧ 3 ≤ x ∧ iter T d x = x ∧ oddCount T d x = 4) := by
  intro ⟨d, x, hd, hx, hcyc, ho⟩
  have ⟨_, hx12⟩ := collatz_positive_cycle_four_odd d x hd (by omega) hcyc ho
  omega

/-- 25. The nontriviality hypotheses `x ≠ 1, x ≠ 2` cannot be dropped: the trivial cycle has
    elements `≤ 2^18` (Bruckman test: the bound must not exclude `1 → 2 → 1`). -/
public theorem adv_collatz_cycle_bound_needs_nontrivial :
    ¬ (∀ d : Nat, ∀ x : Int, 1 ≤ d → 0 < x → iter T d x = x → ∀ i, 262144 < iter T i x) := by
  intro h
  have := h 2 1 (by omega) (by omega) (by decide) 0
  simp [iter] at this

/-- 26. Positivity cannot be dropped: `-1`, `-5`, `-17` lie on cycles of `T` with `1`, `2`, `7` odd
    steps (periods `1`, `3`, `11`), all far below `971`. -/
public theorem adv_collatz_odd_step_bound_needs_positivity :
    iter T 1 (-1) = -1 ∧ oddCount T 1 (-1) = 1 ∧
    iter T 3 (-5) = -5 ∧ oddCount T 3 (-5) = 2 ∧
    iter T 11 (-17) = -17 ∧ oddCount T 11 (-17) = 7 ∧
    ¬ (∀ d : Nat, ∀ x : Int, 1 ≤ d → x ≠ 0 → x ≠ 1 → x ≠ 2 → iter T d x = x →
        971 ≤ oddCount T d x) := by
  refine ⟨by decide, by decide, by decide, by decide, by decide, by decide, ?_⟩
  intro h
  have := h 1 (-1) (by omega) (by omega) (by omega) (by omega) (by decide)
  have h1 : oddCount T 1 (-1) = 1 := by decide
  omega

/-- 27. The multiplier/offset matter: the `3n-1` sibling has the positive cycle `5 → 7 → 10 → 5`
    with `2` odd steps, so no `ε`-blind argument can give the `T` odd-step bound. -/
public theorem adv_collatz_odd_step_bound_fails_3nminus1 :
    iter TMinus 3 5 = 5 ∧ oddCount TMinus 3 5 = 2 ∧
    ¬ (∀ d : Nat, ∀ x : Int, 1 ≤ d → 0 < x → x ≠ 1 → x ≠ 2 → iter TMinus d x = x →
        971 ≤ oddCount TMinus d x) := by
  refine ⟨by decide, by decide, ?_⟩
  intro h
  have := h 3 5 (by omega) (by omega) (by omega) (by omega) (by decide)
  have h1 : oddCount TMinus 3 5 = 2 := by decide
  omega

end CollatzLean.Adversarial
