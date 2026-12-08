import CollatzCycles.Verify

/-!
# Cycles: generic `ax+1` product inequality and exclusion of cycles with few odd steps

Everything up to `cycle_bounds` is generic in an odd multiplier `a`, so it is visible
exactly where `a = 3` enters: only in `cycle_trivial_of_check` (through `T = Tg 3`) and the
numeric certificate `checkK`.

Classical argument (min-element / product form, cf. Eliahou 1993 for the sharp version):
for a cycle of `Tg a` of length `p` with `k` odd terms and minimal element `m`,
  `a^k < 2^p`  and  `2^p * m^k ≤ (a*m+1)^k`.
-/

namespace Collatz

/-- Generic accelerated map `n ↦ n/2` (even), `(a n + 1)/2` (odd). -/
def Tg (a n : ℕ) : ℕ := if n % 2 = 0 then n / 2 else (a * n + 1) / 2

theorem T_eq_Tg3 : T = Tg 3 := by funext n; rfl

section Generic
variable {a : ℕ} (ha : a % 2 = 1)
include ha

lemma Tg_pos {n : ℕ} (hn : 1 ≤ n) : 1 ≤ Tg a n := by
  unfold Tg; split_ifs with h
  · omega
  · have : 1 ≤ a * n := Nat.one_le_iff_ne_zero.2 (by
      intro h0; rcases Nat.mul_eq_zero.1 h0 with h0 | h0 <;> omega)
    omega

