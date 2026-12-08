# Collatz — computational "strange behaviour" angle (REPORT)

Author: Mathy HumanLean compute sub-agent. Box clock: runs 2026-12-04 PST. No git pushes made. All code in `src/`, raw output in `data/`, plots in `plots/`, Lean certificates in `lean/`.
Convention: `T(n)=n/2` (even), `(3n+1)/2` (odd) ("T-steps"); "standard steps" = T-steps + odd steps = OEIS A006577.
**No new records claimed.** All ranges below (exhaustive n < 2^36 ≈ 6.9e10; peaks n < 2^32) are far below Barina's verification (~2^68); they are used as exact cross-checks against OEIS.

## 0. Verified against OEIS (independent cross-checks of my code)
| Check | Result |
|---|---|
| Records of standard steps (n<2^36) vs **A006877/A006878** | all 43 listed terms match (n=1 excluded); my list continues to 63389366646 (1220 steps) |
| Records of dropping time vs **A060412** | 24 record holders <2^36 match exactly (2,3,7,27,703,…,12235060455) |
| Peak records vs **A006884/A006885** | all 26 listed records match; list extended to 43 records (n<2^32): 1410123943 → 7125885122794452160 |
| Surviving residues mod 2^k vs **A076227** | exact DP (k≤600) = brute force (k≤22) = OEIS (k≤39) |
| First-drop (admissible-sequence) counts vs **A100982** | 378 b-file terms match |
| Inverse tree node counts vs **A005186** | first 25 terms match (code goes to depth 106) |
| #n<2^36 with stopping time σ>k vs DP·2^36/2^k | equal for every k≤36 (ratio 1.0000, e.g. k=10: 4294967296) — Terras' theorem in numbers |

## 1. Headline findings (details + evidence tags also in `dossier/inbox/compute.md`)

### 1.1 Plateaus: runs of consecutive integers with *identical* total stopping time — plots/05_equal_steps_plateaus.png, 05b_plateau_growth.png
All n<2^36 scanned. Longest run of consecutive n with the same (S, a) per bit-length: 25b:96, 28b:120, 30b:176, 32b:284, 34b:349, 35b:**449**, 36b:422. Champion: **n = 23,545,148,970 … +448 all take 147 T-steps (218 standard steps)**. Fit: max-plateau ≈ n^0.23. Cause (observed): the block coalesces — T^54 maps the 449 numbers onto 19 distinct values — then all share the same trajectory suffix and the same odd count. Small example verified independently in Python: n=24455681..24455776 (96 numbers, 150 steps each; run stops at 24455777 with 188).
Why interesting: a quantitative "coalescence exponent" ~0.23; any theorem "intervals of width n^c coalesce" would be useful for covering arguments.

### 1.2 Total-steps S has exact holes (comb) — plots/11_S_comb_holes.png
For 36-bit n, values S = 65,73,76,84,92,95,103,111,114,119,122,130,138,… are **never** attained (53 of 340 values in 60..400). Hole spacing follows 8/3 patterns ≈ 5·log2 3 and 12·log2 3. P(S mod 8) modulated by ±25% at every bit-length ≥20. Explanation (heuristic): S − a·log2 3 ≈ log2 n + O(1), so S is quantised by the integer odd-count a; exact hole set not derived.

### 1.3 Step-count distribution vs the coin-flip model — plots/03, 04
Asymptotically excellent (random 64/256/1024-bit n: std(S)/sqrt(ln n)= 9.96/10.07/10.10 vs theory 10.07; mean S/ln n → 6.97–7.01 vs 6.952; odd-step frequency 0.4944–0.5042; run lengths geometric with mean 2.001; 3-gram frequencies within 1e-3 of 1/8; pooled lag-1 parity correlation −0.001±0.0012). BUT exhaustive n<2^36 shows lighter tails than a coin-flip Monte-Carlo: skew 0.656 vs MC 0.870, excess kurtosis 0.665 vs 1.235, var/ln n 95.8 vs 101.4, mean 169.9 vs 173.3 (data/rw_model_mc.json). Skew/kurtosis *plateau* from 26–36 bits instead of decaying. Lag-1 correlation does not explain it (UNRESOLVED; may be finite-size). The S distribution is right-skewed, inverse-Gaussian-like (tail within ~×2 of IG at 4–6σ; Gaussian is wrong by 10^8 at 600 steps), and 0.117% of mass lies beyond +4σ.

### 1.4 Records are 4–5× more extreme than typical — plots/01
Max standard steps/ln n over record holders ≈ 52.8 (n=63728127, 949 steps) vs typical 10.41; at 2^36 the record is 1220 steps vs mean ≈ 250. Structured families: 2^k−1 needs ≈13 steps per bit (2× typical) but (4^k−1)/3 only 2 per bit; 2^k+1 ≈ typical. Record holders come in doubled pairs (n,2n).

### 1.5 Max excursion — plots/09
n=27 still holds the maximum of ln(peak)/ln n = 2.77 among all n<2^32. peak/n² record: 13.83 at n=319804831 (peak 1.414e18) beating 27 (12.66). 43 peak records.

