import Mathlib

/-!
# The Terras parity-vector bijection

`T n = n/2` if `n` even, `(3n+1)/2` if `n` odd (the "shortcut" Collatz map, on `ℤ`).
The parity vector of length `k` of `n` records the parities of
`n, T n, …, T^[k-1] n`.

**Terras (1976).** Two integers have the same length-`k` parity vector iff they are
congruent mod `2^k`. Hence the parity-vector map `ℤ/2^k → {0,1}^k` is a bijection.
-/

namespace CollatzVariants

open Function

/-- The shortcut Collatz map on `ℤ`. -/
def T (n : ℤ) : ℤ := if n % 2 = 0 then n / 2 else (3 * n + 1) / 2

/-- `n` and `m` have the same parity vector of length `k`. -/
def SameParity (k : ℕ) (n m : ℤ) : Prop := ∀ i < k, T^[i] n % 2 = T^[i] m % 2

theorem sameParity_succ (k : ℕ) (n m : ℤ) :
    SameParity (k + 1) n m ↔ n % 2 = m % 2 ∧ SameParity k (T n) (T m) := by
  constructor
  · intro h
    refine ⟨h 0 (Nat.succ_pos _), fun i hi => ?_⟩
    have := h (i + 1) (by omega)
    simpa [iterate_succ_apply] using this
  · rintro ⟨h0, h⟩ i hi
    cases i with
    | zero => simpa using h0
    | succ i =>
      simpa [iterate_succ_apply] using h i (by omega)

/-- Key shift identity: `T (n + 2^(k+1) a) = T n + 2^k a'` with `a' ∈ {a, 3a}`. -/
theorem T_add_pow (k : ℕ) (n a : ℤ) :
    ∃ a' : ℤ, T (n + 2 ^ (k + 1) * a) = T n + 2 ^ k * a' := by
  have h2 : (2:ℤ) ^ (k + 1) * a = 2 * (2 ^ k * a) := by ring
  unfold T
  rw [h2]
  by_cases hn : n % 2 = 0
  · refine ⟨a, ?_⟩
    have : (n + 2 * (2 ^ k * a)) % 2 = 0 := by omega
    rw [if_pos this, if_pos hn]
    omega
  · refine ⟨3 * a, ?_⟩
    have : ¬ (n + 2 * (2 ^ k * a)) % 2 = 0 := by omega
    rw [if_neg this, if_neg hn]
    have e : 3 * (n + 2 * (2 ^ k * a)) + 1 = (3 * n + 1) + 2 * (2 ^ k * (3 * a)) := by ring
    rw [e]
    omega

/-- Parity vectors only depend on the residue mod `2^k`. -/
theorem sameParity_add (k : ℕ) : ∀ (n a : ℤ), SameParity k (n + 2 ^ k * a) n := by
  induction k with
  | zero => intro n a i hi; omega
  | succ k ih =>
    intro n a
    rw [sameParity_succ]
    obtain ⟨a', ha'⟩ := T_add_pow k n a
    refine ⟨?_, ?_⟩
    · have : (2:ℤ) ^ (k + 1) * a = 2 * (2 ^ k * a) := by ring
      rw [this]; omega
    · rw [ha']; exact ih _ _

theorem sameParity_of_modEq {k : ℕ} {n m : ℤ} (h : n ≡ m [ZMOD 2 ^ k]) :
    SameParity k n m := by
  obtain ⟨c, hc⟩ := (Int.modEq_iff_dvd.mp h)
  have : n = m + 2 ^ k * (-c) := by linarith
  rw [this]; exact sameParity_add k m (-c)

theorem T_spec (n : ℤ) : (n % 2 = 0 ∧ 2 * T n = n) ∨ (n % 2 = 1 ∧ 2 * T n = 3 * n + 1) := by
  unfold T
  by_cases h : n % 2 = 0
  · left; rw [if_pos h]; omega
  · right; rw [if_neg h]; omega

theorem isCoprime_pow_two_three (k : ℕ) : IsCoprime ((2:ℤ) ^ k) 3 :=
  IsCoprime.pow_left ⟨-1, 1, by norm_num⟩

theorem modEq_of_sameParity (k : ℕ) : ∀ {n m : ℤ}, SameParity k n m → n ≡ m [ZMOD 2 ^ k] := by
  induction k with
  | zero => intro n m _; simp [Int.ModEq]
  | succ k ih =>
    intro n m h
    rw [sameParity_succ] at h
    obtain ⟨h0, h1⟩ := h
    have hT := ih h1
    rw [Int.modEq_iff_dvd] at hT ⊢
    obtain ⟨c, hc⟩ := hT
    rcases T_spec n with ⟨hn, hTn⟩ | ⟨hn, hTn⟩ <;>
    rcases T_spec m with ⟨hm, hTm⟩ | ⟨hm, hTm⟩
    · exact ⟨c, by rw [pow_succ]; linarith⟩
    · omega
    · omega
    · -- 3 (m - n) = 2 (T m - T n) = 2^(k+1) c
      have h3 : (2:ℤ) ^ (k + 1) ∣ 3 * (m - n) := ⟨c, by rw [pow_succ]; linarith⟩
      exact (isCoprime_pow_two_three (k + 1)).dvd_of_dvd_mul_left h3

/-- **Terras' theorem**: same length-`k` parity vector ⟺ congruent mod `2^k`. -/
theorem terras (k : ℕ) (n m : ℤ) : SameParity k n m ↔ n ≡ m [ZMOD 2 ^ k] :=
  ⟨modEq_of_sameParity k, sameParity_of_modEq⟩

/-- Parity vector of length `k`, as a Boolean vector. -/
def parityVec (k : ℕ) (n : ℤ) : Fin k → Bool := fun i => decide (T^[i] n % 2 = 1)

theorem parityVec_eq_iff (k : ℕ) (n m : ℤ) :
    parityVec k n = parityVec k m ↔ SameParity k n m := by
  constructor
  · intro h i hi
    have := congrFun h ⟨i, hi⟩
    simp only [parityVec, decide_eq_decide] at this
    omega
  · intro h
    funext i
    simp only [parityVec, decide_eq_decide]
    have := h i i.2
    omega

/-- **Terras bijection**: the parity-vector map on residues `0 ≤ r < 2^k`
is a bijection onto all `2^k` Boolean vectors of length `k`. -/
theorem terras_bijective (k : ℕ) :
    Bijective (fun r : Fin (2 ^ k) => parityVec k (r : ℤ)) := by
  rw [Fintype.bijective_iff_injective_and_card]
  refine ⟨?_, by simp⟩
  intro r s hrs
  have h := modEq_of_sameParity k ((parityVec_eq_iff k _ _).mp hrs)
  have hr := r.2; have hs := s.2
  apply Fin.ext
  have h' : ((r : ℕ) : ℤ) % ((2 ^ k : ℕ) : ℤ) = ((s : ℕ) : ℤ) % ((2 ^ k : ℕ) : ℤ) := by
    push_cast; exact h
  rw [Int.emod_eq_of_lt (by positivity) (by exact_mod_cast hr),
      Int.emod_eq_of_lt (by positivity) (by exact_mod_cast hs)] at h'
  exact_mod_cast h'

/-- Every prescribed pattern of `k` parities is realised by exactly one residue
class mod `2^k` (existence part, stated on its own). -/
theorem exists_unique_residue_of_pattern (k : ℕ) (v : Fin k → Bool) :
    ∃! r : Fin (2 ^ k), parityVec k (r : ℤ) = v :=
  (terras_bijective k).existsUnique v

end CollatzVariants
