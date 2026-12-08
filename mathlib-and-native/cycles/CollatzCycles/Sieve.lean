import CollatzCycles.Basic

/-!
# Residue-class descent sieve (mod 2^k)

For `n = r + 2^k * m`, the first `k` steps of `T` have parities determined by `r`.
We track `T^[i] n = A_i * m + B_i` symbolically, starting from `(A_0, B_0) = (2^k, r)`.
If at some `i ≤ k` we have `A_i < 2^k` and `A_i + B_i < 2^k + r`, then every
`n ≡ r (mod 2^k)` with `n ≥ 2^k` satisfies `T^[i] n < n`.
-/

namespace Collatz

/-- One symbolic step on the affine form `A*m + B` (valid when `A` is even). -/
def step (p : ℕ × ℕ) : ℕ × ℕ :=
  if p.2 % 2 = 0 then (p.1 / 2, p.2 / 2) else (3 * p.1 / 2, (3 * p.2 + 1) / 2)

lemma step_spec (A B m : ℕ) (hA : A % 2 = 0) :
    T (A * m + B) = (step (A, B)).1 * m + (step (A, B)).2 := by
  obtain ⟨a, rfl⟩ : ∃ a, A = 2 * a := ⟨A / 2, by omega⟩
  have e1 : 2 * a * m = 2 * (a * m) := by ring
  have e2 : 3 * (2 * a) / 2 * m = 3 * (a * m) := by
    rw [show 3 * (2 * a) = 2 * (3 * a) by ring, Nat.mul_div_cancel_left _ (by norm_num)]; ring
  have e3 : 2 * a / 2 * m = a * m := by rw [Nat.mul_div_cancel_left _ (by norm_num)]
  unfold step T
  rcases Nat.mod_two_eq_zero_or_one B with hB | hB
  · simp only [hB, if_true, e3]
    rw [e1, if_pos (by omega)]; omega
  · simp only [hB, show ¬ (1 = 0) from by omega, if_false, e2]
    rw [e1, if_neg (by omega)]; omega

/-- Symbolic iterate. -/
def symIter (k r i : ℕ) : ℕ × ℕ := step^[i] (2 ^ k, r)

