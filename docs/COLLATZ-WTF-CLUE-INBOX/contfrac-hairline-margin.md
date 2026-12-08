# The 2^71 certificate clears its inequality by about 1.3·10^-11 bits

**Evidence: PROVED** (the inequality is kernel-checked). The margin size is **COMPUTED**.

Plain description: The key inequality 2^p · L^q > (3L+1)^q, with p = 10,439,860,591, q = 6,586,818,670 and
L = 2^71+1, holds by a relative margin of only about 9·10^-12. The certificate survives anyway: 128-bit interval
mantissas lose about 2^-120 over 33 squarings. In the 2^40 case the margin is about 10^-8 bits, and at 2^18 it is about 10^-3 bits.

Why a clue: each staircase step is chosen at the edge where it barely works. The certificates are tight by construction:
"just barely true" Diophantine facts about 2^a against 3^b, the same near-misses that make Collatz cycles hard to rule out.
