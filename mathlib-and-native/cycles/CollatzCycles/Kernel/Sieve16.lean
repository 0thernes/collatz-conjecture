import CollatzCycles.Sieve
namespace Collatz
set_option maxRecDepth 1000000
/-- Survivor counts of the mod-`2^k` descent sieve (kernel). -/
theorem survivors_count_kernel :
    (survivors 6).length = 8 ∧ (survivors 8).length = 19 ∧ (survivors 10).length = 64 ∧
    (survivors 12).length = 226 ∧ (survivors 14).length = 734 ∧
    (survivors 16).length = 2114 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> decide +kernel
end Collatz
