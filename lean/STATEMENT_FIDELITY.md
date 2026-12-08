<!-- SPDX-License-Identifier: CC-BY-4.0 -->
# STATEMENT_FIDELITY — what each headline theorem says

Every entry (74 headline theorems) is the exact Lean statement from `lean/Challenge.lean` (`:= sorry` there is the comparator
statement-only pattern; the proofs are in `lean/Solution.lean` via `lean/CollatzLean/*.lean`).
`T` is the shortcut map `T x = x/2` (even) or `(3x+1)/2` (odd) on `Int`; `iter T d x` is `T^d x`;
`oddCount T d x` counts odd steps among the first `d`; `TMinus` is the `3n−1` sibling map.

**Conditional** theorems carry a hypothesis `hver` (all `1 ≤ n ≤ B` reach 1). `hver` for `B = 2^71` is a *published computation* (Barina 2025), **not proved in this repository**.
**Nothing here proves the Collatz Conjecture; it remains OPEN.**

| # | Theorem | Kind |
|---|---|---|
| 1 | `thm_collatz_cylinder_affine_law` | unconditional |
| 2 | `thm_collatz_exact_intercept_law` | unconditional |
| 3 | `thm_terras_parity_word_bijection` | unconditional |
| 4 | `thm_collatz_descent_certificate_sound` | unconditional |
| 5 | `thm_collatz_no_finite_subcritical_cover` | unconditional |
| 6 | `thm_collatz_spine_ladder_identity` | unconditional |
| 7 | `thm_collatz_positivity_localization` | unconditional |
| 8 | `thm_collatz_epsilon_invariance_barrier` | unconditional |
| 9 | `thm_collatz_cycle_equation` | unconditional |
| 10 | `thm_collatz_parity_word_append` | unconditional |
| 11 | `thm_collatz_negative_cycles` | unconditional |
| 12 | `thm_collatz_zero_fixed_point` | unconditional |
| 13 | `thm_collatz_intercept_nonneg` | unconditional |
| 14 | `thm_collatz_parity_word_length` | unconditional |
| 15 | `thm_collatz_positive_cycle_has_odd_step` | unconditional |
| 16 | `thm_collatz_positive_cycle_intercept_pos` | unconditional |
| 17 | `thm_collatz_positive_cycle_subcritical` | unconditional |
| 18 | `thm_collatz_no_positive_cycle_d1` | unconditional |
| 19 | `thm_collatz_positive_cycle_one_odd` | unconditional |
| 20 | `thm_collatz_positive_cycle_two_odd` | unconditional |
| 21 | `thm_collatz_2adic_isometry` | unconditional |
| 22 | `thm_collatz_periodic_spine_congruence` | unconditional |
| 23 | `thm_collatz_odd_unit_lock_valuation_isometry` | unconditional |
| 24 | `thm_collatz_fine_wilf_spine_ceiling` | unconditional |
| 25 | `thm_collatz_trivial_cycle_orbit` | unconditional |
| 26 | `thm_collatz_no_nontrivial_positive_cycle_le_7` | unconditional |
| 27 | `thm_collatz_no_positive_cycle_odd_le_7` | unconditional |
| 28 | `thm_collatz_catalytic_reversible_cylinder` | unconditional |
| 29 | `thm_collatz_positive_cycle_three_odd` | unconditional |
| 30 | `thm_collatz_intercept_upper_bound` | unconditional |
| 31 | `thm_collatz_cycle_amplitude_ceiling` | unconditional |
| 32 | `thm_collatz_sign_conjugacy` | unconditional |
| 33 | `thm_collatz_mod3_chiral_asymmetry` | unconditional |
| 34 | `thm_collatz_intercept_not_div3` | unconditional |
| 35 | `thm_collatz_cycle_no_div3` | unconditional |
| 36 | `thm_collatz_positive_cycle_four_odd` | unconditional |
| 37 | `thm_collatz_cycle_product_identity` | unconditional |
| 38 | `thm_collatz_cycle_ratio_sandwich` | unconditional |
| 39 | `thm_collatz_descent_verified_le_2pow18` | unconditional |
| 40 | `thm_collatz_nontrivial_cycle_elements_gt_2pow18` | unconditional |
| 41 | `thm_collatz_nontrivial_cycle_odd_steps_ge_971` | unconditional |
| 42 | `thm_collatz_nontrivial_cycle_elements_gt_of_verified` | conditional (`hver`) |
| 43 | `thm_collatz_cycle_sandwich_of_verified` | conditional (`hver`) |
| 44 | `thm_collatz_base3_halving_carry_law` | unconditional |
| 45 | `thm_collatz_base3_telescoping_law` | unconditional |
| 46 | `thm_collatz_cycle_base3_conservation` | unconditional |
| 47 | `thm_collatz_minus_cycle_base3_conservation` | unconditional |
| 48 | `thm_collatz_steiner_one_circuit_lock` | unconditional |
| 49 | `thm_collatz_tshift_negation_conjugacy` | unconditional |
| 50 | `thm_collatz_tshift_scaling_homomorphism` | unconditional |
| 51 | `thm_collatz_modular_mirror_barrier` | unconditional |
| 52 | `thm_collatz_quotient_walk_mirror_barrier` | unconditional |
| 53 | `thm_collatz_bernoulli_nat_bounds` | unconditional |
| 54 | `thm_collatz_unimodular_convergent_elimination` | unconditional |
| 55 | `thm_collatz_bracket_convergent_tower_k24` | unconditional |
| 56 | `thm_collatz_eliahou_1993_conditional_bound` | conditional (`hver`) |
| 57 | `thm_collatz_barina_2pow71_cycle_bound` | conditional (`hver`) |
| 58 | `thm_collatz_barina_2pow71_sandwich_sharpness_barrier` | unconditional |
| 59 | `thm_collatz_future_2pow72_phase_transition` | conditional (`hver`) |
| 60 | `thm_collatz_unconditional_one_circuit_ge_890B` | unconditional |
| 61 | `thm_collatz_two_circuit_diophantine_equation` | unconditional |
| 62 | `thm_collatz_two_circuit_symmetric_collapse` | unconditional |
| 63 | `thm_collatz_syracuse_preserves_odd_pos` | unconditional |
| 64 | `thm_collatz_syracuse_exact_shortcut_conjugacy` | unconditional |
| 65 | `thm_collatz_syracuse_k_step_cocycle_law` | unconditional |
| 66 | `thm_collatz_tshift_div3_collapse_obstruction` | unconditional |
| 67 | `thm_collatz_qmul_universal_q_adic_exclusion` | unconditional |
| 68 | `thm_collatz_generalized_chiral_countermodel_atlas` | unconditional |
| 69 | `thm_collatz_nontrivial_cycle_odd_steps_ge_971_cf` | unconditional |
| 70 | `thm_collatz_nontrivial_cycle_odd_steps_ge_of_barina` | conditional (`hver`) |
| 71 | `thm_collatz_nontrivial_cycle_bound_of_verified_2pow40` | conditional (`hver`) |
| 72 | `thm_collatz_nontrivial_cycle_bound_of_verified_2pow60` | conditional (`hver`) |
| 73 | `thm_cf_window_71` | unconditional |
| 74 | `thm_cf_best_upper_approx` | unconditional |

