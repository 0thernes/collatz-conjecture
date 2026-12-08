import Mathlib
import CollatzVariants.Terras

/-!
# The Collatz map on the 2-adic integers `ℤ_[2]`

`T₂ x = x/2` if `2 ∣ x`, `(3x+1)/2` otherwise. Division by `2` is exact in each
branch because the residue field of `ℤ_[2]` is `ZMod 2`.

Main results:
* `T2_intCast` : `T₂` extends the integer shortcut map `T`.
* `T2_fixed_iff` : the only fixed points in `ℤ_[2]` are `0` and `-1`.
* `T2_congr` : `T₂` is "2-adically 1-step contracting on residues":
  `x ≡ y (mod 2^(k+1)) → T₂ x ≡ T₂ y (mod 2^k)`.
* `pdvd_iff_sameParity` : 2-adic Terras: `2^k ∣ x - y` iff the first `k`
  parities of `x` and `y` agree.
* `parSeq_injective` : the full parity-sequence map `ℤ_[2] → (ℕ → ZMod 2)` is injective
  (the injective half of the Bernstein–Lagarias 2-adic conjugacy).
-/

namespace CollatzVariants

open PadicInt Function

local notation "Z2" => ℤ_[2]

theorem two_dvd_iff_toZMod (x : Z2) : (2 : Z2) ∣ x ↔ toZMod x = 0 := by
  rw [← RingHom.mem_ker, ker_toZMod, maximalIdeal_eq_span_p, Ideal.mem_span_singleton]
  norm_num

theorem zmod2_cases (z : ZMod 2) : z = 0 ∨ z = 1 := by revert z; decide

theorem two_dvd_three_mul_add_one {x : Z2} (h : ¬ (2 : Z2) ∣ x) : (2 : Z2) ∣ 3 * x + 1 := by
  rw [two_dvd_iff_toZMod] at h ⊢
  have h1 : toZMod x = 1 := (zmod2_cases _).resolve_left h
  simp only [map_add, map_mul, map_one, h1, map_ofNat]
  decide

open Classical in
/-- The 2-adic shortcut Collatz map. -/
noncomputable def T2 (x : Z2) : Z2 :=
  if h : (2 : Z2) ∣ x then h.choose else (two_dvd_three_mul_add_one h).choose

theorem T2_even {x : Z2} (h : (2 : Z2) ∣ x) : 2 * T2 x = x := by
  unfold T2; rw [dif_pos h]; exact h.choose_spec.symm

theorem T2_odd {x : Z2} (h : ¬ (2 : Z2) ∣ x) : 2 * T2 x = 3 * x + 1 := by
  unfold T2; rw [dif_neg h]; exact (two_dvd_three_mul_add_one h).choose_spec.symm

theorem two_ne_zero' : (2 : Z2) ≠ 0 := two_ne_zero

theorem cancel_two {y z : Z2} (h : 2 * y = 2 * z) : y = z :=
  mul_left_cancel₀ two_ne_zero' h

theorem intCast_two_dvd_iff (n : ℤ) : (2 : Z2) ∣ (n : Z2) ↔ n % 2 = 0 := by
  rw [two_dvd_iff_toZMod, map_intCast, ZMod.intCast_zmod_eq_zero_iff_dvd]
  push_cast; omega

/-- `T₂` extends the integer shortcut Collatz map. -/
theorem T2_intCast (n : ℤ) : T2 (n : Z2) = ((T n : ℤ) : Z2) := by
  apply cancel_two
  rcases T_spec n with ⟨hn, hT⟩ | ⟨hn, hT⟩
  · rw [T2_even ((intCast_two_dvd_iff n).mpr hn)]
    have : ((2 * T n : ℤ) : Z2) = (n : Z2) := by rw [hT]
    push_cast at this; exact this.symm
  · rw [T2_odd (by rw [intCast_two_dvd_iff]; omega)]
    have : ((2 * T n : ℤ) : Z2) = ((3 * n + 1 : ℤ) : Z2) := by rw [hT]
    push_cast at this; exact this.symm

theorem T2_iterate_intCast (k : ℕ) (n : ℤ) : T2^[k] (n : Z2) = ((T^[k] n : ℤ) : Z2) := by
  induction k generalizing n with
  | zero => rfl
  | succ k ih => rw [iterate_succ_apply, iterate_succ_apply, T2_intCast, ih]

/-- Fixed points of `T₂` on `ℤ_[2]` are exactly `0` and `-1`. -/
theorem T2_fixed_iff (x : Z2) : T2 x = x ↔ x = 0 ∨ x = -1 := by
  constructor
  · intro hx
    by_cases h : (2 : Z2) ∣ x
    · have := T2_even h; rw [hx] at this; left; linear_combination this
    · have := T2_odd h; rw [hx] at this; right; linear_combination (-1 : Z2) * this
  · rintro (rfl | rfl)
    · have := T2_even (x := 0) (dvd_zero _); exact cancel_two (by rw [this]; ring)
    · have h : ¬ (2 : Z2) ∣ -1 := by
        rw [two_dvd_iff_toZMod]; simp
      have := T2_odd h; exact cancel_two (by rw [this]; ring)

