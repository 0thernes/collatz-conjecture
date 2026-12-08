# Compute-angle clues (Mathy HumanLean sub-agent) — appended 2026-12-04 PST

## Long plateaus of consecutive integers with IDENTICAL total stopping time
- What: n=24455681..24455776 (96 consecutive integers) all have exactly 150 T-steps / 229 standard steps / 79 odd steps to reach 1, though their trajectories do NOT merge until the very last values (first common value 20 at step 144). Run ends exactly at 24455777 (188 steps). Up to 2^28 the longest such run is 120 (start 136696632, 162 T-steps).
- Evidence: COMPUTED (C scan src/scan.c to 2^26/2^28, independently re-verified in Python for the 96-run).
- Why a clue: steps(n) is a function of ~log n and the odd-count; such blocks suggest a coarse-grained "height function" that is locally constant over intervals ~100 wide, i.e. strong hidden regularity in total stopping time vs. a naive random-walk model (which predicts plain Gaussian-width noise between neighbours). Run-length growth vs log n is being tabulated (data/runhist_S.csv).

## Surviving mod-2^k residues = A076227, doubling coincidences
- What: exact DP gives survivors 1,1,1,2,3,4,8,13,19,38,64,128,226,367,734,1295,2114,4228,... Several terms are exactly 2x the previous (19->38, 64->128, 367->734, 2114->4228, 7495->14990...). Growth ratio tends to ~1.919 (2^0.9495 ~ 1.931 entropy limit, slow poly correction).
- Evidence: COMPUTED (k<=600 by DP, k<=22 by brute force, matches OEIS A076227 40 terms and first-drop counts match A100982 for 378 terms).
- Why a clue: the doubling happens exactly when a new odd step cannot be placed (floor(k*log2 3) does not jump) — continued-fraction/convergent structure of log2(3) controls the sieve; 3^a-vs-2^j near-misses (convergents 1,2,5,12,41,53,306,665...) are where Collatz is structurally "tight".

## 3x+d cycle zoo: some d carry dozens of primitive cycles
- What: for map n->n/2 | (3n+d)/2, scanning |n|<=30000, d odd in [-199,199]: d=-139 (and +139 mirror) has 36 primitive cycles; d=+-13 has a block of 8 cycles of length 8 (elements 211..319) — whereas d=1 has just 4 (1 and -1,-5,-17). For q=5,7,9..: 93% (q=5), 98.6% (q=7), >99.6% (q>=9) of starts escape past 2^100; 5x+1 cycles found: 1(len5), 13(len7), 17(len7), -1(len2); 7x+1: only 1.
- Evidence: COMPUTED (src/cycles.c, data/cycles_q*.csv). Escape = |x|>2^100 heuristic only (HEURISTIC divergence).
- Why a clue: Collatz uniqueness is a delicate statement about d=1; the cycle count growth with d shows no Collatz-specific "ceiling" except via the pinned arithmetic of 3^a/2^j. Good for a Lean statement: "cycle list for 3x+d is complete for small |n|" (decide-able).

## 7x+1 / 5x+1 divergence mismatch
- What: 7x+1 has essentially NO nontrivial positive cycles below 5e6 (only the fixed point 1, basin 474 of 10^7 starts); 5x+1 basin of cycles ~1%; a vanishing but nonzero set of "non-escaping" starts.
- Evidence: COMPUTED. Why: shows how thin the set of Collatz-like convergences becomes as q rises: a natural measure for "3 is the critical multiplier" (drift ln(q/4)/2 <0 iff q<4).

## MONSTER PLATEAU: 449 consecutive integers with identical total stopping time
- What: exhaustive scan of all n < 2^36 (6.87e10): n = 23545148970 .. +448 (449 consecutive integers) all need exactly 147 T-steps (218 standard steps) to reach 1. Longest plateau grows with n: 7(2^10), 40(2^20), 96(2^25), 120(2^28), 176(2^30), 255+(2^32+), 449 (≈2^34.5) -> roughly n^0.2-0.25. Plateau lengths are NOT geometric-looking noise; they behave like a heavy tail.
- Evidence: COMPUTED (src/scan.c, OpenMP, all n<2^36; 96-plateau at 24455681 independently verified in Python). Beginning of the plateau is not a trajectory merge (trajectories only meet at the very end).
- Why a clue: total stopping time on an interval of width ~n^0.25 is constant => a hidden "coarse" structure (steps ≈ function of 3^a/2^j landing windows). Any proof of convergence for an interval of n with equal (a,S) could be an induction-friendly invariant; also suggests plateaus of length ≫ any polylog(n) exist: ask whether plateaus can be arbitrarily long (Terras-type results give length 2^k at fixed parity-prefix but not equal TOTAL steps).

