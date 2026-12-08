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

/-- 28. Positive `3n - 1` cycles do NOT obey the `3n + 1` `3·o` base-3 conservation law
    (refuted by `d = 3, x = 5`: `8 ≠ 3·2 + 2·3 = 12`). -/
public theorem adv_collatz_base3_3o_law_fails_for_3n_minus_1 :
    ¬ (∀ d : Nat, ∀ x : Int, 1 ≤ d → 0 < x → iter TMinus d x = x →
        orbitSumNat base3DigitSum TMinus d x =
          3 * oddCount TMinus d x + 2 * orbitSumNat base3OddPrefixes TMinus d x) := by
  intro hall
  have h := hall 3 5 (by decide) (by decide) (by decide)
  have hne : orbitSumNat base3DigitSum TMinus 3 5 ≠
      3 * oddCount TMinus 3 5 + 2 * orbitSumNat base3OddPrefixes TMinus 3 5 := by decide
  exact hne h

/-- 29. No positive Steiner 1-circuit with `o ≥ 2` odd steps can pass through `x = 1`. -/
public theorem adv_collatz_steiner_no_one_circuit_o_ge_2_at_1 :
    ¬ (∃ o d : Nat, 2 ≤ o ∧ o ≤ d ∧
        (∀ i : Nat, i < o → iter T i 1 % 2 ≠ 0) ∧
        (∀ i : Nat, o ≤ i → i < d → iter T i 1 % 2 = 0) ∧
        iter T d 1 = 1) := by
  intro ⟨o, d, ho2, hod, hodd, heven, hcyc⟩
  have ⟨_, _, _, hiff⟩ := collatz_steiner_one_circuit_lock o d 1 (by omega) hod (by decide) hodd heven hcyc
  have ⟨ho1, _⟩ := hiff.mp rfl
  omega

/-- 30. The negation involution `mirrorMod` is strictly necessary for the Modular-Mirror Barrier:
    the identity map fails at `M = 6` (`QuotEdge 1 6 true 1 2` holds, `QuotEdge (-1) 6 true 1 2` is false). -/
public theorem adv_collatz_modular_mirror_fails_without_negation :
    QuotEdge 1 6 true 1 2 ∧ ¬ QuotEdge (-1) 6 true 1 2 := by
  refine ⟨⟨by decide, by decide, by decide, by decide, 1, by decide, by decide, by decide⟩, ?_⟩
  rintro ⟨_, _, _, _, x, hx6, hxb, hTx⟩
  have hodd : x % 2 ≠ 0 := by unfold parityBit at hxb; simpa [bne] using hxb
  have hT : TShift (-1) x = (3 * x - 1) / 2 := by
    unfold TShift
    have hb : (x % 2 == 0) = false := by
      cases hbeq : (x % 2 == 0)
      · rfl
      · exfalso; exact hodd (beq_iff_eq.mp hbeq)
    simp [hb]; omega
  rw [hT] at hTx
  omega

/-- 31. Oddness of the scaling factor `k` cannot be dropped in `thm_collatz_tshift_scaling_homomorphism`:
    at `k = 2, c = 1, x = 1`, `TShift 2 2 = 1 ≠ 2 * TShift 1 1 = 4`. -/
public theorem adv_collatz_tshift_scaling_fails_even_k :
    ¬ (∀ k c x : Int, TShift (k * c) (k * x) = k * TShift c x) := by
  intro hall
  have h := hall 2 1 1
  have hne : TShift (2 * 1) (2 * 1) ≠ 2 * TShift 1 1 := by decide
  exact hne h

/-- 32. Formal sharpness refutation: the pure Eliahou ratio sandwich at `B = 2^71` CANNOT prove
    `o ≥ 72,057,431,992` (explicitly refuted by semiconvergent `(72,057,431,991, 114,208,327,604)`). -/
public theorem adv_collatz_barina_2pow71_sandwich_cannot_beat_72B :
    ¬ (∀ o d : Nat, 3 ^ o < 2 ^ d →
        2 ^ d * (2 ^ 71 + 1) ^ o ≤ (3 * 2 ^ 71 + 4) ^ o → 72057431992 ≤ o) := by
  intro hall
  have ⟨h1, h2⟩ := collatz_barina_2pow71_sandwich_sharpness_barrier
  have hge := hall 72057431991 114208327604 h1 (Nat.le_of_lt h2)
  exact absurd hge (by decide)

/-- 33. Symmetry cannot be dropped in 2-circuit half-period collapse: the asymmetric 2-circuit word
    `(1, 1, 2, 2)` does NOT have equal halves. -/
public theorem adv_collatz_two_circuit_asymmetric_no_half_match :
    twoCircuitWord 1 1 2 2 ≠
      (List.replicate 1 true ++ List.replicate 1 false) ++
      (List.replicate 1 true ++ List.replicate 1 false) := by
  decide

/-- 34. Coprimality `3 ∤ c` cannot be dropped for 3-adic cycle exclusion: `TShift 3` admits the
    positive cycle `{3, 6}` consisting entirely of multiples of 3. -/
public theorem adv_collatz_div3_exclusion_fails_when_3_div_c :
    ¬ (∀ c x : Int, ∀ d : Nat, c % 2 ≠ 0 → 1 ≤ d → 0 < x → iter (TShift c) d x = x → x % 3 ≠ 0) := by
  intro hall
  have h := hall 3 3 2 (by decide) (by decide) (by decide) (by decide)
  exact h (by decide)

/-- 35. Constructive disproof of `5x + 1` positive cycle uniqueness: `x = 13` lies on a distinct
    positive cycle of period `7` outside `{1, 2, 3, 4, 8}`. -/
public theorem adv_collatz_5x1_no_unique_positive_cycle :
    ¬ (∀ d : Nat, ∀ x : Int, 1 ≤ d → 0 < x → iter (TMul 5) d x = x →
        x = 1 ∨ x = 2 ∨ x = 3 ∨ x = 4 ∨ x = 8) := by
  intro hall
  have h := hall 7 13 (by decide) (by decide) (by decide)
  omega

/-- 36. Constructive disproof of `3x + 5` positive cycle uniqueness: `x = 1` (`d = 3`) and `x = 19`
    (`d = 5`) lie on primitive positive cycles outside the scaled trivial cycle `{5, 10}`. -/
public theorem adv_collatz_3x5_no_unique_positive_cycle :
    ¬ (∀ d : Nat, ∀ x : Int, 1 ≤ d → 0 < x → iter (TShift 5) d x = x → x = 5 ∨ x = 10) := by
  intro hall
  have h := hall 5 19 (by decide) (by decide) (by decide)
  omega

end CollatzLean.Adversarial