## Statements

### 1. `thm_collatz_cylinder_affine_law`

```lean
theorem thm_collatz_cylinder_affine_law (d : Nat) (q r : Int) :
    iter T d ((2 : Int) ^ d * q + r) =
      (3 : Int) ^ (oddCount T d r) * q + iter T d r
```

### 2. `thm_collatz_exact_intercept_law`

```lean
theorem thm_collatz_exact_intercept_law (d : Nat) (x : Int) :
    (2 : Int) ^ d * iter T d x =
      (3 : Int) ^ (oddCount T d x) * x + wordIntercept (parityWord T d x)
```

### 3. `thm_terras_parity_word_bijection`

```lean
theorem thm_terras_parity_word_bijection (d : Nat) :
    (∀ x y : Int, 0 ≤ x → x < (2 : Int) ^ d → 0 ≤ y → y < (2 : Int) ^ d →
      parityWord T d x = parityWord T d y → x = y) ∧
    (∀ w : List Bool, w.length = d →
      ∃ r : Int, 0 ≤ r ∧ r < (2 : Int) ^ d ∧ parityWord T d r = w)
```

### 4. `thm_collatz_descent_certificate_sound`

```lean
theorem thm_collatz_descent_certificate_sound (d : Nat) (q r : Int)
    (hsub : (3 : Int) ^ (oddCount T d r) < (2 : Int) ^ d)
    (hq : iter T d r - r < ((2 : Int) ^ d - (3 : Int) ^ (oddCount T d r)) * q) :
    iter T d ((2 : Int) ^ d * q + r) < (2 : Int) ^ d * q + r
```

### 5. `thm_collatz_no_finite_subcritical_cover`

```lean
theorem thm_collatz_no_finite_subcritical_cover (d : Nat) :
    iter T d (-1) = -1 ∧
    oddCount T d (-1) = d ∧
    (2 : Int) ^ d ≤ (3 : Int) ^ (oddCount T d (-1))
```

### 6. `thm_collatz_spine_ladder_identity`

```lean
theorem thm_collatz_spine_ladder_identity (d : Nat) (x : Int) :
    let o := oddCount T d x
    let c := wordIntercept (parityWord T d x)
    (2 : Int) ^ d * (((2 : Int) ^ d - (3 : Int) ^ o) * iter T d x - c) =
      (3 : Int) ^ o * (((2 : Int) ^ d - (3 : Int) ^ o) * x - c)
```

### 7. `thm_collatz_positivity_localization`

```lean
theorem thm_collatz_positivity_localization (w : List Bool)
    (hsuper : (2 : Int) ^ w.length < (3 : Int) ^ wordOddCount w) :
    (3 : Int) ^ wordOddCount w - (2 : Int) ^ w.length ≤ wordIntercept w
```

### 8. `thm_collatz_epsilon_invariance_barrier`

