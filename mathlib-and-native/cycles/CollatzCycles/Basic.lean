import Mathlib.Tactic

/-!
# Collatz basics

* `col`  : the classical Collatz map  n ↦ n/2 (n even), 3n+1 (n odd)
* `T`    : the accelerated ("Terras") map  n ↦ n/2 (n even), (3n+1)/2 (n odd)

Three equivalent statements of the conjecture are proved equivalent:
`CollatzConj ↔ TConj ↔ DescentConj`.
-/

namespace Collatz

/-- Classical Collatz map. -/
def col (n : ℕ) : ℕ := if n % 2 = 0 then n / 2 else 3 * n + 1

/-- Accelerated Collatz map (Terras map). -/
def T (n : ℕ) : ℕ := if n % 2 = 0 then n / 2 else (3 * n + 1) / 2

/-- Collatz conjecture, classical map. -/
def CollatzConj : Prop := ∀ n, 1 ≤ n → ∃ k, col^[k] n = 1

/-- Collatz conjecture, accelerated map. -/
def TConj : Prop := ∀ n, 1 ≤ n → ∃ k, T^[k] n = 1

/-- Descent form: every `n ≥ 2` eventually drops strictly below itself. -/
def DescentConj : Prop := ∀ n, 2 ≤ n → ∃ k, T^[k] n < n

/-- `n` reaches 1 under `T`. -/
def Reaches1 (n : ℕ) : Prop := ∃ k, T^[k] n = 1

lemma T_even {n : ℕ} (h : n % 2 = 0) : T n = n / 2 := by simp [T, h]
lemma T_odd {n : ℕ} (h : n % 2 = 1) : T n = (3 * n + 1) / 2 := by simp [T, h]

lemma T_pos {n : ℕ} (hn : 1 ≤ n) : 1 ≤ T n := by
  unfold T; split_ifs <;> omega

lemma iter_T_pos {n : ℕ} (hn : 1 ≤ n) (k : ℕ) : 1 ≤ T^[k] n := by
  induction k generalizing n with
  | zero => simpa
  | succ k ih => rw [Function.iterate_succ_apply]; exact ih (T_pos hn)

lemma col_pos {n : ℕ} (hn : 1 ≤ n) : 1 ≤ col n := by
  unfold col; split_ifs <;> omega

lemma T_eq_col {n : ℕ} (h : n % 2 = 0) : T n = col n := by simp [T, col, h]
lemma T_eq_col2 {n : ℕ} (h : n % 2 = 1) : T n = col (col n) := by
  have : (3 * n + 1) % 2 = 0 := by omega
  simp [T, col, h, this]

