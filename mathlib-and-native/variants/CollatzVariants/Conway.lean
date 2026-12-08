import Mathlib

/-!
# Generalized Collatz maps, FRACTRAN, and Conway's undecidability theorem

**Generalized Collatz map** (Conway form): a modulus `m > 0` and, for each residue
`r < m`, a rational multiplier `a r / b r`; the map sends `n ↦ n * a r / b r` where
`r = n % m`, provided this is always an integer.

**FRACTRAN** (Conway 1987): a program is a list of fractions `p/q`; one step sends `n`
to `n * p / q` for the *first* fraction for which this is an integer; if none applies
the program halts.

What is **proved** here:
* `fractran_residue_invariant` : which fraction fires depends only on `n mod M`,
  `M` = product of the denominators.
* `fractran_is_genCollatz` : every FRACTRAN program (positive denominators) *is* a
  generalized Collatz map, with halting being membership of a residue class.
* `fractran_iterate_eq` / `halts_iff` : the simulation is exact, step for step.
* `conway_transfer` : undecidability of FRACTRAN halting transfers verbatim to
  the residue-class-halting problem for generalized Collatz maps.
* `primegame_*` : kernel-checked runs of Conway's PRIMEGAME (2 ↦ … ↦ 2², 2³, 2⁵, 2⁷).

What is **stated but not proved** (a `def … : Prop`, not an axiom):
* `FractranHaltingUndecidable` — Conway's theorem that FRACTRAN halting is undecidable
  (Conway 1972 "Unpredictable iterations"; FRACTRAN form 1987). Proving it needs a
  formal Minsky-machine ↦ FRACTRAN compiler plus Mathlib's undecidability of halting.
-/

namespace CollatzVariants

/-- A FRACTRAN program: list of fractions `(p, q)` meaning `p / q`. -/
abbrev Fractran := List (ℕ × ℕ)

/-- The first fraction `(p,q)` with `q ∣ n * p`. -/
def firstApp (n : ℕ) : Fractran → Option (ℕ × ℕ)
  | [] => none
  | pq :: l => if pq.2 ∣ n * pq.1 then some pq else firstApp n l

/-- One FRACTRAN step (`none` = halt). -/
def fracStep (prog : Fractran) (n : ℕ) : Option ℕ :=
  (firstApp n prog).map (fun pq => n * pq.1 / pq.2)

/-- Total FRACTRAN step: a halted state is a fixed point. -/
def fracTotal (prog : Fractran) (n : ℕ) : ℕ := (fracStep prog n).getD n

/-- FRACTRAN halting. -/
def FHalts (prog : Fractran) (n : ℕ) : Prop := ∃ k, fracStep prog ((fracTotal prog)^[k] n) = none

/-- Product of denominators. -/
def modulus (prog : Fractran) : ℕ := (prog.map Prod.snd).prod

theorem dvd_mul_iff_mod {q m n p : ℕ} (hq : q ∣ m) : q ∣ n * p ↔ q ∣ (n % m) * p := by
  have e : n * p = (n % m) * p + m * (n / m) * p := by
    conv_lhs => rw [← Nat.mod_add_div n m]
    ring
  rw [e]
  exact (Nat.dvd_add_left (dvd_mul_of_dvd_left (dvd_mul_of_dvd_left hq _) _))

