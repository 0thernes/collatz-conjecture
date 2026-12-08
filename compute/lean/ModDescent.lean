/-
  Computational certificates for the classic Collatz mod-2^k sieve (Terras parity vectors).
  Core Lean only (no Mathlib).  Generated/checked by compute (compute angle).
  T n = n/2 (n even), (3n+1)/2 (n odd).
-/
namespace CollatzCompute

def T (n : Nat) : Nat := if n % 2 = 0 then n / 2 else (3 * n + 1) / 2

/-- Follow r's own T-path for `k` steps, tracking (j, a) = (#steps, #odd steps).
    Returns `true` iff for some j ≤ k we have 3^a < 2^j ("the class has dropped"). -/
def dropsAux : Nat → Nat → Nat → Nat → Nat → Bool
  | 0, _, _, _, _ => false
  | fuel+1, m, a, j, k =>
      let a' := if m % 2 = 1 then a + 1 else a
      let m' := T m
      let j' := j + 1
      if 3 ^ a' < 2 ^ j' then true else dropsAux fuel m' a' j' k

/-- class r (mod 2^k) has dropped within k steps -/
def drops (k r : Nat) : Bool := dropsAux k r 0 0 k

/-- number of residues mod 2^k that have NOT dropped within k steps (OEIS A076227) -/
def surv (k : Nat) : Nat := ((List.range (2 ^ k)).filter (fun r => !drops k r)).length

/-- the surviving residues themselves -/
def survList (k : Nat) : List Nat := (List.range (2 ^ k)).filter (fun r => !drops k r)

-- A076227(0..) = 1,1,1,2,3,4,8,13,19,38,64,128,226,367,734
theorem surv_1  : surv 1  = 1   := by decide +kernel
theorem surv_2  : surv 2  = 1   := by decide +kernel
theorem surv_3  : surv 3  = 2   := by decide +kernel
theorem surv_4  : surv 4  = 3   := by decide +kernel
theorem surv_5  : surv 5  = 4   := by decide +kernel
theorem surv_6  : surv 6  = 8   := by decide +kernel
theorem surv_7  : surv 7  = 13  := by decide +kernel
theorem surv_8  : surv 8  = 19  := by decide +kernel
theorem surv_9  : surv 9  = 38  := by decide +kernel
theorem surv_10 : surv 10 = 64  := by decide +kernel
theorem surv_11 : surv 11 = 128 := by decide +kernel
theorem surv_12 : surv 12 = 226 := by decide +kernel
theorem surv_13 : surv 13 = 367 := by decide +kernel
theorem surv_14 : surv 14 = 734 := by decide +kernel

theorem survList_6 : survList 6 = [7, 15, 27, 31, 39, 47, 59, 63] := by decide +kernel
theorem survList_8 : survList 8 = [27, 31, 47, 63, 71, 91, 103, 111, 127, 155, 159, 167, 191, 207, 223, 231, 239, 251, 255] := by decide +kernel
theorem survList_10 : survList 10 = [27, 31, 47, 63, 71, 91, 103, 111, 127, 155, 159, 167, 191, 207, 223, 231, 239, 251, 255, 283, 303, 319, 327, 359, 383, 411, 415, 447, 463, 479, 487, 495, 511, 539, 543, 559, 603, 615, 623, 639, 667, 671, 679, 703, 719, 743, 751, 763, 767, 795, 799, 831, 839, 859, 871, 879, 895, 927, 935, 959, 991, 1007, 1019, 1023] := by decide +kernel


/-- steps until T^[j] n < n, fuel-bounded -/
def dropTime? : Nat → Nat → Nat → Option Nat
  | 0, _, _ => none
  | f+1, n, m => let m' := T m; if m' < n then some 1 else (dropTime? f n m').map (· + 1)

/-- every 2 ≤ n < 4096 has a finite dropping time ≤ 100 (kernel-checked finite verification) -/
theorem drop_lt_4096 : (List.range 4096).all (fun n => n < 2 || (dropTime? 100 n n).isSome) = true := by
  decide +kernel

/-- Terras' theorem, finite instances: for every 2 ≤ n ≤ 2^k+1, "σ(n) ≤ k" holds iff the residue class
    n mod 2^k has dropped (parity-vector criterion 3^a < 2^j).  Zero exceptions (also checked k ≤ 16 and by
    exhaustive scan to n < 2^36 in the compute angle). -/
def terrasOK (k : Nat) : Bool :=
  (List.range (2 ^ k + 2)).all (fun n => n < 2 || ((dropTime? k n n).isSome == drops k (n % 2 ^ k)))

theorem terras_6  : terrasOK 6  = true := by decide +kernel
theorem terras_8  : terrasOK 8  = true := by decide +kernel
theorem terras_10 : terrasOK 10 = true := by decide +kernel

end CollatzCompute