```lean
theorem thm_collatz_epsilon_invariance_barrier :
    (∀ d : Nat,
      (∀ x y : Int, 0 ≤ x → x < (2 : Int) ^ d → 0 ≤ y → y < (2 : Int) ^ d →
        parityWord TMinus d x = parityWord TMinus d y → x = y) ∧
      (∀ w : List Bool, w.length = d →
        ∃ r : Int, 0 ≤ r ∧ r < (2 : Int) ^ d ∧ parityWord TMinus d r = w)) ∧
    (iter TMinus 3 5 = 5 ∧ (2 : Int) ^ 3 < (3 : Int) ^ (oddCount TMinus 3 5)) ∧
    (iter TMinus 11 17 = 17 ∧ (2 : Int) ^ 11 < (3 : Int) ^ (oddCount TMinus 11 17))
```

### 9. `thm_collatz_cycle_equation`

```lean
theorem thm_collatz_cycle_equation (d : Nat) (x : Int) (hcyc : iter T d x = x) :
    ((2 : Int) ^ d - (3 : Int) ^ (oddCount T d x)) * x = wordIntercept (parityWord T d x)
```

### 10. `thm_collatz_parity_word_append`

```lean
theorem thm_collatz_parity_word_append (f : Int → Int) (d1 d2 : Nat) (x : Int) :
    parityWord f (d1 + d2) x = parityWord f d1 x ++ parityWord f d2 (iter f d1 x)
```

### 11. `thm_collatz_negative_cycles`

```lean
theorem thm_collatz_negative_cycles :
    (iter T 3 (-5) = -5 ∧ (2 : Int) ^ 3 < (3 : Int) ^ (oddCount T 3 (-5))) ∧
    (iter T 11 (-17) = -17 ∧ (2 : Int) ^ 11 < (3 : Int) ^ (oddCount T 11 (-17)))
```

### 12. `thm_collatz_zero_fixed_point`

```lean
theorem thm_collatz_zero_fixed_point (d : Nat) :
    iter T d 0 = 0 ∧ oddCount T d 0 = 0
```

### 13. `thm_collatz_intercept_nonneg`

```lean
theorem thm_collatz_intercept_nonneg (w : List Bool) :
    0 ≤ wordIntercept w
```

### 14. `thm_collatz_parity_word_length`

```lean
theorem thm_collatz_parity_word_length (f : Int → Int) (d : Nat) (x : Int) :
    (parityWord f d x).length = d
```

### 15. `thm_collatz_positive_cycle_has_odd_step`

```lean
theorem thm_collatz_positive_cycle_has_odd_step (d : Nat) (x : Int)
    (hd : 1 ≤ d) (hx : 0 < x) (hcyc : iter T d x = x) :
    1 ≤ oddCount T d x
```

### 16. `thm_collatz_positive_cycle_intercept_pos`

```lean
theorem thm_collatz_positive_cycle_intercept_pos (d : Nat) (x : Int)
    (hd : 1 ≤ d) (hx : 0 < x) (hcyc : iter T d x = x) :
    0 < wordIntercept (parityWord T d x)
```

### 17. `thm_collatz_positive_cycle_subcritical`

```lean
theorem thm_collatz_positive_cycle_subcritical (d : Nat) (x : Int)
    (hd : 1 ≤ d) (hx : 0 < x) (hcyc : iter T d x = x) :
    (3 : Int) ^ (oddCount T d x) < (2 : Int) ^ d ∧
    (2 : Int) ^ d - (3 : Int) ^ (oddCount T d x) ≤ wordIntercept (parityWord T d x)
```

### 18. `thm_collatz_no_positive_cycle_d1`

```lean
theorem thm_collatz_no_positive_cycle_d1 (x : Int) (hx : 0 < x) :
    iter T 1 x ≠ x
```

### 19. `thm_collatz_positive_cycle_one_odd`

```lean
theorem thm_collatz_positive_cycle_one_odd (d : Nat) (x : Int)
    (hd : 1 ≤ d) (hx : 0 < x) (hcyc : iter T d x = x) (ho : oddCount T d x = 1) :
    d = 2 ∧ (x = 1 ∨ x = 2)
```

### 20. `thm_collatz_positive_cycle_two_odd`

```lean
theorem thm_collatz_positive_cycle_two_odd (d : Nat) (x : Int)
    (hd : 1 ≤ d) (hx : 0 < x) (hcyc : iter T d x = x) (ho : oddCount T d x = 2) :
    d = 4 ∧ (x = 1 ∨ x = 2)
```

### 21. `thm_collatz_2adic_isometry`

```lean
theorem thm_collatz_2adic_isometry (d : Nat) (x y : Int) :
    parityWord T d x = parityWord T d y ↔ (x - y) % ((2 : Int) ^ d) = 0
```

### 22. `thm_collatz_periodic_spine_congruence`

```lean
theorem thm_collatz_periodic_spine_congruence (w : List Bool) (k : Nat) (x : Int)
    (hw : 1 ≤ w.length) :
    (spineDenom w * x - wordIntercept w) % ((2 : Int) ^ k) = 0 ↔
      parityWord T k x = periodicPrefix w k
```

### 23. `thm_collatz_odd_unit_lock_valuation_isometry`

```lean
theorem thm_collatz_odd_unit_lock_valuation_isometry (w v : List Bool) (k : Nat)
    (hw : 1 ≤ w.length) (hv : 1 ≤ v.length) :
    (wordIntercept w * spineDenom v - wordIntercept v * spineDenom w) % ((2 : Int) ^ k) = 0 ↔
      periodicPrefix w k = periodicPrefix v k
```