lemma iter_Tg_pos {n : ℕ} (hn : 1 ≤ n) (j : ℕ) : 1 ≤ (Tg a)^[j] n := by
  induction j with
  | zero => simpa
  | succ j ih => rw [Function.iterate_succ_apply']; exact Tg_pos ha ih

/-- `2 * Tg a y = (if y odd then a*y+1 else y)`. -/
lemma two_mul_Tg (y : ℕ) :
    2 * Tg a y = if y % 2 = 1 then a * y + 1 else y := by
  unfold Tg
  rcases Nat.mod_two_eq_zero_or_one y with h | h
  · simp [h]; omega
  · have : (a * y) % 2 = 1 := by rw [Nat.mul_mod, ha, h]
    simp [h]; omega

/-- **Cycle bounds (generic multiplier).** For `n ≥ 1` with `(Tg a)^[p] n = n`, `p ≥ 1`,
let `k` be the number of odd terms among `x_0..x_{p-1}` and `m` any lower bound with `1 ≤ m`
for those terms. Then `a^k < 2^p` and `2^p * m^k ≤ (a*m+1)^k`. -/
theorem cycle_bounds {n p m : ℕ} (hn : 1 ≤ n) (hp : 1 ≤ p) (hcyc : (Tg a)^[p] n = n)
    (hm1 : 1 ≤ m) (hm : ∀ j < p, m ≤ (Tg a)^[j] n) :
    let k := ((Finset.range p).filter (fun j => (Tg a)^[j] n % 2 = 1)).card
    a ^ k < 2 ^ p ∧ 2 ^ p * m ^ k ≤ (a * m + 1) ^ k := by
  intro k
  set x : ℕ → ℕ := fun j => (Tg a)^[j] n with hx
  set S := (Finset.range p).filter (fun j => x j % 2 = 1) with hS
  set S' := (Finset.range p).filter (fun j => ¬ x j % 2 = 1) with hS'
  have hk : k = S.card := rfl
  have hcard : S.card + S'.card = p := by
    rw [hS, hS', Finset.card_filter_add_card_filter_not, Finset.card_range]
  have xpos : ∀ j, 0 < x j := fun j => iter_Tg_pos ha hn j
  have hxs : ∀ j, x (j + 1) = Tg a (x j) := fun j => by
    simp [hx, Function.iterate_succ_apply']
  set f : ℕ → ℕ := fun y => if y % 2 = 1 then a * y + 1 else y with hf
  -- Step 1: 2^p * Π x(j+1) = Π f(x j)
  have step1 : 2 ^ p * ∏ j ∈ Finset.range p, x (j + 1) = ∏ j ∈ Finset.range p, f (x j) := by
    rw [← Finset.card_range p, ← Finset.prod_const, Finset.card_range, ← Finset.prod_mul_distrib]
    refine Finset.prod_congr rfl (fun j _ => ?_)
    rw [hxs]; exact two_mul_Tg ha _
  -- Step 2: cyclic shift
  have step2 : ∏ j ∈ Finset.range p, x (j + 1) = ∏ j ∈ Finset.range p, x j := by
    have h1 := Finset.prod_range_succ x p
    have h2 := Finset.prod_range_succ' x p
    have hx0 : x p = x 0 := by simp [hx, hcyc]
    rw [hx0] at h1
    have := h1.symm.trans h2
    exact (Nat.eq_of_mul_eq_mul_right (xpos 0) this).symm
  set P := ∏ j ∈ Finset.range p, x j with hP
  have Ppos : 0 < P := Finset.prod_pos (fun j _ => xpos j)
  rw [step2] at step1
  -- products over the parity split
  have prod_split : ∀ (u v : ℕ),
      ∏ j ∈ Finset.range p, (if x j % 2 = 1 then u else v) = u ^ S.card * v ^ S'.card := by
    intro u v
    rw [Finset.prod_ite, Finset.prod_const, Finset.prod_const]
  constructor
  · -- lower bound: a^k * P ≤ 2^p * P, and a^k ≠ 2^p by parity
    have hle : ∏ j ∈ Finset.range p, ((if x j % 2 = 1 then a else 1) * x j)
        ≤ ∏ j ∈ Finset.range p, f (x j) := by
      apply Finset.prod_le_prod' 
      intro j _
      simp only [hf]; split_ifs <;> omega
    rw [Finset.prod_mul_distrib, prod_split, one_pow, mul_one, ← step1] at hle
    have hle' : a ^ k ≤ 2 ^ p := by
      rw [hk]; exact Nat.le_of_mul_le_mul_right hle Ppos
    rcases hle'.lt_or_eq with h | h
    · exact h
    · exfalso
      have h1 : (a ^ k) % 2 = 1 := Nat.odd_iff.1 (Odd.pow (Nat.odd_iff.2 ha))
      have h2 : (2 ^ p) % 2 = 0 := by
        obtain ⟨q, rfl⟩ : ∃ q, p = q + 1 := ⟨p - 1, by omega⟩
        rw [pow_succ, Nat.mul_mod_left]
      omega
  · -- upper bound
    have hle : ∏ j ∈ Finset.range p, (f (x j) * m)
        ≤ ∏ j ∈ Finset.range p, ((if x j % 2 = 1 then a * m + 1 else m) * x j) := by
      apply Finset.prod_le_prod'
      intro j hj
      have hmj := hm j (Finset.mem_range.1 hj)
      simp only [hf]; split_ifs
      · nlinarith
      · rw [mul_comm]
    rw [Finset.prod_mul_distrib, Finset.prod_mul_distrib, prod_split, ← step1,
      Finset.prod_const, Finset.card_range] at hle
    -- hle : 2^p * P * m^p ≤ (am+1)^|S| * m^|S'| * P
    have hmp : m ^ p = m ^ S.card * m ^ S'.card := by rw [← pow_add, hcard]
    rw [hmp] at hle
    have hpos : 0 < P * m ^ S'.card := Nat.mul_pos Ppos (pow_pos (by omega) _)
    have : (2 ^ p * m ^ S.card) * (P * m ^ S'.card) ≤ (a * m + 1) ^ S.card * (P * m ^ S'.card) := by
      calc (2 ^ p * m ^ S.card) * (P * m ^ S'.card) = 2 ^ p * P * (m ^ S.card * m ^ S'.card) := by ring
        _ ≤ (a * m + 1) ^ S.card * m ^ S'.card * P := hle
        _ = (a * m + 1) ^ S.card * (P * m ^ S'.card) := by ring
    rw [hk]; exact Nat.le_of_mul_le_mul_right this hpos

end Generic

/-! ## Specialisation to `a = 3` -/

/-- Numeric certificate for `k` odd steps and verification bound `V`:
`(3V+1)^k < 2^(⌊log₂ 3^k⌋+1) * V^k`. -/
def checkK (V k : ℕ) : Bool := (3 * V + 1) ^ k < 2 ^ (Nat.log2 (3 ^ k) + 1) * V ^ k

/-- All `k ≤ K` certified. -/
def allK (V : ℕ) : ℕ → Bool
  | 0 => checkK V 0
  | K + 1 => if checkK V (K + 1) then allK V K else false

lemma allK_spec (V : ℕ) : ∀ K, allK V K = true → ∀ k ≤ K, checkK V k = true := by
  intro K
  induction K with
  | zero => intro h k hk; rw [Nat.le_zero.1 hk]; simpa [allK] using h
  | succ K ih =>
    intro h k hk
    simp only [allK] at h
    split_ifs at h with hc
    rcases Nat.le_succ_iff.1 hk with hk | rfl
    · exact ih h k hk
    · exact hc

lemma iter_T_one (c : ℕ) : T^[c] 1 = 1 ∨ T^[c] 1 = 2 := by
  induction c with
  | zero => left; rfl
  | succ c ih =>
    rw [Function.iterate_succ_apply']
    rcases ih with h | h <;> rw [h]
    · right; decide
    · left; decide

/-- **No nontrivial cycle with a certified number of odd steps.**
If every `1 ≤ n < V` reaches 1 and `checkK V k` holds, then any `T`-periodic point
`n ≥ 1` whose cycle (of any length `p ≥ 1`) has exactly `k` odd terms is `1` or `2`.
(The trivial cycle 1 → 2 → 1 is NOT excluded — see `trivial_cycle`.) -/
theorem cycle_trivial_of_check {V n p : ℕ} (hV : VerifiedBelow V) (hn : 1 ≤ n) (hp : 1 ≤ p)
    (hcyc : T^[p] n = n)
    (hk : checkK V (((Finset.range p).filter (fun j => T^[j] n % 2 = 1)).card) = true) :
    n = 1 ∨ n = 2 := by
  have ha : (3 : ℕ) % 2 = 1 := by norm_num
  set k := ((Finset.range p).filter (fun j => T^[j] n % 2 = 1)).card with hkdef
  -- minimal element of the cycle
  have hne : (Finset.range p).Nonempty := ⟨0, Finset.mem_range.2 (by omega)⟩
  set m := (Finset.range p).inf' hne (fun j => T^[j] n) with hmdef
  have hm : ∀ j < p, m ≤ T^[j] n := fun j hj =>
    Finset.inf'_le _ (Finset.mem_range.2 hj)
  obtain ⟨j0, hj0, hmj0⟩ := Finset.exists_mem_eq_inf' hne (fun j => T^[j] n)
  have hm1 : 1 ≤ m := by rw [← hmdef] at hmj0; rw [hmj0]; exact iter_T_pos hn j0
  rw [T_eq_Tg3] at hcyc hm hkdef
  have hb := cycle_bounds ha hn hp hcyc hm1 hm
  rw [← T_eq_Tg3] at hcyc hm hkdef
  simp only [← T_eq_Tg3, ← hkdef] at hb
  obtain ⟨hlow, hup⟩ := hb
  -- m < V
  have hmV : m < V := by
    by_contra hge; push Not at hge
    have hq : Nat.log2 (3 ^ k) < p := (Nat.log2_lt (by positivity)).2 hlow
    have h2 : 2 ^ (Nat.log2 (3 ^ k) + 1) ≤ 2 ^ p := Nat.pow_le_pow_right (by norm_num) hq
    have h3 : (3 * m + 1) * V ≤ (3 * V + 1) * m := by nlinarith
    have h4 : ((3 * m + 1) * V) ^ k ≤ ((3 * V + 1) * m) ^ k := Nat.pow_le_pow_left h3 k
    rw [mul_pow, mul_pow] at h4
    have hc : (3 * V + 1) ^ k < 2 ^ (Nat.log2 (3 ^ k) + 1) * V ^ k := by
      simpa [checkK] using hk
    have hmk : 0 < m ^ k := pow_pos (by omega) _
    have : 2 ^ (Nat.log2 (3 ^ k) + 1) * V ^ k * m ^ k ≤ (3 * V + 1) ^ k * m ^ k := by
      calc 2 ^ (Nat.log2 (3 ^ k) + 1) * V ^ k * m ^ k ≤ 2 ^ p * m ^ k * V ^ k := by
            rw [mul_right_comm]; exact Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ h2)
        _ ≤ (3 * m + 1) ^ k * V ^ k := Nat.mul_le_mul_right _ hup
        _ ≤ (3 * V + 1) ^ k * m ^ k := h4
    have := Nat.le_of_mul_le_mul_right this hmk
    omega
  -- m reaches 1, so n is an iterate of 1
  obtain ⟨b, hbm⟩ := hV m hm1 hmV
  rw [← hmdef] at hmj0
  have h1 : T^[b + j0] n = 1 := by rw [iterate_add_apply', ← hmj0, hbm]
  have hper : ∀ t, T^[p * t] n = n := fun t => by
    rw [Function.iterate_mul]; exact Function.iterate_fixed hcyc t
  obtain ⟨c, hc⟩ : ∃ c, p * (b + j0 + 1) = c + (b + j0) :=
    ⟨p * (b + j0 + 1) - (b + j0), by nlinarith [Nat.sub_add_cancel (show b + j0 ≤ p * (b + j0 + 1) by nlinarith)]⟩
  have := hper (b + j0 + 1)
  rw [hc, iterate_add_apply', h1] at this
  rw [← this]; exact iter_T_one _

/-- Sanity / Bruckman test: the trivial cycle exists and has `p = 2`, `k = 1`. -/
theorem trivial_cycle : T^[2] 1 = 1 ∧
    ((Finset.range 2).filter (fun j => T^[j] 1 % 2 = 1)).card = 1 := by decide

/-- Corollary: given `VerifiedBelow V` and `allK V K`, no nontrivial cycle has `≤ K` odd terms. -/
theorem no_nontrivial_cycle_le {V K n p : ℕ} (hV : VerifiedBelow V) (hK : allK V K = true)
    (hn : 1 ≤ n) (hp : 1 ≤ p) (hcyc : T^[p] n = n)
    (hk : ((Finset.range p).filter (fun j => T^[j] n % 2 = 1)).card ≤ K) :
    n = 1 ∨ n = 2 :=
  cycle_trivial_of_check hV hn hp hcyc (allK_spec V K hK _ hk)


/-! ### Cheap certificate (avoids computing `(3V+1)^k`), for huge `V` such as `2^71` -/

lemma bernoulli_aux (N : ℕ) : ∀ k, k ≤ N → (N + 1) ^ k * (N - k) ≤ N ^ (k + 1) := by
  intro k
  induction k with
  | zero => intro _; simp
  | succ k ih =>
    intro hk
    have ih' := ih (by omega)
    have e : (N + 1) * (N - (k + 1)) ≤ N * (N - k) := by
      obtain ⟨d, hd⟩ : ∃ d, N = k + 1 + d := ⟨N - (k + 1), by omega⟩
      subst hd
      rw [show k + 1 + d - (k + 1) = d by omega, show k + 1 + d - k = d + 1 by omega]
      nlinarith
    calc (N + 1) ^ (k + 1) * (N - (k + 1)) = (N + 1) ^ k * ((N + 1) * (N - (k + 1))) := by ring
      _ ≤ (N + 1) ^ k * (N * (N - k)) := Nat.mul_le_mul_left _ e
      _ = (N + 1) ^ k * (N - k) * N := by ring
      _ ≤ N ^ (k + 1) * N := Nat.mul_le_mul_right _ ih'
      _ = N ^ (k + 1 + 1) := by ring

/-- Cheap sufficient certificate: `3^k * 3V < 2^(⌊log₂3^k⌋+1) * (3V - k)`. -/
def checkB (V k : ℕ) : Bool := 3 ^ k * (3 * V) < 2 ^ (Nat.log2 (3 ^ k) + 1) * (3 * V - k)

lemma checkK_of_checkB {V k : ℕ} (h : checkB V k = true) : checkK V k = true := by
  simp only [checkB, checkK, decide_eq_true_eq] at h ⊢
  set Q := 2 ^ (Nat.log2 (3 ^ k) + 1)
  have hk : k < 3 * V := by
    by_contra hk; push Not at hk
    rw [Nat.sub_eq_zero_of_le hk, mul_zero] at h; omega
  have hb := bernoulli_aux (3 * V) k hk.le
  have hpos : 0 < 3 * V - k := by omega
  have : (3 * V + 1) ^ k * (3 * V - k) < Q * V ^ k * (3 * V - k) := by
    calc (3 * V + 1) ^ k * (3 * V - k) ≤ (3 * V) ^ (k + 1) := hb
      _ = V ^ k * (3 ^ k * (3 * V)) := by ring
      _ < V ^ k * (Q * (3 * V - k)) := by
          apply Nat.mul_lt_mul_of_pos_left h
          have : 0 < 3 * V := by omega
          exact pow_pos (by omega) _
      _ = Q * V ^ k * (3 * V - k) := by ring
  exact Nat.lt_of_mul_lt_mul_right this

def allKB (V : ℕ) : ℕ → Bool
  | 0 => checkB V 0
  | K + 1 => if checkB V (K + 1) then allKB V K else false

lemma allK_of_allKB (V : ℕ) : ∀ K, allKB V K = true → allK V K = true := by
  intro K
  induction K with
  | zero => intro h; simpa [allK, allKB] using checkK_of_checkB (by simpa [allKB] using h)
  | succ K ih =>
    intro h
    simp only [allKB] at h
    split_ifs at h with hc
    simp [allK, checkK_of_checkB hc, ih h]

end Collatz
