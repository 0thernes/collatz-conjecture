# Variants angle — clue log (Mathy HumanLean, variants)

## 1. Negative 3x+1 = positive 3x−1, exactly
Plain words: running 3x+1 on −n is the same as running 3x−1 on n, with a minus sign. So the three "negative" cycles (−1, −5, −17) are literally the three known 3x−1 cycles (1, 5, 17).
Evidence: PROVED in Lean (`C3_iterate_neg`, `C3m_period_17` derived from `C3_period_neg17`).
Why a clue: any 3x+1 proof that never uses n > 0 would also kill 3x−1, which has 3 cycles. Positivity must be load-bearing.

## 2. The −17 cycle has length 18 and the 5x+1 cycles at 13 and 17 both have length 10
Plain words: exact minimal periods, checked by the kernel: −1 (2), −5 (5), −17 (18); 5x+1: 1 (7), 13 (10), 17 (10). The cycles are pairwise disjoint.
Evidence: PROVED in Lean (`C3_period_neg17`, `C5_period_13`, `C5_period_17`, `*_disjoint`).
Why a clue: sanity-filter witnesses. Two different 5x+1 cycles of the same length 10 means cycle length alone can't separate cycles.

## 3. 5x+1 orbit of 7 blows past 10^60 in 2000 steps
Plain words: under 5x+1 the number 7 just keeps climbing (70 digits after 2000 steps). Nobody can prove it diverges.
Evidence: PROVED in Lean as a finite fact (`C5_seven_escapes`); divergence is HEURISTIC (5/4 > 1 drift).
Why a clue: 5x+1 shows the parity/drift heuristic is right in the other direction (growth) yet still unprovable. Divergence-proving tools are missing for *both* maps.

## 4. Every parity pattern is realised, by exactly one 2-adic integer
Plain words: pick any infinite list of even/odd. There is exactly one 2-adic integer whose Collatz run follows that list. Finite version: each length-k pattern is hit by exactly one residue mod 2^k.
Evidence: PROVED in Lean (`terras_bijective`, `parSeq_bijective`, built with `PadicInt.lift`).
Why a clue: parity patterns alone carry no obstruction; ALL the difficulty is in which 2-adic integers are ordinary positive integers. Collatz ⇔ the conjugacy maps ℤ⁺ into a thin set (Bernstein–Lagarias: Q(ℤ⁺) ⊂ ⅓ℤ form). Attacks have to use integrality or positivity.

## 5. 2-adic fixed points are only 0 and −1
Plain words: in ℤ₂ the shortcut map fixes only 0 and −1 (−1 being the "negative cycle" seen 2-adically).
Evidence: PROVED in Lean (`T2_fixed_iff`).
Why a clue: ℤ₂ cycles are all forced by parity patterns (periodic patterns ↦ rational 2-adic points). A positive cycle is a periodic pattern whose rational point happens to be a positive integer.

## 6. FRACTRAN is literally a generalized Collatz map
Plain words: which instruction of a FRACTRAN program fires depends only on n mod (product of denominators). So every program is a "Collatz-like" map, and halting = hitting a residue class. Conway's undecidability transfers exactly.
Evidence: PROVED in Lean (`fractran_residue_invariant`, `fractran_is_genCollatz`, `halts_iff`, `conway_transfer`). Conway's theorem itself: PUBLISHED CLAIM (stated as a Prop, not proved).
Why a clue: the general class is as hard as any computer program. A Collatz proof has to use something specific to (3n+1)/2 that universal maps lack.

## 7. PRIMEGAME computes primes, checked by the kernel
Plain words: Conway's 14-fraction program started at 2 visits 2^2, 2^3, 2^5, 2^7 at steps 19, 69, 280, 707, and no power of 2 before step 19.
Evidence: PROVED in Lean (`primegame_19` … `primegame_707`, `primegame_first_pow2`).
Why a clue: a mod-M affine map can encode prime generation. Generalized Collatz dynamics can be arbitrarily intricate.

## 8. Tooling weirdness
- Plain `decide` hit maxRecDepth on PRIMEGAME runs; `decide +kernel` checks them instantly. A 2000-step 5x+1 iterate needs `maxRecDepth 100000`.
- Checking "every |n| ≤ 1000 enters a known cycle" by kernel `decide` ran out of memory (exit 137) on a shared 15 GB box; |n| ≤ 300 also failed, |n| ≤ 100 passes (about 25 s). Kernel reduction is a poor brute-force engine; use the compute angle for big ranges.
- I wrote a false bound by mistake (10^20 < C5^[500] 7; the real value has 16 digits) and the kernel rejected it. Good sign the kernel isn't rubber-stamping.
Evidence: COMPUTED (tool behaviour), toolchain Lean v4.33.1 (after the #14576 soundness fix).