### 24. `thm_collatz_fine_wilf_spine_ceiling`

```lean
theorem thm_collatz_fine_wilf_spine_ceiling (w v : List Bool)
    (hw : 1 ≤ w.length) (hv : 1 ≤ v.length)
    (hne : wordIntercept w * spineDenom v ≠ wordIntercept v * spineDenom w) :
    (wordIntercept w * spineDenom v - wordIntercept v * spineDenom w) %
      ((2 : Int) ^ (w.length + v.length - Nat.gcd w.length v.length)) ≠ 0
```

### 25. `thm_collatz_trivial_cycle_orbit`

```lean
theorem thm_collatz_trivial_cycle_orbit (k : Nat) :
    iter T (2 * k) 1 = 1 ∧ iter T (2 * k + 1) 1 = 2 ∧
    iter T (2 * k) 2 = 2 ∧ iter T (2 * k + 1) 2 = 1
```

### 26. `thm_collatz_no_nontrivial_positive_cycle_le_7`

```lean
theorem thm_collatz_no_nontrivial_positive_cycle_le_7 (d : Nat) (x : Int)
    (hd1 : 1 ≤ d) (hd7 : d ≤ 7) (hx : 0 < x) (hcyc : iter T d x = x) :
    x = 1 ∨ x = 2
```

### 27. `thm_collatz_no_positive_cycle_odd_le_7`

```lean
theorem thm_collatz_no_positive_cycle_odd_le_7 (d : Nat) (x : Int)
    (hd1 : 1 ≤ d) (hd7 : d ≤ 7) (hodd : d % 2 = 1) (hx : 0 < x) :
    iter T d x ≠ x
```

### 28. `thm_collatz_catalytic_reversible_cylinder`

```lean
theorem thm_collatz_catalytic_reversible_cylinder (d : Nat) (q r acc cat : Int) :
    catCollatzStep d q r acc cat = (acc + iter T d ((2 : Int) ^ d * q + r), cat)
```

### 29. `thm_collatz_positive_cycle_three_odd`

```lean
theorem thm_collatz_positive_cycle_three_odd (d : Nat) (x : Int)
    (hd : 1 ≤ d) (hx : 0 < x) (hcyc : iter T d x = x) (ho : oddCount T d x = 3) :
    d = 6 ∧ (x = 1 ∨ x = 2)
```

### 30. `thm_collatz_intercept_upper_bound`

```lean
theorem thm_collatz_intercept_upper_bound (w : List Bool) :
    wordIntercept w ≤ (2 : Int) ^ (w.length - wordOddCount w) *
      ((3 : Int) ^ (wordOddCount w) - (2 : Int) ^ (wordOddCount w))
```

### 31. `thm_collatz_cycle_amplitude_ceiling`

```lean
theorem thm_collatz_cycle_amplitude_ceiling (d : Nat) (x : Int)
    (hd : 1 ≤ d) (hx : 0 < x) (hcyc : iter T d x = x) :
    let o := oddCount T d x
    ((2 : Int) ^ d - (3 : Int) ^ o) * x ≤
      (2 : Int) ^ (d - o) * ((3 : Int) ^ o - (2 : Int) ^ o)
```

### 32. `thm_collatz_sign_conjugacy`

```lean
theorem thm_collatz_sign_conjugacy (d : Nat) (x : Int) :
    iter T d (-x) = - iter TMinus d x ∧ oddCount T d (-x) = oddCount TMinus d x
```

### 33. `thm_collatz_mod3_chiral_asymmetry`

```lean
theorem thm_collatz_mod3_chiral_asymmetry (x : Int) (hodd : x % 2 ≠ 0) :
    T x % 3 = 2 ∧ TMinus x % 3 = 1
```

### 34. `thm_collatz_intercept_not_div3`

```lean
theorem thm_collatz_intercept_not_div3 (w : List Bool) (ho : 1 ≤ wordOddCount w) :
    wordIntercept w % 3 ≠ 0
```

### 35. `thm_collatz_cycle_no_div3`

```lean
theorem thm_collatz_cycle_no_div3 (d : Nat) (x : Int)
    (hd : 1 ≤ d) (hx : x ≠ 0) (hcyc : iter T d x = x) :
    x % 3 ≠ 0
```

### 36. `thm_collatz_positive_cycle_four_odd`

```lean
theorem thm_collatz_positive_cycle_four_odd (d : Nat) (x : Int)
    (hd : 1 ≤ d) (hx : 0 < x) (hcyc : iter T d x = x) (ho : oddCount T d x = 4) :
    d = 8 ∧ (x = 1 ∨ x = 2)
```

### 37. `thm_collatz_cycle_product_identity`

```lean
theorem thm_collatz_cycle_product_identity (d : Nat) (x : Int)
    (hx : 0 < x) (hcyc : iter T d x = x) :
    (2 : Int) ^ d * oddOrbitProd d x = oddOrbitLiftProd d x
```

### 38. `thm_collatz_cycle_ratio_sandwich`

