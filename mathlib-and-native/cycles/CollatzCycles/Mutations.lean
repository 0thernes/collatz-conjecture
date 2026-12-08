import CollatzCycles.Cycles

/-!
# Mutation / regression tests (red-team Part D)

The generic lemma `cycle_bounds` must be CONSISTENT with known cycles of other maps,
and the trivial 3x+1 cycle must not be excluded.
-/

namespace Collatz

/-- `5x+1` has the nontrivial cycle 13 → 33 → 83 → 208 → 104 → 52 → 26 → 13
(`p = 7`, `k = 3` odd terms). -/
theorem five_cycle : (Tg 5)^[7] 13 = 13 ∧
    ((Finset.range 7).filter (fun j => (Tg 5)^[j] 13 % 2 = 1)).card = 3 := by decide

/-- The generic bounds hold for it (5^3 = 125 < 128 = 2^7; 2^7·13^3 ≤ 66^3), so the
lemma is consistent with a genuine nontrivial cycle, as it must be. -/
theorem five_cycle_bounds : 5 ^ 3 < 2 ^ 7 ∧ 2 ^ 7 * 13 ^ 3 ≤ (5 * 13 + 1) ^ 3 := by norm_num

/-- The `5x+1` cycle has minimum 13 and `2^7 · 13^3 ≤ 66^3`: the analogue of the
`checkK` certificate FAILS for `a = 5` at `V = 13` — the exclusion argument is not
multiplier-blind. -/
theorem five_check_fails : ¬ ((5 * 13 + 1) ^ 3 < 2 ^ 7 * 13 ^ 3) := by norm_num

/-- `3x+1` trivial cycle passes `cycle_bounds`: 3 < 4 and 4·1 ≤ 4. -/
theorem trivial_cycle_bounds : 3 ^ 1 < 2 ^ 2 ∧ 2 ^ 2 * 1 ^ 1 ≤ (3 * 1 + 1) ^ 1 := by norm_num

end Collatz