## Step-count distribution is NOT the coin-flip model: lighter tails, plateauing skew
- What: for 36-bit n, T-steps S has mean 169.92, var 2360.5, skew 0.656, excess kurtosis 0.665. A Monte-Carlo of the pure coin-flip random walk (x->x+ln1.5 or x-ln2, same start law) gives mean 173.3, var 2517, skew 0.870, kurtosis 1.235 (analytic IG: 0.875/1.28). Real skew/kurtosis plateau around 0.66 from 26 to 36 bits instead of decaying like 1/sqrt(ln n).
- Evidence: COMPUTED (all n<2^36 histogram by bit-length vs MC data/rw_model_mc.json; HEURISTIC interpretation).
- Why a clue: real Collatz is MORE regular than random — shorter right tail than independent coin flips, i.e. negative correlations between parity choices (anti-clustering of long odd runs). That anti-correlation is exactly what a conjecture-proving invariant could exploit (it kills the heavy tail that would permit divergent orbits).
- (note also: S/ln n converges to 6.952 slowly from BELOW: 6.894 at 36 bits.)

## Max-excursion: n=27 still holds log(peak)/log(n) = 2.77 up to 2^32; peak/n^2 record at 319804831
- What: among all n<2^32, the maximum of ln(peak)/ln(n) is at n=27 (peak 9232; 2.77), nothing beats it. Record peak/n^2 = 13.83 at n=319804831 (peak 1.414e18) beating 27 (12.66). 43 peak records (26 match A006884/A006885 exactly).
- Evidence: COMPUTED (src/peak.c all odd n<2^32).
- Why a clue: excursions look bounded by ~ n^2-ish scale (Terras/Crandall heuristic) — max exponent decreasing means no "polynomially larger" climbs in range.

## CORRECTION / refinement of the "lighter tails" clue (parity correlations)
- What: I speculated lag-1 parity anticorrelation explains thinner step-count tails. Test (3000 random 256-bit n, pooled over 5 trajectory phases, 7.4e5 pairs each): lag-1 parity correlation = -0.0013, -0.0018, -0.0010, -0.0007, +0.0016 (SE ~0.0012) => consistent with ZERO. Odd-step frac 0.4944-0.5042. So the mismatch with the coin-flip model (var(S)/ln n = 95.8 vs 101.4 predicted, skew 0.66 vs 0.87) is NOT a lag-1 effect; the 5.5% variance deficit needs summed small correlations at many lags (sum rho_k ≈ -0.028) or a different mechanism. Large-n limit: std(S)/sqrt(ln n) = 9.96 (64b), 10.07 (256b), 10.10 (1024b) vs theory 10.07 — i.e. asymptotically random-model; the deficit seems a finite-size effect that shrinks with bits... but skew/kurtosis plateau claim stands ONLY for n<2^36.
- Evidence: COMPUTED (src/parity_acf.py, src/parity_stats.py). Interpretation HEURISTIC/UNRESOLVED.
- Why a clue: tells us the "random model" is excellent in aggregate; any genuine Collatz structure (plateaus!) sits at small scale in neighbours' correlation, not in single-trajectory parity statistics.

## EXACT RULE for the sieve doubling (corrects my earlier guess about log2 3 convergents)
- What: surviving residues s(k)=A076227(k) satisfy s(k)=2*s(k-1) EXACTLY for every k<=600 with ceil(k*log_3 2)=ceil((k-1)*log_3 2) (matched 599/599 k), i.e. when the minimum number of odd steps a_min(k)=ceil(k*ln2/ln3) needed to stay "above" does not increase (k=3,6,9,11,14,17,19,22,25,...). Density of doubling k = 1 - log_3 2 = 0.3691 (measured 0.36895 up to 600). At the other k, s(k)=2s(k-1)-N where N = survivors at a=a_min sitting exactly on the boundary (ratios 1.33,1.5,1.625,...->~1.92).
- Evidence: COMPUTED k<=600 (src/sieve.py data/sieve_dp.json); the doubling direction is a short PROVABLE lemma (even-step child survives iff a>=a_min(k)); not yet in Lean.
- Why a clue: the sieve is a lattice-path (ballot-type) count along slope log_3 2 -> number of unresolved classes is governed by an irrational rotation by log_3 2 (Beatty sequence). A clean Lean lemma: s(k+1)=2*s(k) whenever a_min(k+1)=a_min(k). The hard part of Collatz is exactly the exponentially-large surviving set 2^(0.9495k).

## 5x+1 / 3x+d: odd-step fraction of ALL small cycles hugs ln2/ln3 only via d/n term
- What: all 522 primitive 3x+d cycles found (|d|<=199, |n|<=30000, longest 141 T-steps) have odd-fraction in a band around 0.63 (=ln2/ln3); d=+-139 has 36 distinct primitive cycles, d=+-23: 11, d=+-193: 10 (d=1: 4). 
- Evidence: COMPUTED. Why: Steiner/Simons-de Weger-type cycle analysis predicts cycles of length L have a/L ≈ ln2/ln3 plus O(1/L); the zoo shows many near-misses exist for d>1 but none for d=1 beyond (1,2).