```lean
theorem thm_collatz_cycle_ratio_sandwich (d : Nat) (x L : Int)
    (hd : 1 ≤ d) (hx : 0 < x) (hL : 1 ≤ L) (hcyc : iter T d x = x)
    (hodd : ∀ i, i < d → parityBit (iter T i x) = true → L ≤ iter T i x) :
    (3 : Int) ^ (oddCount T d x) < (2 : Int) ^ d ∧
    (2 : Int) ^ d * L ^ (oddCount T d x) ≤ (3 * L + 1) ^ (oddCount T d x)
```

### 39. `thm_collatz_descent_verified_le_2pow18`

```lean
theorem thm_collatz_descent_verified_le_2pow18 (n : Int) (h3 : 3 ≤ n) (hn : n ≤ 262144) :
    ∃ j, 1 ≤ j ∧ iter T j n < n
```

### 40. `thm_collatz_nontrivial_cycle_elements_gt_2pow18`

```lean
theorem thm_collatz_nontrivial_cycle_elements_gt_2pow18 (d : Nat) (x : Int)
    (hd : 1 ≤ d) (hx : 0 < x) (hcyc : iter T d x = x) (h1 : x ≠ 1) (h2 : x ≠ 2) :
    ∀ i, 262144 < iter T i x
```

### 41. `thm_collatz_nontrivial_cycle_odd_steps_ge_971`

```lean
theorem thm_collatz_nontrivial_cycle_odd_steps_ge_971 (d : Nat) (x : Int)
    (hd : 1 ≤ d) (hx : 0 < x) (hcyc : iter T d x = x) (h1 : x ≠ 1) (h2 : x ≠ 2) :
    971 ≤ oddCount T d x ∧ 1539 ≤ d
```

### 42. `thm_collatz_nontrivial_cycle_elements_gt_of_verified`

```lean
theorem thm_collatz_nontrivial_cycle_elements_gt_of_verified (B : Int)
    (hver : ∀ n : Int, 1 ≤ n → n ≤ B → ∃ k : Nat, iter T k n = 1)
    (d : Nat) (x : Int) (hd : 1 ≤ d) (hx : 0 < x) (hcyc : iter T d x = x)
    (h1 : x ≠ 1) (h2 : x ≠ 2) :
    ∀ i, B < iter T i x
```

### 43. `thm_collatz_cycle_sandwich_of_verified`

```lean
theorem thm_collatz_cycle_sandwich_of_verified (B : Int) (hB : 0 ≤ B)
    (hver : ∀ n : Int, 1 ≤ n → n ≤ B → ∃ k : Nat, iter T k n = 1)
    (d : Nat) (x : Int) (hd : 1 ≤ d) (hx : 0 < x) (hcyc : iter T d x = x)
    (h1 : x ≠ 1) (h2 : x ≠ 2) :
    (3 : Int) ^ (oddCount T d x) < (2 : Int) ^ d ∧
    (2 : Int) ^ d * (B + 1) ^ (oddCount T d x) ≤ (3 * B + 4) ^ (oddCount T d x)
```

### 44. `thm_collatz_base3_halving_carry_law`

```lean
theorem thm_collatz_base3_halving_carry_law (m : Nat) :
    2 * base3DigitSum (m / 2) + m % 2 = base3DigitSum m + 2 * base3OddPrefixes m
```

### 45. `thm_collatz_base3_telescoping_law`

```lean
theorem thm_collatz_base3_telescoping_law (d : Nat) (x : Int) (hx : 0 ≤ x) :
    orbitSumNat base3DigitSum T d x + 2 * base3DigitSum (iter T d x).toNat =
      2 * base3DigitSum x.toNat + 3 * oddCount T d x +
        2 * orbitSumNat base3OddPrefixes T d x
```

### 46. `thm_collatz_cycle_base3_conservation`

```lean
theorem thm_collatz_cycle_base3_conservation (d : Nat) (x : Int)
    (hx : 0 ≤ x) (hcyc : iter T d x = x) :
    orbitSumNat base3DigitSum T d x =
      3 * oddCount T d x + 2 * orbitSumNat base3OddPrefixes T d x
```

### 47. `thm_collatz_minus_cycle_base3_conservation`

```lean
theorem thm_collatz_minus_cycle_base3_conservation (d : Nat) (x : Int)
    (hd : 1 ≤ d) (hx : 0 < x) (hcyc : iter TMinus d x = x) :
    orbitSumNat base3DigitSum TMinus d x =
      oddCount TMinus d x + 2 * orbitSumNat base3OddPrefixes TMinus d x
```

### 48. `thm_collatz_steiner_one_circuit_lock`

```lean
theorem thm_collatz_steiner_one_circuit_lock (o d : Nat) (x : Int)
    (ho : 1 ≤ o) (hod : o ≤ d) (hx : 0 < x)
    (hodd : ∀ i : Nat, i < o → iter T i x % 2 ≠ 0)
    (heven : ∀ i : Nat, o ≤ i → i < d → iter T i x % 2 = 0)
    (hcyc : iter T d x = x) :
    (x + 1) % ((2 : Int) ^ o) = 0 ∧
    x * ((2 : Int) ^ d - (3 : Int) ^ o) = (3 : Int) ^ o - (2 : Int) ^ o ∧
    (2 : Int) ^ d - (3 : Int) ^ o ≤ (2 : Int) ^ (d - o) - 1 ∧
    (x = 1 ↔ o = 1 ∧ d = 2)
```