lemma symIter_succ (k r i : ℕ) : symIter k r (i + 1) = step (symIter k r i) := by
  simp [symIter, Function.iterate_succ_apply']

lemma symIter_dvd (k r : ℕ) : ∀ i, i ≤ k → 2 ^ (k - i) ∣ (symIter k r i).1 := by
  intro i
  induction i with
  | zero => intro _; simp [symIter]
  | succ i ih =>
    intro hi
    obtain ⟨c, hc⟩ := ih (by omega)
    have hk : k - i = (k - (i + 1)) + 1 := by omega
    rw [symIter_succ]
    unfold step
    rw [hk, pow_succ] at hc
    split_ifs
    · refine ⟨c, ?_⟩; rw [hc]
      rw [show 2 ^ (k - (i + 1)) * 2 * c = 2 * (2 ^ (k - (i + 1)) * c) by ring,
        Nat.mul_div_cancel_left _ (by norm_num)]
    · refine ⟨3 * c, ?_⟩; rw [hc]
      rw [show 3 * (2 ^ (k - (i + 1)) * 2 * c) = 2 * (2 ^ (k - (i + 1)) * (3 * c)) by ring,
        Nat.mul_div_cancel_left _ (by norm_num)]

/-- The symbolic iterate is exact for the first `k` steps. -/
lemma symIter_spec (k r m : ℕ) : ∀ i, i ≤ k →
    T^[i] (r + 2 ^ k * m) = (symIter k r i).1 * m + (symIter k r i).2 := by
  intro i
  induction i with
  | zero => intro _; simp [symIter]; ring
  | succ i ih =>
    intro hi
    rw [Function.iterate_succ_apply', ih (by omega), symIter_succ]
    have hd := symIter_dvd k r i (by omega)
    have h2 : 2 ^ 1 ∣ (symIter k r i).1 :=
      (Nat.pow_dvd_pow 2 (show 1 ≤ k - i by omega)).trans hd
    rw [pow_one] at h2
    exact step_spec _ _ _ (Nat.mod_eq_zero_of_dvd h2)

/-- Descent certificate at a symbolic state. -/
def cert (K r : ℕ) (p : ℕ × ℕ) : Bool := p.1 < K && p.1 + p.2 < K + r

/-- Search up to `f` more symbolic steps for a certificate. -/
def go (K r : ℕ) : ℕ → ℕ × ℕ → Bool
  | 0, p => cert K r p
  | f + 1, p => cert K r p || go K r f (step p)

lemma go_spec (K r : ℕ) : ∀ f p, go K r f p = true → ∃ j ≤ f, cert K r (step^[j] p) = true := by
  intro f
  induction f with
  | zero => intro p h; exact ⟨0, le_refl _, by simpa [go] using h⟩
  | succ f ih =>
    intro p h
    simp only [go, Bool.or_eq_true] at h
    rcases h with h | h
    · exact ⟨0, by omega, by simpa using h⟩
    · obtain ⟨j, hj, hc⟩ := ih _ h
      exact ⟨j + 1, by omega, by rwa [Function.iterate_succ_apply]⟩

/-- `descCheck k r = true`: residue class `r mod 2^k` provably descends (for `n ≥ 2^k`). -/
def descCheck (k r : ℕ) : Bool := go (2 ^ k) r k (2 ^ k, r)

/-- **Residue-class descent theorem.** -/
theorem descends_of_check {k r : ℕ} (h : descCheck k r = true) :
    ∀ m, 1 ≤ m → ∃ i ≤ k, T^[i] (r + 2 ^ k * m) < r + 2 ^ k * m := by
  intro m hm
  obtain ⟨i, hi, hc⟩ := go_spec _ _ _ _ h
  refine ⟨i, hi, ?_⟩
  rw [symIter_spec k r m i hi]
  have hc' : cert (2 ^ k) r (symIter k r i) = true := hc
  simp only [cert, Bool.and_eq_true, decide_eq_true_eq] at hc'
  obtain ⟨h1, h2⟩ := hc'
  set A := (symIter k r i).1
  set B := (symIter k r i).2
  obtain ⟨D, hD⟩ : ∃ D, 2 ^ k = A + D := ⟨2 ^ k - A, by omega⟩
  have hDm : D ≤ D * m := Nat.le_mul_of_pos_right D hm
  have : 2 ^ k * m = A * m + D * m := by rw [hD]; ring
  omega

/-- Version phrased with `n % 2^k`. -/
theorem descends_of_check' {k n : ℕ} (h : descCheck k (n % 2 ^ k) = true) (hn : 2 ^ k ≤ n) :
    ∃ i, T^[i] n < n := by
  have hm : 1 ≤ n / 2 ^ k := (Nat.le_div_iff_mul_le (by positivity)).2 (by simpa using hn)
  obtain ⟨i, -, hi⟩ := descends_of_check h (n / 2 ^ k) hm
  rw [Nat.mod_add_div] at hi
  exact ⟨i, hi⟩

/-- Survivors: residues mod `2^k` NOT certified to descend. -/
def survivors (k : ℕ) : List ℕ := (List.range (2 ^ k)).filter (fun r => !descCheck k r)

/-- **Sieve constraint on a minimal counterexample.** If `n₀` is a minimal counterexample
and `n₀ ≥ 2^k`, then `n₀ mod 2^k` lies in `survivors k`. -/
theorem minCounterexample_mod_survivor {n k : ℕ} (h : IsMinCounterexample n) (hk : 2 ^ k ≤ n) :
    n % 2 ^ k ∈ survivors k := by
  simp only [survivors, List.mem_filter, List.mem_range, Bool.not_eq_true']
  refine ⟨Nat.mod_lt _ (by positivity), ?_⟩
  by_contra hc
  simp only [Bool.not_eq_false] at hc
  obtain ⟨i, hi⟩ := descends_of_check' hc hk
  exact not_min_of_descends hi h

/-! ### Small sieve levels, checked by the kernel (`decide +kernel`, no extra axioms). -/

theorem survivors_1 : survivors 1 = [1] := by decide +kernel
theorem survivors_2 : survivors 2 = [3] := by decide +kernel
theorem survivors_3 : survivors 3 = [3, 7] := by decide +kernel
theorem survivors_4 : survivors 4 = [7, 11, 15] := by decide +kernel
theorem survivors_5 : survivors 5 = [7, 15, 27, 31] := by decide +kernel

end Collatz