### 1.6 The classic mod-2^k sieve — plots/06, 02
Unresolved (surviving) residues s(k): 1,1,1,2,3,4,8,13,19,38,64,128,226,367,734,1295,2114,4228,7495,… (A076227), s(25)=286581, s(39)=1934757182. s(k)/2^k = 0.0058 at k=40; log2 s(k)/k = 0.9325 at k=600 → H(log_3 2)=0.9500 slowly. **New exact rule (found, verified k≤600)**: s(k)=2s(k−1) iff ceil(k·log_3 2)=ceil((k−1)·log_3 2); density of those k = 1−log_3 2 = 0.3691. Easy to prove (threshold a_min(k) unchanged ⇒ both children survive).
Terras' theorem in data: σ(n)≤k ⟺ class n mod 2^k has dropped, for every n≥2 (0 exceptions for k≤16 exhaustively; counts exact for k≤36 at n<2^36).

### 1.7 Inverse tree (A005186) — plots/07
Depth ≤106 exhaustive (a(106)=39,104,443,801). Growth λ=1.2637637 (a(d)/a(d−1) stable to 7 digits). Fraction of two-child nodes → λ−1 = 0.2638 (not 1/3). Nodes split 1/3,1/3,1/3 over residues mod 3 at every depth (dev <3e-7).

### 1.8 qx+d cycle zoo — plots/08
d odd |d|≤199, starts |n|≤30000 (q=3,5,7) / ≤20000 (q=9..17); also 3x±1 to |n|≤2·10^7, 5x+1, 7x+1 to 5e6–1e7.
- 3x+1: exactly the 4 known cycles (1; −1; −5; −17); basin counts of starts: 20,000,000 / 6.5e6 / 6.5e6 / 6.96e6 with 0 escapes/unresolved among 4·10^7 starts.
- 5x+1: cycles from 1 (len 5 T-steps), 13 (7), 17 (7), −1 (2); 99.0% of 10^7 starts escape above 2^100 (heuristic divergence). 7x+1: only {1} (len 3).
- Escape fraction rises with q: 93.0% (q=5), 98.6% (7), 99.56% (9), ≥99.8% (11–17).
- 3x+d for other d has many cycles: **d=±139: 36 primitive cycles**, ±23: 11, ±193: 10, ±13: 9 (a block of 8 cycles of length 8), longest primitive q=3 cycle: 141 T-steps. Total 522 primitive q=3 cycles found. (Search window limited; cycles with larger elements are missed.)

## 2. Lean-able facts (see `lean/ModDescent.lean`, core Lean only, compiles with `lean ModDescent.lean`, ~20 s)
Proved by `decide +kernel` in that file:
1. `surv k` (= number of residues mod 2^k not dropped within k steps) = A076227 for k=1..14 (1,1,2,3,4,8,13,19,38,64,128,226,367,734).
2. Explicit surviving-residue lists mod 2^6, 2^8, 2^10 (`survList_6/8/10`) — 8, 19, 64 residues.
3. Finite Terras theorem `terrasOK 6/8/10`: for all 2≤n≤2^k+1, (dropping time ≤k) ⟺ class dropped.
4. Finite verification: every 2≤n<4096 has dropping time ≤100 (`drop_lt_4096`).
Candidates (not yet in Lean): (a) general lemma T^[k](2^k·q+r)=3^{a(r)}·q+T^[k](r) (Terras affine lemma) ⇒ turns tables into ∀-statements for all n; (b) doubling lemma s(k+1)=2s(k) when a_min(k+1)=a_min(k); (c) cycle completeness for 3x+d: "no cycles with |n|≤N other than listed" by decide, small N,d; (d) A005186 recursion count lemma a(d+1)=a(d)+#{m at depth d: m≡4 mod 6, m>4}, giving λ bounds; (e) exact statement of the 3x+1 cycle list {1,−1,−5,−17} for |n|<10^6 by decide.

## 3. Plots (all in plots/)
01_step_records.png · 02_sigma_tail_vs_sieve.png · 03_S_moments_vs_model.png · 04_S_distribution_tails.png · 05_equal_steps_plateaus.png · 05b_plateau_growth.png · 06_sieve_survivors.png · 07_inverse_tree.png · 08_cycles_qx_plus_d.png · 09_peak_records.png · 10_parity_statistics.png · 11_S_comb_holes.png

## 4. Reproduce
`gcc -O3 -march=native -fopenmp -o scan src/scan.c -lm && OMP_NUM_THREADS=6 ./scan 36` (~10 min on loaded box; writes data/hist_*, records_*, runhist) · `peak 32` (75 s) · `invtree 106` (5 min) · `cycles q dmin dmax L maxsteps` · `python3 src/sieve.py 600` · `src/parity_stats.py` · `src/parity_acf.py` · `src/rw_model.py` · `venv/bin/python src/analyze_scan.py; src/analyze_other.py`.
OEIS snapshots in `oeis/`.

## 5. Caveats
- Escape (|x|>2^100) is a heuristic divergence indicator, not a proof.
- Plateau and tail statistics are for n<2^36; extrapolations are speculative.
- Per-run histogram caps run length at 4095 (not reached). Thread-local record lists are merged and filtered; matches A006877 confirm correctness.
- The explanation of comb holes (1.2) and the skew deficit (1.3) are heuristic/unresolved.