### 49. `thm_collatz_tshift_negation_conjugacy`

```lean
theorem thm_collatz_tshift_negation_conjugacy (c : Int) (hc : c % 2 ≠ 0) (d : Nat) (x : Int) :
    iter (TShift (-c)) d (-x) = -(iter (TShift c) d x) ∧
    parityWord (TShift (-c)) d (-x) = parityWord (TShift c) d x
```

### 50. `thm_collatz_tshift_scaling_homomorphism`

```lean
theorem thm_collatz_tshift_scaling_homomorphism (k c : Int) (hk : k % 2 ≠ 0) (hc : c % 2 ≠ 0)
    (d : Nat) (x : Int) :
    iter (TShift (k * c)) d (k * x) = k * iter (TShift c) d x ∧
    parityWord (TShift (k * c)) d (k * x) = parityWord (TShift c) d x
```

### 51. `thm_collatz_modular_mirror_barrier`

```lean
theorem thm_collatz_modular_mirror_barrier (c M : Int) (hc : c % 2 ≠ 0) (hM : 1 ≤ M)
    (b : Bool) (u v : Int) (hu0 : 0 ≤ u) (huM : u < M) (hv0 : 0 ≤ v) (hvM : v < M) :
    mirrorMod M (mirrorMod M u) = u ∧
    (QuotEdge c M b u v ↔ QuotEdge (-c) M b (mirrorMod M u) (mirrorMod M v)) ∧
    (M % 3 = 0 → (u % 3 = 0 ↔ mirrorMod M u % 3 = 0))
```

### 52. `thm_collatz_quotient_walk_mirror_barrier`

```lean
theorem thm_collatz_quotient_walk_mirror_barrier (c M : Int) (hc : c % 2 ≠ 0) (hM : 1 ≤ M)
    (w : List Bool) (u v : Int) (hu0 : 0 ≤ u) (huM : u < M) (hv0 : 0 ≤ v) (hvM : v < M) :
    QuotWalk c M w u v ↔ QuotWalk (-c) M w (mirrorMod M u) (mirrorMod M v)
```

### 53. `thm_collatz_bernoulli_nat_bounds`

```lean
theorem thm_collatz_bernoulli_nat_bounds (M n : Nat) (hM : 1 ≤ M) :
    (n ≤ M → (M + 1 - n) * (M + 1) ^ n ≤ (M + 1) * M ^ n) ∧
    (M + n) * M ^ n ≤ M * (M + 1) ^ n
```

### 54. `thm_collatz_unimodular_convergent_elimination`

```lean
theorem thm_collatz_unimodular_convergent_elimination
    (pu qu pl ql ps qs L : Nat) (hqu : 1 ≤ qu) (hql : 1 ≤ ql) (hL : 1 ≤ L)
    (hdet : pu * ql = pl * qu + 1)
    (hlow : 2 ^ pl < 3 ^ ql)
    (hquL : qu ≤ 3 * L)
    (hgap : (3 * L + 1) * 3 ^ qu < (3 * L + 1 - qu) * 2 ^ pu)
    (hps : pl + pu = ps + 1)
    (hqs : ql + qu = qs)
    (hsumlow : 2 ^ ps < 3 ^ qs)
    (d : Nat) (x : Int) (hd : 1 ≤ d) (hx : 0 < x) (hcyc : iter T d x = x)
    (hodd : ∀ i, i < d → parityBit (iter T i x) = true → (L : Int) ≤ iter T i x) :
    ql + qu ≤ oddCount T d x ∧ pl + pu ≤ d
```

### 55. `thm_collatz_bracket_convergent_tower_k24`

```lean
theorem thm_collatz_bracket_convergent_tower_k24 :
    (3 ^ 306 < 2 ^ 485 ∧ 2 ^ 1054 < 3 ^ 665 ∧ 3 ^ 971 < 2 ^ 1539 ∧ 2 ^ 1538 < 3 ^ 971) ∧
    (3 ^ 190537 < 2 ^ 301994 ∧ 2 ^ 16785921 < 3 ^ 10590737 ∧
      3 ^ 10781274 < 2 ^ 17087915 ∧ 2 ^ 17087914 < 3 ^ 10781274) ∧
    (3 ^ 6586818670 < 2 ^ 10439860591 ∧ 2 ^ 103768467013 < 3 ^ 65470613321 ∧
      3 ^ 72057431991 < 2 ^ 114208327604 ∧ 2 ^ 114208327603 < 3 ^ 72057431991) ∧
    (3 ^ 137528045312 < 2 ^ 217976794617 ∧ 2 ^ 1193652440098 < 3 ^ 753110839881 ∧
      3 ^ 890638885193 < 2 ^ 1411629234715 ∧ 2 ^ 1411629234714 < 3 ^ 890638885193)
```

### 56. `thm_collatz_eliahou_1993_conditional_bound`