/-- Every `T`-iterate is a `col`-iterate. -/
lemma T_iter_is_col_iter (n k : ℕ) : ∃ j, T^[k] n = col^[j] n := by
  induction k with
  | zero => exact ⟨0, rfl⟩
  | succ k ih =>
    obtain ⟨j, hj⟩ := ih
    rw [Function.iterate_succ_apply']
    rcases Nat.mod_two_eq_zero_or_one (T^[k] n) with h | h
    · refine ⟨j + 1, ?_⟩
      rw [Function.iterate_succ_apply', ← hj, T_eq_col h]
    · refine ⟨j + 2, ?_⟩
      rw [Function.iterate_succ_apply', Function.iterate_succ_apply', ← hj, T_eq_col2 h]

/-- Every `col`-iterate is either a `T`-iterate, or `3x+1` for an odd `T`-iterate `x`. -/
lemma col_iter_cases (n k : ℕ) :
    ∃ j, col^[k] n = T^[j] n ∨ (T^[j] n % 2 = 1 ∧ col^[k] n = 3 * T^[j] n + 1) := by
  induction k with
  | zero => exact ⟨0, Or.inl rfl⟩
  | succ k ih =>
    obtain ⟨j, hj | ⟨hodd, hj⟩⟩ := ih
    · rw [Function.iterate_succ_apply', hj]
      rcases Nat.mod_two_eq_zero_or_one (T^[j] n) with h | h
      · exact ⟨j + 1, Or.inl (by rw [Function.iterate_succ_apply', T_eq_col h])⟩
      · exact ⟨j, Or.inr ⟨h, by simp [col, h]⟩⟩
    · rw [Function.iterate_succ_apply', hj]
      refine ⟨j + 1, Or.inl ?_⟩
      rw [Function.iterate_succ_apply', T_odd hodd]
      have : (3 * T^[j] n + 1) % 2 = 0 := by omega
      simp [col, this]

theorem collatzConj_iff_TConj : CollatzConj ↔ TConj := by
  constructor
  · intro h n hn
    obtain ⟨k, hk⟩ := h n hn
    obtain ⟨j, hj | ⟨_, hj⟩⟩ := col_iter_cases n k
    · exact ⟨j, hj ▸ hk⟩
    · have := iter_T_pos hn j; omega
  · intro h n hn
    obtain ⟨k, hk⟩ := h n hn
    obtain ⟨j, hj⟩ := T_iter_is_col_iter n k
    exact ⟨j, hj ▸ hk⟩

lemma iterate_add_apply' (f : ℕ → ℕ) (a b n : ℕ) : f^[a + b] n = f^[a] (f^[b] n) :=
  Function.iterate_add_apply f a b n

/-- If every `n` in `[1, N)` reaches 1 and `n` drops below `N`... (helper):
strong induction converting descent into convergence. -/
theorem reaches1_of_descent (N : ℕ)
    (hdesc : ∀ n, 2 ≤ n → n < N → ∃ k, T^[k] n < n) :
    ∀ n, 1 ≤ n → n < N → Reaches1 n := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    intro hn hN
    by_cases h1 : n = 1
    · exact ⟨0, by simp [h1]⟩
    obtain ⟨k, hk⟩ := hdesc n (by omega) hN
    obtain ⟨j, hj⟩ := ih (T^[k] n) hk (iter_T_pos hn k) (by omega)
    exact ⟨j + k, by rw [iterate_add_apply', hj]⟩

theorem TConj_iff_descent : TConj ↔ DescentConj := by
  constructor
  · intro h n hn
    obtain ⟨k, hk⟩ := h n (by omega)
    exact ⟨k, by omega⟩
  · intro h n hn
    exact reaches1_of_descent (n + 1) (fun m hm _ => h m hm) n hn (by omega)

theorem collatzConj_iff_descent : CollatzConj ↔ DescentConj :=
  collatzConj_iff_TConj.trans TConj_iff_descent

/-! ## Minimal-counterexample framework -/

/-- A counterexample: a positive integer whose `T`-orbit never hits 1. -/
def IsCounterexample (n : ℕ) : Prop := 1 ≤ n ∧ ¬ Reaches1 n

/-- A minimal counterexample: a counterexample with no smaller counterexample. -/
def IsMinCounterexample (n : ℕ) : Prop :=
  IsCounterexample n ∧ ∀ m, m < n → ¬ IsCounterexample m

theorem not_TConj_iff : ¬ TConj ↔ ∃ n, IsCounterexample n := by
  simp only [TConj, IsCounterexample, Reaches1]; push Not; rfl

/-- If any counterexample exists, a minimal one exists. -/
theorem exists_min_counterexample (h : ∃ n, IsCounterexample n) :
    ∃ n, IsMinCounterexample n := by
  classical
  refine ⟨Nat.find h, Nat.find_spec h, fun m hm => Nat.find_min h hm⟩

lemma reaches1_of_iter {n k : ℕ} (h : Reaches1 (T^[k] n)) : Reaches1 n := by
  obtain ⟨j, hj⟩ := h; exact ⟨j + k, by rw [iterate_add_apply', hj]⟩

/-- **Key structural fact.** A minimal counterexample `n₀` satisfies `n₀ ≥ 2`
and never descends: every `T`-iterate is `≥ n₀`. -/
theorem minCounterexample_never_descends {n : ℕ} (h : IsMinCounterexample n) :
    2 ≤ n ∧ ∀ k, n ≤ T^[k] n := by
  obtain ⟨⟨hn1, hnr⟩, hmin⟩ := h
  refine ⟨?_, fun k => ?_⟩
  · by_contra h2
    exact hnr ⟨0, by simp; omega⟩
  · by_contra hk
    push Not at hk
    have := hmin _ hk
    simp only [IsCounterexample, not_and, not_not] at this
    exact hnr (reaches1_of_iter (this (iter_T_pos hn1 k)))

/-- Any "descent certificate" for `n` rules `n` out as a minimal counterexample. -/
theorem not_min_of_descends {n k : ℕ} (hk : T^[k] n < n) : ¬ IsMinCounterexample n := by
  intro h
  have := (minCounterexample_never_descends h).2 k
  omega

end Collatz
