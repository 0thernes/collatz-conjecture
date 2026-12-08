# The classic cycle-bound numbers fall out of one Farey pair each

**Evidence: PROVED** (Lean, `FormalAtlas/CollatzContFrac.lean`, conditional on the stated verification hypothesis).

Plain description: Feeding a verification bound B into a single best-approximation theorem about log₂3 gives
exactly the famous published numbers, with no case search:
- B = 2^40 gives period ≥ **17,087,915** (Eliahou 1993's number), odd steps ≥ 10,781,274.
- B = 2^60 gives period ≥ 630,138,897, odd steps ≥ 397,573,379.
- B = 2^71 (Barina) gives period ≥ **114,208,327,604** (the number quoted in the literature/Wikipedia), odd steps ≥ 72,057,431,991.
- B = 2^18 (the atlas's own kernel check) gives odd steps ≥ 971 and period ≥ 1539, the same as the old o-by-o search.

Each bound is q + q' for a Farey pair p/q > log₂3 > p'/q', and the period bound is ⌈(q+q')·log₂3⌉.
The famous numbers 17,087,915 and 114,208,327,604 are numerators of best rational approximations to log₂3.

Why a clue: the whole cycle-length frontier is just the continued fraction of log₂3 read off at the scale 1/B.
The cycle problem's "difficulty curve" is the arithmetic of one number.