```lean
theorem thm_collatz_eliahou_1993_conditional_bound
    (hver : ∀ n : Int, 1 ≤ n → n ≤ (2 : Int) ^ 40 → ∃ k : Nat, iter T k n = 1)
    (d : Nat) (x : Int) (hd : 1 ≤ d) (hx : 0 < x) (hcyc : iter T d x = x)
    (h1 : x ≠ 1) (h2 : x ≠ 2) :
    10781274 ≤ oddCount T d x ∧ 17087915 ≤ d ∧ 27869189 ≤ d + oddCount T d x
```

### 57. `thm_collatz_barina_2pow71_cycle_bound`

```lean
theorem thm_collatz_barina_2pow71_cycle_bound
    (hver : ∀ n : Int, 1 ≤ n → n ≤ (2 : Int) ^ 71 → ∃ k : Nat, iter T k n = 1)
    (d : Nat) (x : Int) (hd : 1 ≤ d) (hx : 0 < x) (hcyc : iter T d x = x)
    (h1 : x ≠ 1) (h2 : x ≠ 2) :
    72057431991 ≤ oddCount T d x ∧ 114208327604 ≤ d ∧ 186265759595 ≤ d + oddCount T d x
```

### 58. `thm_collatz_barina_2pow71_sandwich_sharpness_barrier`

```lean
theorem thm_collatz_barina_2pow71_sandwich_sharpness_barrier :
    3 ^ 72057431991 < 2 ^ 114208327604 ∧
    2 ^ 114208327604 * (2 ^ 71 + 1) ^ 72057431991 < (3 * 2 ^ 71 + 4) ^ 72057431991
```

### 59. `thm_collatz_future_2pow72_phase_transition`

```lean
theorem thm_collatz_future_2pow72_phase_transition
    (hver : ∀ n : Int, 1 ≤ n → n ≤ (2 : Int) ^ 72 → ∃ k : Nat, iter T k n = 1)
    (d : Nat) (x : Int) (hd : 1 ≤ d) (hx : 0 < x) (hcyc : iter T d x = x)
    (h1 : x ≠ 1) (h2 : x ≠ 2) :
    137528045312 ≤ oddCount T d x ∧ 217976794617 ≤ d ∧ 355504839929 ≤ d + oddCount T d x
```

### 60. `thm_collatz_unconditional_one_circuit_ge_890B`

```lean
theorem thm_collatz_unconditional_one_circuit_ge_890B (o d : Nat) (x : Int)
    (ho : 1 ≤ o) (hod : o < d) (hx : 0 < x) (hne1 : x ≠ 1)
    (hcyc : iter T d x = x)
    (hword : parityWord T d x = List.replicate o true ++ List.replicate (d - o) false) :
    890638885193 ≤ o ∧ 1411629234715 ≤ d ∧ 2302268119908 ≤ d + o
```

### 61. `thm_collatz_two_circuit_diophantine_equation`

```lean
theorem thm_collatz_two_circuit_diophantine_equation (o1 e1 o2 e2 : Nat) (x : Int)
    (hcyc : iter T (o1 + e1 + o2 + e2) x = x)
    (hword : parityWord T (o1 + e1 + o2 + e2) x = twoCircuitWord o1 e1 o2 e2) :
    ((2 : Int) ^ (o1 + e1 + o2 + e2) - (3 : Int) ^ (o1 + o2)) * x =
      (3 : Int) ^ o2 * ((3 : Int) ^ o1 - (2 : Int) ^ o1) +
      (2 : Int) ^ (o1 + e1) * ((3 : Int) ^ o2 - (2 : Int) ^ o2) ∧
    (x + 1) % ((2 : Int) ^ o1) = 0 ∧
    (iter T (o1 + e1) x + 1) % ((2 : Int) ^ o2) = 0
```

### 62. `thm_collatz_two_circuit_symmetric_collapse`

```lean
theorem thm_collatz_two_circuit_symmetric_collapse (m e : Nat) (x : Int)
    (hcyc : iter T (m + e + m + e) x = x)
    (hword : parityWord T (m + e + m + e) x = twoCircuitWord m e m e) :
    ((2 : Int) ^ (m + e) - (3 : Int) ^ m) * x = (3 : Int) ^ m - (2 : Int) ^ m ∧
    iter T (m + e) x = x
```

### 63. `thm_collatz_syracuse_preserves_odd_pos`

```lean
theorem thm_collatz_syracuse_preserves_odd_pos (x : Nat) (hx : 1 ≤ x) (hodd : x % 2 = 1) :
    1 ≤ v2Nat (3 * x + 1) ∧
    1 ≤ syracuseStep x ∧
    syracuseStep x % 2 = 1 ∧
    2 ^ (v2Nat (3 * x + 1)) * syracuseStep x = 3 * x + 1
```

### 64. `thm_collatz_syracuse_exact_shortcut_conjugacy`

```lean
theorem thm_collatz_syracuse_exact_shortcut_conjugacy (x : Nat) (hx : 1 ≤ x) (hodd : x % 2 = 1) :
    iter T (v2Nat (3 * x + 1)) (x : Int) = (syracuseStep x : Int) ∧
    oddCount T (v2Nat (3 * x + 1)) (x : Int) = 1
```

### 65. `thm_collatz_syracuse_k_step_cocycle_law`