theorem three_isUnit : IsUnit (3 : Z2) := by
  rw [← IsLocalRing.notMem_maximalIdeal, ← ker_toZMod, RingHom.mem_ker, map_ofNat]
  decide

theorem same_parity_of_dvd {x y : Z2} (h : (2 : Z2) ∣ x - y) :
    ((2 : Z2) ∣ x ↔ (2 : Z2) ∣ y) := by
  constructor
  · intro hx; have := dvd_sub hx h; simpa using this
  · intro hy; have := dvd_add h hy; simpa using this

/-- Residue compatibility: `x ≡ y mod 2^(k+1) → T₂ x ≡ T₂ y mod 2^k`. -/
theorem T2_congr {k : ℕ} {x y : Z2} (h : (2 : Z2) ^ (k + 1) ∣ x - y) :
    (2 : Z2) ^ k ∣ T2 x - T2 y := by
  obtain ⟨c, hc⟩ := h
  have h2 : (2 : Z2) ∣ x - y := ⟨2 ^ k * c, by rw [hc]; ring⟩
  by_cases hx : (2 : Z2) ∣ x
  · have hy := (same_parity_of_dvd h2).mp hx
    refine ⟨c, cancel_two ?_⟩
    rw [mul_sub, T2_even hx, T2_even hy, hc]; ring
  · have hy : ¬ (2 : Z2) ∣ y := fun hy => hx ((same_parity_of_dvd h2).mpr hy)
    refine ⟨3 * c, cancel_two ?_⟩
    rw [mul_sub, T2_odd hx, T2_odd hy]
    linear_combination 3 * hc

/-- Inverse direction: equal parity + `T₂ x ≡ T₂ y mod 2^k` ⇒ `x ≡ y mod 2^(k+1)`. -/
theorem dvd_of_T2_congr {k : ℕ} {x y : Z2} (hp : ((2 : Z2) ∣ x ↔ (2 : Z2) ∣ y))
    (h : (2 : Z2) ^ k ∣ T2 x - T2 y) : (2 : Z2) ^ (k + 1) ∣ x - y := by
  obtain ⟨c, hc⟩ := h
  by_cases hx : (2 : Z2) ∣ x
  · have hy := hp.mp hx
    refine ⟨c, ?_⟩
    rw [← T2_even hx, ← T2_even hy]; linear_combination 2 * hc
  · have hy : ¬ (2 : Z2) ∣ y := fun hy => hx (hp.mpr hy)
    obtain ⟨u, hu⟩ := three_isUnit
    have e : 3 * (x - y) = 2 ^ (k + 1) * c := by
      linear_combination (T2_odd hy) - (T2_odd hx) + 2 * hc
    have : (2 : Z2) ^ (k + 1) ∣ (u⁻¹ : Z2ˣ) * (3 * (x - y)) := by
      rw [e]; exact ⟨((u⁻¹ : Z2ˣ) : Z2) * c, by ring⟩
    rw [← hu, ← mul_assoc, Units.inv_mul, one_mul] at this
    exact this

/-- First `k` parities of `x` and `y` agree. -/
def SameParity2 (k : ℕ) (x y : Z2) : Prop :=
  ∀ i < k, ((2 : Z2) ∣ T2^[i] x ↔ (2 : Z2) ∣ T2^[i] y)

/-- **2-adic Terras**: `x ≡ y (mod 2^k)` in `ℤ_[2]` iff their first `k` parities agree. -/
theorem pdvd_iff_sameParity (k : ℕ) : ∀ (x y : Z2),
    (2 : Z2) ^ k ∣ x - y ↔ SameParity2 k x y := by
  induction k with
  | zero => intro x y; simp [SameParity2]
  | succ k ih =>
    intro x y
    constructor
    · intro h i hi
      cases i with
      | zero =>
        exact same_parity_of_dvd (dvd_trans (dvd_pow_self 2 (by omega)) h)
      | succ i =>
        simp only [iterate_succ_apply]
        exact (ih _ _).mp (T2_congr h) i (by omega)
    · intro h
      apply dvd_of_T2_congr (h 0 (by omega))
      apply (ih _ _).mpr
      intro i hi
      simpa [iterate_succ_apply] using h (i + 1) (by omega)

/-- Parity sequence of a 2-adic integer: `i ↦ T₂^[i] x mod 2`. -/
noncomputable def parSeq (x : Z2) : ℕ → ZMod 2 := fun i => toZMod (T2^[i] x)

theorem dvd_pow_iff_toZModPow (k : ℕ) (x y : Z2) :
    (2 : Z2) ^ k ∣ x - y ↔ toZModPow k x = toZModPow k y := by
  rw [← sub_eq_zero, ← map_sub, ← RingHom.mem_ker, ker_toZModPow, Ideal.mem_span_singleton]
  norm_num

/-- The 2-adic parity-sequence map is injective: a 2-adic integer is determined
by its infinite Collatz parity sequence. -/
theorem parSeq_injective : Injective parSeq := by
  intro x y h
  apply ext_of_toZModPow.mp
  intro k
  rw [← dvd_pow_iff_toZModPow, pdvd_iff_sameParity]
  intro i _
  have := congrFun h i
  simp only [parSeq] at this
  rw [two_dvd_iff_toZMod, two_dvd_iff_toZMod, this]

end CollatzVariants
