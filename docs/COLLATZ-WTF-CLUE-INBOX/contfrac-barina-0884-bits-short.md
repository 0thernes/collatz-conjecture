# Barina's 2^71 buys nothing over 2^67.56: the next jump needs about 2^71.884

**Evidence: COMPUTED** (300-digit decimal arithmetic, `scripts/thresholds.py`). The 2^71 bound itself is PROVED in Lean.

Plain description: Under this method the provable cycle bound is a staircase in log₂B. Any B from about 2^67.56
up to 2^71.88 gives the same 72,057,431,991 odd steps. Pushing verification to about 4.36·10^21 ≈ 2^71.884
(about 1.85 times Barina's 2^71) would move the bound to 137,528,045,312 odd steps (period about 2.18·10^11).
After that the next step needs about 2^75.43.

Why a clue: the verification frontier sits 0.884 bits below a staircase edge. Steps are sparse where the
continued fraction of log₂3 has large partial quotients (23 at 15601, 55 at 10,590,737), which is why Eliahou's 2^40 result
held up for so long.