```lean
theorem thm_collatz_syracuse_k_step_cocycle_law (k x : Nat) (hx : 1 ≤ x) (hodd : x % 2 = 1) :
    iter T (syracuseCocycle k x) (x : Int) = (syracuseIter k x : Int) ∧
    oddCount T (syracuseCocycle k x) (x : Int) = k
```

### 66. `thm_collatz_tshift_div3_collapse_obstruction`

```lean
theorem thm_collatz_tshift_div3_collapse_obstruction (c : Int) (hc : c % 2 ≠ 0) (hc3 : c % 3 = 0)
    (d : Nat) (x : Int) (hcyc : iter (TShift c) d x = x) (ho : 1 ≤ oddCount (TShift c) d x) :
    (∀ i : Nat, iter (TShift c) i x % 3 = 0) ∧
    iter (TShift (c / 3)) d (x / 3) = x / 3
```

### 67. `thm_collatz_qmul_universal_q_adic_exclusion`

```lean
theorem thm_collatz_qmul_universal_q_adic_exclusion (q : Int) (hq3 : 3 ≤ q) (hq : q % 2 ≠ 0)
    (d : Nat) (x : Int) (hcyc : iter (TMul q) d x = x) (ho : 1 ≤ oddCount (TMul q) d x) :
    x % q ≠ 0
```

### 68. `thm_collatz_generalized_chiral_countermodel_atlas`

```lean
theorem thm_collatz_generalized_chiral_countermodel_atlas :
    (iter (TShift 5) 3 1 = 1 ∧ iter (TShift 5) 2 5 = 5 ∧
      iter (TShift 5) 5 19 = 19 ∧ iter (TShift 5) 5 23 = 23) ∧
    (iter (TShift 7) 4 5 = 5 ∧ iter (TShift 7) 2 7 = 7) ∧
    (iter (TShift (-1)) 1 1 = 1 ∧ iter (TShift (-1)) 3 5 = 5 ∧ iter (TShift (-1)) 11 17 = 17) ∧
    (iter (TMul 5) 5 1 = 1 ∧ iter (TMul 5) 7 13 = 13 ∧ iter (TMul 5) 7 17 = 17) ∧
    (iter (TMul 7) 3 1 = 1)
```

### 69. `thm_collatz_nontrivial_cycle_odd_steps_ge_971_cf`

```lean
theorem thm_collatz_nontrivial_cycle_odd_steps_ge_971_cf (d : Nat) (x : Int)
    (hd : 1 ≤ d) (hx : 0 < x) (hcyc : iter T d x = x) (h1 : x ≠ 1) (h2 : x ≠ 2) :
    971 ≤ oddCount T d x ∧ 1539 ≤ d
```

### 70. `thm_collatz_nontrivial_cycle_odd_steps_ge_of_barina`

```lean
theorem thm_collatz_nontrivial_cycle_odd_steps_ge_of_barina 
    (hver : ∀ n : Int, 1 ≤ n → n ≤ 2 ^ 71 → ∃ k : Nat, iter T k n = 1)
    (d : Nat) (x : Int) (hd : 1 ≤ d) (hx : 0 < x) (hcyc : iter T d x = x)
    (h1 : x ≠ 1) (h2 : x ≠ 2) :
    72057431991 ≤ oddCount T d x ∧ 114208327604 ≤ d
```

### 71. `thm_collatz_nontrivial_cycle_bound_of_verified_2pow40`

```lean
theorem thm_collatz_nontrivial_cycle_bound_of_verified_2pow40 
    (hver : ∀ n : Int, 1 ≤ n → n ≤ 2 ^ 40 → ∃ k : Nat, iter T k n = 1)
    (d : Nat) (x : Int) (hd : 1 ≤ d) (hx : 0 < x) (hcyc : iter T d x = x)
    (h1 : x ≠ 1) (h2 : x ≠ 2) :
    10781274 ≤ oddCount T d x ∧ 17087915 ≤ d
```

### 72. `thm_collatz_nontrivial_cycle_bound_of_verified_2pow60`

```lean
theorem thm_collatz_nontrivial_cycle_bound_of_verified_2pow60 
    (hver : ∀ n : Int, 1 ≤ n → n ≤ 2 ^ 60 → ∃ k : Nat, iter T k n = 1)
    (d : Nat) (x : Int) (hd : 1 ≤ d) (hx : 0 < x) (hcyc : iter T d x = x)
    (h1 : x ≠ 1) (h2 : x ≠ 2) :
    397573379 ≤ oddCount T d x ∧ 630138897 ≤ d
```

### 73. `thm_cf_window_71`

```lean
theorem thm_cf_window_71 (d o : Nat) (ho : o < 72057431991) (hsub : 3 ^ o < 2 ^ d) :
    10439860591 * o ≤ d * 6586818670
```

### 74. `thm_cf_best_upper_approx`

```lean
theorem thm_cf_best_upper_approx (p q p' q' d o : Nat)
    (hdet : p * q' = p' * q + 1) (hU : 3 ^ q < 2 ^ p) (hV : 2 ^ p' < 3 ^ q')
    (ho : o < q + q') (hsub : 3 ^ o < 2 ^ d) : p * o ≤ d * q
```
