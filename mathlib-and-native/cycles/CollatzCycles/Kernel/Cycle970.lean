import CollatzCycles.Cycles
namespace Collatz
/-- Cycle certificates for `V = 2^17`, all `k ≤ 970` (kernel). -/
theorem allK_2_17 : allK (2 ^ 17) 970 = true := by decide +kernel
end Collatz
