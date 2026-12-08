import Mathlib
import CollatzVariants.TwoAdic

/-!
# The full 2-adic parity-sequence bijection (Lagarias 1985 / Bernstein–Lagarias 1996)

`parSeq : ℤ_[2] → (ℕ → ZMod 2)` is a bijection. Injectivity is `parSeq_injective`;
here we prove surjectivity by building the 2-adic limit of the finite Terras residues
with `PadicInt.lift`.
-/

namespace CollatzVariants

open PadicInt Function

local notation "Z2" => ℤ_[2]

theorem zmod2_eq_of_iff {a b : ZMod 2} (h : a = 0 ↔ b = 0) : a = b := by
  rcases zmod2_cases a with rfl | rfl <;> rcases zmod2_cases b with rfl | rfl <;> simp_all

/-- Boolean pattern from a `ZMod 2` sequence. -/
def pat (v : ℕ → ZMod 2) (k : ℕ) : Fin k → Bool := fun i => decide (v i = 1)

/-- The unique residue mod `2^k` realising the first `k` bits of `v`. -/
noncomputable def res (v : ℕ → ZMod 2) (k : ℕ) : ℕ :=
  ((terras_bijective k).existsUnique (pat v k)).exists.choose

theorem res_spec (v : ℕ → ZMod 2) (k : ℕ) :
    ∀ i < k, (T^[i] (res v k : ℤ) % 2 = 1 ↔ v i = 1) := by
  intro i hi
  have h := ((terras_bijective k).existsUnique (pat v k)).exists.choose_spec
  have := congrFun h ⟨i, hi⟩
  simp only [parityVec, pat, decide_eq_decide] at this
  exact this

theorem res_modEq_succ (v : ℕ → ZMod 2) (k : ℕ) :
    (res v (k + 1) : ℤ) ≡ (res v k : ℤ) [ZMOD 2 ^ k] := by
  apply (terras k _ _).mp
  intro i hi
  have h1 := res_spec v (k + 1) i (by omega)
  have h2 := res_spec v k i hi
  have a := Int.emod_two_eq_zero_or_one (T^[i] (res v (k + 1) : ℤ))
  have b := Int.emod_two_eq_zero_or_one (T^[i] (res v k : ℤ))
  rcases a with a | a <;> rcases b with b | b
  · rw [a, b]
  · exact absurd (h1.mpr (h2.mp b)) (by omega)
  · exact absurd (h2.mpr (h1.mp a)) (by omega)
  · rw [a, b]

theorem res_modEq (v : ℕ → ZMod 2) {k₁ k₂ : ℕ} (hk : k₁ ≤ k₂) :
    (res v k₂ : ℤ) ≡ (res v k₁ : ℤ) [ZMOD 2 ^ k₁] := by
  induction hk with
  | refl => rfl
  | step hle ih =>
    rename_i m
    have h := res_modEq_succ v m
    have hd : (2:ℤ) ^ k₁ ∣ 2 ^ m := pow_dvd_pow 2 hle
    exact (Int.ModEq.of_dvd hd h).trans ih

/-- Compatible family of ring homs `ℤ[X] → ZMod (2^k)`, `X ↦ res v k`. -/
noncomputable def fam (v : ℕ → ZMod 2) (k : ℕ) : Polynomial ℤ →+* ZMod (2 ^ k) :=
  Polynomial.eval₂RingHom (Int.castRingHom _) (res v k : ZMod (2 ^ k))

theorem fam_compat (v : ℕ → ZMod 2) (k₁ k₂ : ℕ) (hk : k₁ ≤ k₂) :
    (ZMod.castHom (pow_dvd_pow 2 hk) (ZMod (2 ^ k₁))).comp (fam v k₂) = fam v k₁ := by
  apply Polynomial.ringHom_ext'
  · exact Subsingleton.elim _ _
  · simp only [RingHom.comp_apply, fam, Polynomial.coe_eval₂RingHom, Polynomial.eval₂_X,
      ZMod.castHom_apply]
    rw [ZMod.cast_natCast (pow_dvd_pow 2 hk)]
    apply (ZMod.natCast_eq_natCast_iff' _ _ _).mpr
    have := Int.natCast_modEq_iff.mp (res_modEq v hk)
    push_cast at this
    exact this

/-- The 2-adic integer with prescribed parity sequence `v`. -/
noncomputable def realize (v : ℕ → ZMod 2) : Z2 := lift (fam_compat v) Polynomial.X

theorem realize_toZModPow (v : ℕ → ZMod 2) (k : ℕ) :
    toZModPow k (realize v) = toZModPow k ((res v k : ℕ) : Z2) := by
  have := congrArg (fun f => f Polynomial.X) (lift_spec (fam_compat v) k)
  simp only [RingHom.comp_apply] at this
  rw [realize, this]
  simp [fam]

theorem toZMod_intCast_eq_zero_iff (n : ℤ) : toZMod (n : Z2) = 0 ↔ n % 2 = 0 := by
  rw [← two_dvd_iff_toZMod, intCast_two_dvd_iff]

/-- **Surjectivity**: every infinite 0/1 sequence is the Collatz parity sequence of
some 2-adic integer. -/
theorem parSeq_surjective : Surjective parSeq := by
  intro v
  refine ⟨realize v, funext fun i => ?_⟩
  have hdiv : (2 : Z2) ^ (i + 1) ∣ realize v - ((res v (i + 1) : ℤ) : Z2) := by
    rw [dvd_pow_iff_toZModPow]
    have := realize_toZModPow v (i + 1)
    push_cast; exact this
  have hsp := (pdvd_iff_sameParity (i + 1) _ _).mp hdiv i (by omega)
  simp only [parSeq]
  rw [T2_iterate_intCast] at hsp
  apply zmod2_eq_of_iff
  rw [← two_dvd_iff_toZMod, hsp, intCast_two_dvd_iff]
  have hr := res_spec v (i + 1) i (by omega)
  have := Int.emod_two_eq_zero_or_one (T^[i] (res v (i + 1) : ℤ))
  rcases zmod2_cases (v i) with h | h <;> rw [h] <;> simp at ⊢
  · have h01 : ¬ (v i = 1) := by rw [h]; decide
    have : ¬ (T^[i] (res v (i + 1) : ℤ) % 2 = 1) := fun e => h01 (hr.mp e)
    exact Int.dvd_of_emod_eq_zero (by omega)
  · exact hr.mpr h

/-- **Lagarias / Bernstein–Lagarias**: the 2-adic Collatz parity-sequence map
`ℤ_[2] → (ℕ → ZMod 2)` is a bijection. -/
theorem parSeq_bijective : Bijective parSeq := ⟨parSeq_injective, parSeq_surjective⟩

end CollatzVariants
