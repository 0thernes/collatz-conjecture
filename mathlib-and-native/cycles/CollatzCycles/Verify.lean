import CollatzCycles.Basic

/-!
# Bounded trajectory verification

`allBelow fuel V = true` certifies that every `2 ≤ n < V` drops below itself within
`fuel` steps of `T`; by strong induction every `1 ≤ n < V` then reaches 1.
-/

namespace Collatz

/-- Does `x` drop below `n` within `f` further steps of `T`? -/
def descFuel (n : ℕ) : ℕ → ℕ → Bool
  | 0, x => decide (x < n)
  | f + 1, x => decide (x < n) || descFuel n f (T x)

lemma descFuel_spec (n : ℕ) : ∀ f x, descFuel n f x = true → ∃ j, T^[j] x < n := by
  intro f
  induction f with
  | zero => intro x h; exact ⟨0, by simpa [descFuel] using h⟩
  | succ f ih =>
    intro x h
    simp only [descFuel, Bool.or_eq_true, decide_eq_true_eq] at h
    rcases h with h | h
    · exact ⟨0, h⟩
    · obtain ⟨j, hj⟩ := ih _ h
      exact ⟨j + 1, by rwa [Function.iterate_succ_apply]⟩

/-- Check every `n < V` (tail recursive). -/
def allBelow (fuel : ℕ) : ℕ → Bool
  | 0 => true
  | n + 1 => if n < 2 || descFuel n fuel n then allBelow fuel n else false

lemma allBelow_spec (fuel : ℕ) : ∀ V, allBelow fuel V = true →
    ∀ n, 2 ≤ n → n < V → ∃ k, T^[k] n < n := by
  intro V
  induction V with
  | zero => intro _ n _ h; omega
  | succ V ih =>
    intro h n hn hV
    simp only [allBelow] at h
    split_ifs at h with hc
    simp only [Bool.or_eq_true, decide_eq_true_eq] at hc
    rcases Nat.lt_succ_iff_lt_or_eq.1 hV with hlt | rfl
    · exact ih h n hn hlt
    · rcases hc with hc | hc
      · omega
      · exact descFuel_spec _ _ _ hc


/-- Check every `n ∈ [lo, lo + c)` (for chunked kernel verification). -/
def allIn (fuel lo : ℕ) : ℕ → Bool
  | 0 => true
  | c + 1 => if lo + c < 2 || descFuel (lo + c) fuel (lo + c) then allIn fuel lo c else false

lemma allIn_spec (fuel lo : ℕ) : ∀ c, allIn fuel lo c = true →
    ∀ n, lo ≤ n → n < lo + c → 2 ≤ n → ∃ k, T^[k] n < n := by
  intro c
  induction c with
  | zero => intro _ n h1 h2; omega
  | succ c ih =>
    intro h n h1 h2 hn
    simp only [allIn] at h
    split_ifs at h with hc
    simp only [Bool.or_eq_true, decide_eq_true_eq] at hc
    rcases Nat.lt_succ_iff_lt_or_eq.1 (show n < lo + c + 1 by omega) with hlt | rfl
    · exact ih h n h1 hlt hn
    · rcases hc with hc | hc
      · omega
      · exact descFuel_spec _ _ _ hc

/-- Descent on `[0, V)` from chunk certificates `[i*C, (i+1)*C)`, `i < N`, `V = N*C`. -/
lemma descent_of_chunks (fuel C N : ℕ) (h : ∀ i < N, allIn fuel (i * C) C = true) :
    ∀ n, 2 ≤ n → n < N * C → ∃ k, T^[k] n < n := by
  intro n hn hV
  have hC : 0 < C := by
    rcases Nat.eq_zero_or_pos C with h0 | h0
    · subst h0; simp at hV
    · exact h0
  have hi : n / C < N := (Nat.div_lt_iff_lt_mul hC).2 hV
  refine allIn_spec fuel ((n / C) * C) C (h _ hi) n (Nat.div_mul_le_self n C) ?_ hn
  have := Nat.lt_div_mul_add (a := n) hC
  linarith

/-- All `1 ≤ n < V` reach 1 under `T`. -/
def VerifiedBelow (V : ℕ) : Prop := ∀ n, 1 ≤ n → n < V → Reaches1 n

theorem verifiedBelow_of_allBelow {fuel V : ℕ} (h : allBelow fuel V = true) : VerifiedBelow V :=
  reaches1_of_descent V (allBelow_spec fuel V h)

lemma VerifiedBelow.mono {V W : ℕ} (h : VerifiedBelow V) (hW : W ≤ V) : VerifiedBelow W :=
  fun n h1 h2 => h n h1 (by omega)

/-- A minimal counterexample is at least `V` whenever `VerifiedBelow V`. -/
theorem minCounterexample_ge {n V : ℕ} (hV : VerifiedBelow V) (h : IsMinCounterexample n) :
    V ≤ n := by
  by_contra hlt
  exact h.1.2 (hV n h.1.1 (by omega))

/-- Kernel-checked (no `native_decide`): all `n < 2^10` reach 1. -/
theorem verified_2_10 : VerifiedBelow (2 ^ 10) :=
  verifiedBelow_of_allBelow (fuel := 200) (by decide +kernel)

end Collatz
