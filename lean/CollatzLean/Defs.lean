module

-- SPDX-License-Identifier: MIT

/-!
# CollatzLean.Defs — Minimal Trusted Definitions

Pure Lean 4 definitions (no Mathlib dependency) for the Collatz Conjecture formalization:
shortcut map `T`, sibling `3n-1` map `TMinus`, parity words, affine intercepts, periodic spines,
orbit products. Originally developed in The Unsolved Mathematics Atlas.

Every definition is intentionally elementary and `@[expose]`d so a mathematician can audit
statement fidelity against the literature quickly.
-/

namespace CollatzLean

-- ============================================================================
-- 1. Collatz shortcut map T and sibling 3n-1 shortcut map TMinus
-- ============================================================================

/-- Shortcut Collatz map on `Int`: `x / 2` if even, `(3x + 1) / 2` if odd. -/
@[expose] public def T (x : Int) : Int :=
  if x % 2 == 0 then x / 2 else (3 * x + 1) / 2

/-- Sibling `3n - 1` shortcut map on `Int`: `x / 2` if even, `(3x - 1) / 2` if odd. -/
@[expose] public def TMinus (x : Int) : Int :=
  if x % 2 == 0 then x / 2 else (3 * x - 1) / 2

/-- `d`-fold iteration of a map `f : Int → Int`. -/
@[expose] public def iter (f : Int → Int) : Nat → Int → Int
  | 0, x => x
  | d + 1, x => iter f d (f x)

/-- Parity bit of an integer: `false` (0) if even, `true` (1) if odd. -/
@[expose] public def parityBit (x : Int) : Bool :=
  x % 2 != 0

/-- Length-`d` parity word of `x` under `f`: bit `i` is `parityBit (iter f i x)`. -/
@[expose] public def parityWord (f : Int → Int) : Nat → Int → List Bool
  | 0, _ => []
  | d + 1, x => parityBit x :: parityWord f d (f x)

/-- Count of odd steps (`true` bits) in a parity word. -/
@[expose] public def wordOddCount : List Bool → Nat
  | [] => 0
  | b :: bs => (if b then 1 else 0) + wordOddCount bs

/-- Number of odd steps in the first `d` iterates of `x` under `f`. -/
@[expose] public def oddCount (f : Int → Int) (d : Nat) (x : Int) : Nat :=
  wordOddCount (parityWord f d x)

/-- Exact affine intercept `c(w)` for a parity word `w` under `T`:
    satisfies `2^|w| · T^|w|(x) = 3^(wordOddCount w) · x + wordIntercept w`. -/
@[expose] public def wordIntercept : List Bool → Int
  | [] => 0
  | false :: ws => 2 * wordIntercept ws
  | true :: ws => (3 : Int) ^ (wordOddCount ws) + 2 * wordIntercept ws

/-! ### Orbit products (v0.11.0, Eliahou-style cycle bounds) -/

/-- Product of the odd elements among the first `d` iterates `x, T x, …, T^{d-1} x`. -/
@[expose] public def oddOrbitProd : Nat → Int → Int
  | 0, _ => 1
  | d + 1, x => (if parityBit x then x else 1) * oddOrbitProd d (T x)

/-- Product of `3 x_i + 1` over the odd elements among the first `d` iterates. -/
@[expose] public def oddOrbitLiftProd : Nat → Int → Int
  | 0, _ => 1
  | d + 1, x => (if parityBit x then 3 * x + 1 else 1) * oddOrbitLiftProd d (T x)

/-- Product of the even elements among the first `d` iterates. -/
@[expose] public def evenOrbitProd : Nat → Int → Int
  | 0, _ => 1
  | d + 1, x => (if parityBit x then 1 else x) * evenOrbitProd d (T x)

/-- Product of all of the first `d` iterates. -/
@[expose] public def orbitProd : Nat → Int → Int
  | 0, _ => 1
  | d + 1, x => x * orbitProd d (T x)

/-- Rotate a parity word one step left: `b :: ws ↦ ws ++ [b]`. -/
@[expose] public def rotateWord : List Bool → List Bool
  | [] => []
  | b :: ws => ws ++ [b]

/-- `k`-fold rotation of a parity word. -/
@[expose] public def rotateWordN : Nat → List Bool → List Bool
  | 0, w => w
  | k + 1, w => rotateWordN k (rotateWord w)

/-- `i`-th bit of the infinite periodic extension `w^∞` (`false` fallback if `w = []`). -/
@[expose] public def periodicBit (w : List Bool) (i : Nat) : Bool :=
  w.getD (i % w.length) false

/-- Length-`k` slice of the infinite periodic word `w^∞` starting at offset `start`. -/
@[expose] public def periodicPrefixFrom (w : List Bool) (start : Nat) : Nat → List Bool
  | 0 => []
  | k + 1 => periodicBit w start :: periodicPrefixFrom w (start + 1) k

/-- Length-`k` prefix of the infinite periodic parity word `w^∞`. -/
@[expose] public def periodicPrefix (w : List Bool) (k : Nat) : List Bool :=
  periodicPrefixFrom w 0 k

/-- Exact cleared-denominator periodic spine denominator `D(w) = 2^|w| - 3^(o(w))`
    (strictly odd whenever `|w| ≥ 1`). -/
@[expose] public def spineDenom (w : List Bool) : Int :=
  (2 : Int) ^ w.length - (3 : Int) ^ (wordOddCount w)

/-- Zero-workspace reversible catalytic register evaluation of the Collatz cylinder affine law:
    borrows an arbitrary pre-filled catalyst `cat`, accumulates `T^d(2^d q + r)` into `acc`,
    and uncomputes `cat` identically back to its initial value. -/
@[expose] public def catCollatzStep (d : Nat) (q r acc cat : Int) : Int × Int :=
  let c1 := cat + (3 : Int) ^ (oddCount T d r) * q
  let c2 := c1 + iter T d r
  let acc1 := acc + c2
  let acc2 := acc1 - cat
  let c3 := c2 - iter T d r
  let c4 := c3 - (3 : Int) ^ (oddCount T d r) * q
  (acc2, c4)

end CollatzLean
