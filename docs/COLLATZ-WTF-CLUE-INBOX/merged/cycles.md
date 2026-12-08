
## [cycles] Sieve survivor counts exactly DOUBLE at certain levels (dead levels)
- **What:** Count residues mod 2^k that are NOT certified to descend: k=1..24 → 1,1,2,3,4,8,13,19,38,64,128,226,367,734,1295,2114,4228,7495,14990,27328,46611,93222,168807,286581 (OEIS A076227). At k = 3,6,9,11,14,17,19,22 the count exactly doubles: no residue class at all gets resolved at that level.
- **Evidence:** PROVED in Lean (kernel `decide`) for k = 1–6, 8, 10, 12, 14, 16. k = 18, 20, 22 use native_decide. k = 23–24 were only COMPUTED in Python. The explanation (a stopping time must have the form ⌊1 + j·log₂3⌋, so other levels are dead) is a PUBLISHED CLAIM (Terras/Everett) and is not formalised here.
- **Why it might be a clue:** the sieve runs on the arithmetic of log₂3. Its "dead levels" are the same Beatty-sequence gaps that control cycles. The surviving fraction falls slowly (2.2% at 2^22). Classes like 2^k − 1 (all-ones binary) survive at every level, so a finite sieve can never empty.

## [cycles] Cycle exclusion breaks exactly at semiconvergents of log₂3
- **What:** The elementary min-element argument (2^p·m^k ≤ (3m+1)^k, with 3^k < 2^p) plus "all n < V reach 1" rules out every cycle with ≤ K odd terms. The first k where it FAILS: V=2^10 → k=41; V=2^14 → k=253; V=2^17 → k=971; V=2^24 → k=12276. These are 41 (convergent 65/41), 253 = 41+4·53, 971 = 306+665, 12276 = 306+18·665: convergent/semiconvergent denominators (q_{n-1}+t·q_n) of log₂3 where 2^⌈k·log₂3⌉/3^k is unusually close to 1.
- **Evidence:** COMPUTED (exact integer arithmetic). K = 970 at V = 2^17 is PROVED in Lean with kernel `decide`. K = 12275 at V = 2^24 is PROVED in Lean with native_decide.
- **Why it might be a clue:** cycles are "cheapest" exactly where 2^q ≈ 3^k. Any cycle-free proof has to beat Diophantine approximation of log₂3 (Baker theory), not just the dynamics.

## [cycles] The cycle inequalities do NOT see the multiplier: 5x+1 passes them
- **What:** The generic bounds a^k < 2^p and 2^p·m^k ≤ (a·m+1)^k, PROVED in Lean for any odd a, hold for the genuine 5x+1 cycle 13→33→83→208→104→52→26 (k=3, p=7, 125 < 128). Exclusion for 3x+1 comes only from combining them with the computed bound "all n < V converge".
- **Evidence:** PROVED in Lean (`CollatzCycles/Mutations.lean`).
- **Why it might be a clue:** red-team T2 test. Every elementary cycle argument is multiplier-blind until it uses computation, so a "structural" no-cycle proof that never uses 3 specifically is wrong.