theorem firstApp_mod (n m : ℕ) : ∀ (l : Fractran), (∀ pq ∈ l, pq.2 ∣ m) →
    firstApp n l = firstApp (n % m) l := by
  intro l
  induction l with
  | nil => intro _; rfl
  | cons pq l ih =>
    intro h
    simp only [firstApp]
    have hd := dvd_mul_iff_mod (n := n) (p := pq.1) (h pq (by simp))
    have ih' := ih (fun x hx => h x (by simp [hx]))
    by_cases h1 : pq.2 ∣ n * pq.1
    · rw [if_pos h1, if_pos (hd.mp h1)]
    · rw [if_neg h1, if_neg (fun h2 => h1 (hd.mpr h2)), ih']

theorem dvd_modulus {prog : Fractran} {pq : ℕ × ℕ} (h : pq ∈ prog) : pq.2 ∣ modulus prog :=
  List.dvd_prod (List.mem_map_of_mem h)

/-- **Residue invariance**: which FRACTRAN instruction fires depends only on `n mod M`. -/
theorem fractran_residue_invariant (prog : Fractran) (n : ℕ) :
    firstApp n prog = firstApp (n % modulus prog) prog :=
  firstApp_mod n _ prog (fun _ h => dvd_modulus h)

/-- A generalized Collatz map in Conway form: on residue `r = n % m` multiply by
`num r / den r`. `halt r` marks residue classes treated as halting. -/
structure GenCollatz where
  m : ℕ
  num : ℕ → ℕ
  den : ℕ → ℕ
  halt : ℕ → Bool

namespace GenCollatz
/-- The map. -/
def step (g : GenCollatz) (n : ℕ) : ℕ := n * g.num (n % g.m) / g.den (n % g.m)
/-- The map is integral: the division is always exact. -/
def Integral (g : GenCollatz) : Prop := ∀ n, g.den (n % g.m) ∣ n * g.num (n % g.m)
/-- Halting: the orbit enters a halting residue class. -/
def Halts (g : GenCollatz) (n : ℕ) : Prop := ∃ k, g.halt (g.step^[k] n % g.m) = true
end GenCollatz

/-- The generalized Collatz map attached to a FRACTRAN program. -/
def ofFractran (prog : Fractran) : GenCollatz where
  m := modulus prog
  num r := ((firstApp r prog).getD (1, 1)).1
  den r := ((firstApp r prog).getD (1, 1)).2
  halt r := (firstApp r prog).isNone

theorem firstApp_spec {n : ℕ} {l : Fractran} {pq : ℕ × ℕ} (h : firstApp n l = some pq) :
    pq.2 ∣ n * pq.1 := by
  induction l with
  | nil => simp [firstApp] at h
  | cons x l ih =>
    simp only [firstApp] at h
    split_ifs at h with hx
    · cases h; exact hx
    · exact ih h

/-- **FRACTRAN ⊂ generalized Collatz.** The Conway-form map built from `prog`
agrees with the (total) FRACTRAN step everywhere, and is integral. -/
theorem fractran_is_genCollatz (prog : Fractran) :
    (∀ n, (ofFractran prog).step n = fracTotal prog n) ∧ (ofFractran prog).Integral := by
  constructor
  · intro n
    simp only [GenCollatz.step, ofFractran, fracTotal, fracStep]
    rw [← fractran_residue_invariant]
    cases firstApp n prog with
    | none => simp
    | some pq => simp
  · intro n
    simp only [ofFractran]
    rw [← fractran_residue_invariant]
    cases h : firstApp n prog with
    | none => simp
    | some pq => exact firstApp_spec h

theorem fractran_iterate_eq (prog : Fractran) (k n : ℕ) :
    (ofFractran prog).step^[k] n = (fracTotal prog)^[k] n := by
  have : (ofFractran prog).step = fracTotal prog := funext (fractran_is_genCollatz prog).1
  rw [this]

/-- **Exact simulation of halting.** -/
theorem halts_iff (prog : Fractran) (n : ℕ) :
    (ofFractran prog).Halts n ↔ FHalts prog n := by
  unfold GenCollatz.Halts FHalts
  refine exists_congr (fun k => ?_)
  rw [fractran_iterate_eq]
  simp only [ofFractran, fracStep, Option.map_eq_none_iff]
  rw [← fractran_residue_invariant, Option.isNone_iff_eq_none]

/-- **Conway's theorem** (statement only, NOT proved here): FRACTRAN halting is
undecidable (not a computable predicate of the program and the input). -/
def FractranHaltingUndecidable : Prop :=
  ¬ ComputablePred (fun x : Fractran × ℕ => FHalts x.1 x.2)

/-- Undecidability for generalized Collatz maps, indexed by FRACTRAN codes. -/
def GenCollatzHaltingUndecidable : Prop :=
  ¬ ComputablePred (fun x : Fractran × ℕ => (ofFractran x.1).Halts x.2)

/-- **Transfer (proved)**: Conway's FRACTRAN theorem is *equivalent* to undecidability
of residue-class halting for generalized Collatz maps. -/
theorem conway_transfer : FractranHaltingUndecidable ↔ GenCollatzHaltingUndecidable := by
  unfold FractranHaltingUndecidable GenCollatzHaltingUndecidable
  have : (fun x : Fractran × ℕ => (ofFractran x.1).Halts x.2) =
      (fun x : Fractran × ℕ => FHalts x.1 x.2) := funext (fun x => propext (halts_iff _ _))
  rw [this]

/-! ## PRIMEGAME -/

/-- Conway's PRIMEGAME. Started at 2, the powers of 2 it visits are exactly `2^p`,
`p` prime, in increasing order (Conway's theorem; we verify the first few). -/
def primegame : Fractran :=
  [(17,91),(78,85),(19,51),(23,38),(29,33),(77,29),(95,23),(77,19),(1,17),(11,13),
   (13,11),(15,14),(15,2),(55,1)]

def isPow2 (n : ℕ) : Bool := n != 0 && (n &&& (n - 1)) == 0

theorem primegame_19 : (fracTotal primegame)^[19] 2 = 2 ^ 2 := by decide +kernel
theorem primegame_69 : (fracTotal primegame)^[69] 2 = 2 ^ 3 := by decide +kernel
theorem primegame_280 : (fracTotal primegame)^[280] 2 = 2 ^ 5 := by decide +kernel
theorem primegame_707 : (fracTotal primegame)^[707] 2 = 2 ^ 7 := by decide +kernel

/-- No power of 2 is visited strictly between steps 1 and 19. -/
theorem primegame_first_pow2 : ∀ k < 19, 0 < k → isPow2 ((fracTotal primegame)^[k] 2) = false := by
  decide +kernel

/-- PRIMEGAME as a generalized Collatz map: its modulus. -/
theorem primegame_modulus : modulus primegame = 91*85*51*38*33*29*23*19*17*13*11*14*2*1 := by
  decide

end CollatzVariants
