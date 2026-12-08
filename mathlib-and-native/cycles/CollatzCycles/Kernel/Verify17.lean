import CollatzCycles.Verify
namespace Collatz
set_option maxRecDepth 1000000

/-! Kernel-checked in 8 chunks of `2^14` (one declaration each, to bound kernel memory). -/
theorem chunk0 : allIn 400 (0 * 2^14) (2^14) = true := by decide +kernel
theorem chunk1 : allIn 400 (1 * 2^14) (2^14) = true := by decide +kernel
theorem chunk2 : allIn 400 (2 * 2^14) (2^14) = true := by decide +kernel
theorem chunk3 : allIn 400 (3 * 2^14) (2^14) = true := by decide +kernel
theorem chunk4 : allIn 400 (4 * 2^14) (2^14) = true := by decide +kernel
theorem chunk5 : allIn 400 (5 * 2^14) (2^14) = true := by decide +kernel
theorem chunk6 : allIn 400 (6 * 2^14) (2^14) = true := by decide +kernel
theorem chunk7 : allIn 400 (7 * 2^14) (2^14) = true := by decide +kernel

/-- All `1 ≤ n < 2^17 = 131072` reach 1 (kernel evaluation, no native_decide). -/
theorem verified_2_17 : VerifiedBelow (2 ^ 17) := by
  have h : ∀ i < 8, allIn 400 (i * 2^14) (2^14) = true := by
    intro i hi
    interval_cases i
    exacts [chunk0, chunk1, chunk2, chunk3, chunk4, chunk5, chunk6, chunk7]
  have := descent_of_chunks 400 (2^14) 8 h
  exact reaches1_of_descent (2 ^ 17) (fun n h1 h2 => this n h1 (by norm_num at h2 ⊢; omega))
end Collatz
