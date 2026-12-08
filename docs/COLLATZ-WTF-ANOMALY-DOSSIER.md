# COLLATZ ANOMALY DOSSIER

*A living ledger of every weird outlier, near-miss, ghost, "HUH WAT", and far-out analogy we find while attacking the Collatz (3x+1) conjecture. Started 2026-12-04 (America/Los_Angeles) for Alex Donahue (0thernes). Owner of this file: the dossier worker. Other fronts append through `inbox/` (see "How to add an entry").*

**Why this exists.** Alex's instruction: keep a record of the strange stuff, because it may be a clue. Clues are only useful if we know how much to trust them. So every entry carries an evidence tag, and the woo-woo stays on the record without ever being mistaken for a theorem.

**Nothing here proves or disproves Collatz.** No entry is a proof. Reproducible numerics live in `code/` next to this file (`hunt.py`, `hunt2.py`, `chamberland.py`, `verify_plateaus.py`, `verify_run120.py`, `verify_sieve_rule.py`, `overshoot_table.py`, `refresh_verify.py`, `merge_inbox.py`, with outputs `hunt_output.txt`, `hunt2_output.txt`, `hunt4_output.txt`, `verify_outputs.txt`, `refresh_verify.txt`) plus the compute front's data in `compute/`.

**Stable IDs.** Entry numbers are permanent IDs, not a running order. Entries 1–54 are the first edition; entries 55–60 were added from the first inbox wave; 61 and 62 were added in the 2026-12-04 evening refresh, after all fronts finished. Cross-references use these IDs.

## Evidence legend

| Tag | Meaning |
|---|---|
| **PROVED** | A formal (Lean/Coq) or peer-reviewed theorem, or a finite check that is airtight by direct calculation. |
| **COMPUTED** | Reproducible computation. Code, range, or data file is cited. I re-ran it where I say "reproduced". |
| **PUBLISHED CLAIM** | Someone published it (paper, preprint, wiki, repo). I cite it. I did **not** verify it unless I say so. Unreviewed preprints are labelled as such. |
| **HEURISTIC** | A probabilistic or scaling argument that matches data but is not a theorem. |
| **SPECULATIVE** | Analogy, folklore, or woo. **Flagged as ours unless a source is given.** Never use as evidence. |

Conventions: *standard step* = the 3x+1 / n÷2 map (so 27 takes 111 steps). *T* = the shortcut map n÷2 or (3n+1)÷2 (Terras). *q/K* = number of odd steps, *j/L* = total T-steps. All times are America/Los_Angeles.

## Source files harvested for this edition

- `angles/literature/REPORT.md` (literature map), `angles/redteam/REPORT.md`, `CHECKLIST.md`, `sanity_filter_output.txt` (failed proofs, sanity filter).
- `angles/compute/` (C scans, record CSVs, generalized-cycle CSVs, inverse-tree counts, OEIS pulls), `angles/variants/` (Lean files for negative cycles, 5x+1, 2-adic, FRACTRAN; I did **not** rebuild them), `angles/cycles/` (Lean scaffold; nothing citable yet).
- `inbox/`: first-edition notes (`compute.md` in two batches, `main.md`, `variants.md`) were promoted into entries 5, 11, 13, 14, 22, 26 and 55–60. This refresh (2026-12-04, 11:07 PM America/Los_Angeles) promotes a later `compute.md` and a new `cycles.md`, and harvests main-repo commit `8380c1d` on `0thernes/unsolved-mathematics` (no new `main.md` was in the inbox). New material landed in updates to entries 5, 10, 13, 55, 56, 57 and in new entries **61** (comb holes) and **62** (multiplier-blind cycle bounds). Originals are in `inbox/merged/`. I re-ran the 449-block coalescence, the comb-hole list, the sieve dead-level and 2^k−1 facts, and the semiconvergent arithmetic.
- My own hunt (first edition): WebSearch/WebFetch on Erdős, bbchallenge cryptids, Lagarias/Barina/Rozier–Terracol, holomorphic dynamics, physics papers; plus quick Python on the box. This refresh also used `angles/compute/REPORT.md`, `angles/cycles/README.md`, and the CHANGELOG of commit `8380c1d`.

---

# PART 1. OUTLIERS & RECORDS

### 1. 27: the 111-step flight to 9232 — `COMPUTED`
- **What:** The smallest "famous" hailstone. Starting at 27 the standard map takes **111 steps** (41 odd, 70 even), climbs to a peak of **9232** (342 × 27 ≈ 12.7 × 27²) at step 77, and does not drop below 27 until step 96. Its neighbor 26 reaches 1 in 10 steps.
- **Why it might be a clue:** it is the smallest case where the "descends quickly" expectation fails badly. Peak/n² = 12.66 is huge for such a small n. Whatever mechanism creates 27 (a long run of odd steps early, like parity vector 110111110101...) is the same mechanism we need to bound for large n.
- **Source/code:** `code/hunt.py` (reproduces 111/41/70/9232/step 77/96). Also in `compute/data/records_Std.csv` (27 → 111). The Lean executor reports the shortcut-map version as a kernel-checked witness: `iter T 58 27 ≥ 27` and `iter T 59 27 < 27` (`witness_collatz_verified_hypothesis_B8`, in `lean/NonVacuity.lean` of this repo).
- **Lead to chase:** write 27's parity vector and compare with Terras-bijection residue classes mod 2^k; find all n < 10^6 whose first ~40 parity bits equal 27's.

### 2. The 9232 pile-up: 27 and 97 meet at the same summit — `COMPUTED`
- **What:** 97 also peaks at exactly 9232 (118 steps, 43 odd, 75 even; peak/n² = 0.98). Two very different starts pass through the same summit, so they merge there and share the rest of their flight.
- **Why a clue:** hailstone paths coalesce into a few "rivers". The whole conjecture is "all rivers reach the sea at 1".
- **Source/code:** `code/hunt.py`.
- **Lead to chase:** count how many distinct trajectories remain after k steps among n ≤ 10^7 (the coalescence rate). A coalescence law would be a quantitative form of "everything funnels".

### 3. The delay-record chain and its two cliff jumps — `COMPUTED`
- **What:** Starting values that set new records for steps-to-1 (n ≤ 2^28, from the compute front's exhaustive scan): …626331 (508), **837799 (524)**, 1117065 (527), …36791535 (744), **63728127 (949)**, 127456254 (950), 169941673 (953), 226588897 (956). Beyond the scan, my recomputation gives 670617279 → 986 steps, 9780657630 → 1132 steps. Two cliffs: **25 → 27 jumps the record by 88 steps** (23 to 111), and **36791535 → 63728127 jumps by 205 steps** (744 to 949), by far the biggest jump in the whole 2^28 list (I checked: the next largest are +88 at 25 → 27, +57 at 216367 → 230631 and +52 at 5649499 → 6649279). 63728127 has steps/ln n = 52.8; the average is near 10.
- **Why a clue:** records come in two flavours: a smooth ladder (doubling a record holder adds exactly one step, e.g. 54 = 2·27 and 127456254 = 2·63728127) and rare cliffs. The cliffs mark numbers with an anomalously long "excursion above the typical drift". If records ever stopped following a log-scale law, that would be news.
- **Source/code:** `compute/data/records_Std.csv`, `records_ratio.csv`, `compute/src/scan.c`; `code/hunt.py` for 670617279 and 9780657630. OEIS A006877/A006878 (copies in `compute/oeis/`).
- **Lead to chase:** are the cliffs predictable from parity-vector statistics (a Terras-style large-deviation count)? Fit records vs ln n and test whether 63728127 is a >4σ outlier under the random-walk model.

### 4. Peak records, and a number whose peak is 16 × n² — `COMPUTED`
- **What:** Peak-height records from the scan include 27 → 9232, 9663 → 27,114,424, and **6631675 → 60,342,610,919,632** (a 12.6× leap over the previous record 4,799,996,945,368 at 6416623). My recomputation of **1980976057694848447** gives 1475 steps and a peak of ≈6.4 × 10^37, i.e. **peak/n² ≈ 16.3**, even larger than 27's 12.7. The compute front's exhaustive peak scan (all odd n < 2^32) adds: **27 still holds the maximum of ln(peak)/ln(n) = 2.77** (nothing beats it), the **peak/n² record in range is 13.83 at n = 319,804,831 (peak 1.414×10^18)**, beating 27, and there are 43 peak records of which 26 match OEIS A006884/A006885 exactly (contributor's claim, from `compute/src/peak.c`). Lit report: path-record peaks scale like n² (Lagarias–Weiss prediction, supported by Barina's data per the literature front).
- **Why a clue:** the n² ceiling is the empirical "speed of light" for a hailstone's climb. Numbers sitting on it are the closest we have to a runaway.
- **Source/code:** `compute/data/peak_records.csv`, `peak_ratio_records.csv`; `code/hunt.py`. I could not reach Barina's path-records page (timeout), so I have **not** confirmed that 1980976057694848447 is an official record holder; I only recomputed its trajectory.
- **Lead to chase:** pull Barina/Roosendaal peak tables and check whether peak/n² has a finite sup. If it does, that is a candidate lemma: peak(n) ≤ C·n².

### 5. Plateaus: 96, 120 and 449 consecutive integers with the same flight length — `COMPUTED` (reproduced)
- **What:** The compute front's exhaustive scans found long runs of consecutive integers that all take *exactly the same* number of steps to reach 1. I re-ran the three headline runs in Python (`code/verify_plateaus.py`, output in `code/verify_outputs.txt`):
  - **96 integers**, 24,455,681 … 24,455,776: all 229 standard steps (150 T-steps); the run ends at 24,455,777 (291 steps). Their trajectories do **not** merge until the last few values (first common value 20, per the compute front).
  - **120 integers**, 136,696,632 … 136,696,751: all **247** standard steps (162 T-steps); the next integer takes 102. Some members merge early (136,696,634 joins 136,696,632's trajectory after 4 steps; 136,696,635 after 19), others only at step 142 (value 94).
  - **449 integers**, 23,545,148,970 … 23,545,149,418: all **218** standard steps (**147 T-steps**), the longest plateau in the exhaustive scan of every n < 2^36. Neighbors take 244 and 275. I verified every member of the run. **Coalescence (new, and I reproduced it):** under the shortcut map T, the 449 starts collapse as 449 → 267 → 165 → 116 → 86 → 66 → 47 → 33 → 22 → **19 distinct values after T^54** (checks at 6, 12, …, 54 steps). So this plateau is a *coalescence block*: a wide interval is contracted onto a handful of points in O(log n) steps, after which they share the same suffix and the same odd-count.
  - Longest plateau by bit-length of the start (compute front, refined; I did not re-scan the whole range): 25-bit 96, 28-bit 120, 30-bit 176, 32-bit 284, 33-bit 315, 34-bit 349, 35-bit **449** (the record in range), 36-bit 422. Fit: log₂(maxlen) ≈ 0.230·bits + c, i.e. **max plateau ~ n^0.23**, a power law rather than a log. (An earlier note said "255+ at 2^32"; the refined table supersedes that.)
- **Why a clue:** Terras's theorem gives blocks of length 2^k with the same first k *parities*, not the same *total* step count. Equal totals over hundreds of consecutive integers, caused by a measurable many-to-one collapse, mean a coarse-grained "height function" that is constant on intervals of width ~ n^0.23. If intervals of width n^c can be proved to coalesce for some c > 0, that is a covering/density tool in the same spirit as Tao's mixing arguments.
- **Source/code:** `angles/compute/REPORT.md` §1.1, `compute/data/runhist_S.csv`, `compute/src/scan.c` (OpenMP, all n < 2^36), plots `05_equal_steps_plateaus.png` and `05b_plateau_growth.png`; `code/verify_plateaus.py` (step counts) and `code/refresh_verify.py` (T^54 coalescence 449→19). Contributor notes: `inbox/merged/compute.md` and `inbox/merged/compute.3.md`.
- **Lead to chase:** prove a coalescence-length exponent (intervals of width n^c collapse in O(log n) steps); relate plateau length to the 3^q/2^j landing window (entries 8, 55, 61).

### 6. Razor-edge neighbors: 2^k vs 2^k − 1 vs 26 vs 27 — `COMPUTED`
- **What:** 2^100 reaches 1 in 100 steps; **2^100 − 1 takes 1465 steps**. 2^50 − 1 takes 593 (2^50 takes 50). 2^500 − 1 takes 6748. And 26 takes 10 steps while 27 takes 111.
- **Why a clue:** adjacent integers have wildly different fates, yet the *statistics* are uniform. Collatz is the "butterfly effect" in the integers; any proof must be insensitive to this (cannot be monotone in n).
- **Source/code:** `code/hunt.py` (section E7).
- **Lead to chase:** the sequence of delay(2^k − 1) vs k. Does it follow the random-walk mean (~10.4·ln n) within a bounded deviation? Mersenne-type starts are a natural stress test.

---

# PART 2. NEAR-MISSES & NUMBER COINCIDENCES

### 7. 2^8 ≈ 3^5 and 2^19 ≈ 3^12 — `PROVED` (arithmetic)
- **What:** 256 vs 243 (ratio 1.0535). **524,288 vs 531,441** (3^12 / 2^19 = 1.01364; difference 7153). Every Collatz cycle must satisfy n(2^L − 3^K) = Σ 3^{K−1−i}·2^{a_i} (Böhm–Sontacchi), so a cycle needs 2^L and 3^K close.
- **Why a clue:** the only reason 2 and 3 "almost commute" at certain scales is the continued fraction of log₂3. Each near-miss is a place a cycle could cheaply live.
- **Source/code:** `code/hunt.py` (E2). Cycle equation per literature report §1.
- **Lead to chase:** for each near-miss (L,K), enumerate admissible a-sequences and the positive integers they would give; the cycle search becomes a finite problem per convergent.

### 8. The continued fraction of log₂3 and its convergents — `PROVED` (arithmetic) + `COMPUTED`
- **What:** log₂3 = [1; 1, 1, 2, 2, 3, 1, 5, 2, **23**, 2, 2, 1, 1, **55**, 1, 4, 3, …]. Convergents p/q (L=p total, K=q odd): 1/1, 2/1, 3/2, **8/5, 19/12, 65/41, 84/53, 485/306, 1054/665, 24727/15601, 50508/31867, 125743/79335**. |2^L − 3^K|: 13 (8/5), 7153 (19/12), 4.2×10^17 (65/41), 4.0×10^22 (84/53). The huge partial quotients 23 and 55 mean 1054/665 and 24727/15601 are *exceptionally* good approximations (2^L/3^K = 1.00001819 at 24727/15601).
- **Why a clue:** Hercher/Simons–de Weger cycle bounds are fights between Baker-type lower bounds on |L·ln2 − K·ln3| and verification limits. The exceptional convergents (665, 15601) are exactly where those bounds are tightest.
- **Source/code:** `code/hunt.py` (E2); lit report §2.5 (convergents list), Rhin / Laurent–Mignotte–Nesterenko as used by Simons.
- **Lead to chase:** for each exceptional convergent, compute the smallest n a cycle of that shape could have, then compare with Barina's 2^71.

### 9. Paradoxical sequences: all of them sit just under log₂3 — `PUBLISHED CLAIM` + `COMPUTED` (reproduced)
- **What:** Rozier–Terracol (arXiv 2502.00948; Discrete Math. 2026 per the literature front) call a finite T-sequence *paradoxical* if its coefficient 3^q/2^j < 1 (so it "should" shrink) yet T^j(n) ≥ n. Smallest case: **7, 11, 17, 26, 13, 20, 10, 5, 8** (8 steps, q = 5, coefficient 243/256). They report 593 such sequences for starts 7–4614 and none up to 2.8×10^19. **I reproduced 593 (n, j) pairs over 3 ≤ n ≤ 4614** (550 distinct starting values). Then I looked at the (j, q) shapes: only **seven** occur: (65,41) 244×, (46,29) 231×, (73,46) 56×, (27,17) 50×, (8,5) 5×, (92,58) 5×, (54,34) 2×. All have q/j between 0.6250 and 0.6308, just below ln2/ln3 = 0.63093. Four of them, (8,5), (27,17), (46,29), (65,41), are successive mediants between the convergents 8/5 and 19/12 (27/17 = 8/5 ⊕ 19/12, 46/29 = 27/17 ⊕ 19/12, 65/41 = 46/29 ⊕ 19/12).
- **Why a clue:** the "error term" E_j(n) can rescue a sequence only when 3^q/2^j is almost 1, and that happens only on the log₂3 near-misses. Rozier–Terracol say paradoxical behavior "is closely related to the Collatz conjecture" and most likely occurs finitely often. That fits: if infinitely many existed at shape (L,K) with positive remainder, they would approach cycle-like behavior.
- **Source/code:** https://arxiv.org/abs/2502.00948; `code/hunt.py` (E3) and `code/hunt4_output.txt` (shape table). The mediant observation is my own reading of the shape table.
- **Lead to chase:** prove (or Lean-check) that a paradoxical sequence forces (j,q) to be near a convergent; prove finiteness per shape. Terras's stopping-time conjecture (proportion of odd terms decides stopping time) is the conjecture they support.

### 10. How big would a ghost cycle have to be? — `PROVED` (peer-reviewed) / `PUBLISHED CLAIM` for the latest numbers
- **What:** A nontrivial cycle must have at least **92 local minima** (Hercher, J. Integer Seq. 26 (2023), Art. 23.3.5; a corrigendum fixes an inequality in his Thm 21). Eliahou (1993): ≥ 17,087,915 elements at the time. Barina's verification of every n < 2^71 ≈ 2.36×10^21 (finished 2025-01-15; J. Supercomputing 81, art. 810 (2025)) pushes the minimum cycle length to ≥ **355,504,839,929** (Barina §6, as quoted by the literature front). Hercher: verifying to 3·2^69 forces ≥ 1.375×10^11 odd terms; the literature front says that threshold was passed on 2023-11-03. A search-engine summary says Barina's project has extended the verified range to ≈ 2.3923×10^21 (not read on the project page; treat as unconfirmed).
- **Why a clue:** a counterexample cycle would be astronomically long and delicately balanced. "Ghost" is the right word: nothing smaller than 10^11 terms can exist, yet we cannot rule out a cycle at 10^12.
- **Source/code:** literature report §2.5; https://doi.org/10.1007/s11227-025-07337-0 ; https://cs.uwaterloo.ca/journals/JIS/VOL26/Hercher/hercher5.html
- **Machine-checked weaker bounds (this project, not a replacement for Hercher/Barina):** commit `8380c1d` in `0thernes/unsolved-mathematics` proves **o ≥ 971, d ≥ 1539** from a kernel-checked descent through 2^18 (entry 56). The cycles front, with a bigger native-checked V = 2^24, reaches **no nontrivial cycle with ≤ 12,275 odd terms**, and conditionally on Barina's 2^71 bound, no cycle with ≤ 30,000 odd terms (the certificate is said to hold much further in Python). These are weaker than the published figures above and are recorded because they are sorry-free pipelines.
- **Lead to chase:** audit Eliahou/Hercher formalizations on ccchallenge.org (listed "Ready to be audited"); the audit is the highest-value, lowest-cost Lean contribution per the literature front. A continued-fraction lemma would let the Barina hypothesis in `8380c1d` reach the published 10^11-odd-step scale (entry 56).

### 55. The sieve of surviving residues doubles on a Beatty rule; 2^k−1 never dies — `COMPUTED` (rule verified for k ≤ 600) + `PROVED` in Lean for small k (cycles front; not rebuilt by me)
- **What:** Call a residue r mod 2^k a *survivor* if, along the first k T-steps, the coefficient 3^a/2^j never drops below 1 (a = odd steps so far, j = steps so far; `compute/src/brute_surv.py`). The counts are OEIS **A076227**. I re-read the DP through k = 24: **1, 1, 2, 3, 4, 8, 13, 19, 38, 64, 128, 226, 367, 734, 1295, 2114, 4228, 7495, 14990, 27328, 46611, 93222, 168807, 286581**. Exact DP goes to k = 600; brute force agrees through k = 22; the compute REPORT now says the DP also matches OEIS through k = 39 and A100982 first-drop counts for 378 terms. **Exact doubling rule (compute front, which I re-checked on their DP data):** s(k) = 2·s(k−1) *exactly* when ⌈k·log₃2⌉ = ⌈(k−1)·log₃2⌉. It holds for **599 of 599 values k ≤ 600**. Those k have density 1 − log₃2 = 0.3691 (measured 0.36895). The first such **"dead levels"** (no residue class resolved at that k) are **k = 3, 6, 9, 11, 14, 17, 19, 22** (I re-checked each doubles: e.g. 19→38, 64→128, 367→734, 2114→4228, 46611→93222). At the other k, s(k) = 2s(k−1) − N, with ratios tending to ≈ 1.919 (heading toward the entropy limit 2^0.9495 ≈ 1.931, slowly). The surviving fraction is still 2.2% at 2^22 and 1.71% at 2^24.
- **The sieve cannot empty:** **2^k − 1 (the all-ones residue) survives at every level** I checked, k = 1 through 24 (`code/refresh_verify.py`). The cycles front records this as a known fact, checked numerically, not yet in Lean. Combined with entry 6 (2^k−1 has a long flight), it means a finite residue sieve can never certify every class.
- **Lean status (cycles front, not rebuilt by me):** kernel `decide` counts for k = 1–6, 8, 10, 12, 14, 16 (`survivors_count_kernel`: 8, 19, 64, 226, 734, 2114 at even k from 6 to 16); k = 18, 20, 22 use `native_decide` (7495, 27328, 93222). The explanation that a stopping time must have the form ⌊1 + j·log₂3⌋, so other levels are dead, is a published Terras/Everett claim and is not formalised there. The compute front also has a small `ModDescent.lean` covering k ≤ 14.
- **Why a clue:** the number of unresolved classes is a lattice-path (ballot-type) count along slope log₃2, so it is governed by an *irrational rotation* (a Beatty sequence). The hard part of Collatz is exactly that the surviving set stays exponentially large, ≈ 2^{0.9495k}, instead of shrinking. This corrects an earlier compute guess that the doubling tracks convergents: the exact rule is the ceiling/Beatty rule, and the dead levels are the same arithmetic that controls cycle exclusion (entry 56).
- **Source/code:** `compute/src/sieve.py`, `compute/src/brute_surv.py`, `compute/data/sieve_dp.json`, `compute/oeis/A076227.txt`, `angles/compute/REPORT.md` §1.6; `angles/cycles/README.md`; `code/verify_sieve_rule.py` and `code/refresh_verify.py`. Contributor notes: `inbox/merged/compute.md`, `inbox/merged/cycles.md`.
- **Lead to chase:** prove in Lean `s (k+1) = 2 * s k` whenever `a_min (k+1) = a_min k`, and a lemma that 2^k − 1 always survives.


---

### 61. The total-step distribution has exact holes: a comb on a log₂3 lattice — `COMPUTED` (reproduced) + `HEURISTIC` (mechanism)
- **What:** For every 36-bit n (all 2^35 of them, in `hist_S_by_bits.csv`), the total T-step count S *never* takes 53 of the 340 values in 60…400. The first holes are **65, 73, 76, 84, 92, 95, 103, 111, 114, 119, 122, 130, 138, 141, 149, 157, 160, 168, 176, 179, 187, 195, 198, 203, 206, 214, 222, 225, 233, 241, 244, …**. I re-counted: 53 holes, and the claimed prefix matches exactly. Gaps between successive holes run in an **8, 8, 3** (and occasional 5, 3) pattern, close to 5·log₂3 ≈ 7.92 and 12·log₂3 ≈ 19.02. The compute front also reports that P(S mod 8) is modulated by ±25% at every bit-length from 20 to 36, with a phase that shifts with bit-length (I did not re-check the mod-8 modulation).
- **Why a clue:** total steps is essentially a function of the odd-count a and log n. The heuristic (compute front, not derived as an exact hole set) is S − a·log₂3 ≈ log₂ n + O(1), so within a fixed bit-length S is quantised by the integer a. The same continued fraction of log₂3 that controls cycles (entries 8, 56) and the sieve (entry 55) therefore also controls *which stopping times can even occur*. A Lean-able fact: for each fixed bit-length b, the set of attained S is a union of intervals determined by a; exact hole lists for small b are decidable.
- **Source/code:** `angles/compute/REPORT.md` §1.2, `compute/data/hist_S_by_bits.csv`, plot `plots/11_S_comb_holes.png`; my recount is in `code/refresh_verify.py`. Contributor note: `inbox/merged/compute.3.md`. Mechanism tagged **HEURISTIC**.
- **Lead to chase:** derive the exact hole set from S − a·log₂3 ≈ log₂ n + O(1), and formalise the hole list for a small bit-length in Lean.

# PART 3. GHOST CYCLES & MIRROR WORLDS

### 11. Antimatter-style mirror: negative integers have their own cycles −1, −5, −17 — `PROVED`
- **What:** On ℤ, 3x+1 has cycles **(−1, −2)**, **(−5, −14, −7, −20, −10)** and a length-**18** cycle through **−17**, besides the usual 1→4→2. The map satisfies C3(−n) = −C3m(n), where C3m is 3x−1 on positives; so "negative Collatz" *is* 3x−1 on positive integers (cycles 1 (len 2), 5 (len 5), 17 (len 18)). In my run on 1 ≤ |n| ≤ 20000 these were the only cycles, with no divergence candidates.
- **Why a clue:** a proof that works unchanged on −n must be wrong; positivity is essential. The conjecture is not about "iteration of 3x+1" but about the sign. Three attractors in the mirror universe versus one in ours is the central asymmetry.
- **Source/code:** `angles/redteam/sanity_filter_output.txt`; Lean statements `C3_period_neg1/neg5/neg17`, `C3_neg`, `C3_neg_cycles_disjoint` in `angles/variants/CollatzVariants/Cycles.lean` (not rebuilt by me); compute front: cycles over 4×10^7 starts for 3x±1 (`compute/data/cycles_q3_big.csv`).
- **More evidence:** the Lean executor reports kernel-checked mutation regressions: the 5x+1 cycle 13→33→83→208→104→52→26→13 (3 odd steps), the 3x−1 cycle 5→7→10→5 (2 odd steps), and the negative 3x+1 cycles −1 (1 odd step), −5 (2), −17 (7 odd steps, period 11 under T) in `witness_collatz_5x1_short_cycle`, `adv_collatz_odd_step_bound_fails_3nminus1`, `adv_collatz_odd_step_bound_needs_positivity` (not rebuilt by me). Those regressions confirm the odd-step bound of entry 56 uses a = 3 only in the finite descent check and the window table, and positivity through L ≥ 1.
- **Variants-front summary:** "running 3x+1 on −n is the same as running 3x−1 on n, with a minus sign" (`C3_iterate_neg`, `C3m_period_17`); any 3x+1 proof that never uses n > 0 would also kill 3x−1, which has three cycles, so positivity must be load-bearing.
- **Lead to chase:** what in positivity kills the extra cycles? Find an invariant (size, 2-adic valuation pattern) that separates the sign classes.

### 12. A rational cycle: 151/47 — `COMPUTED` (+ `PUBLISHED CLAIM` for the conjecture)
- **What:** Under T on rationals with odd denominator, 151/47 → 250/47 → 125/47 → 211/47 → 340/47 → 170/47 → 85/47 → 151/47 (period 7). I reproduced it with exact fractions.
- **Why a clue:** the integers are the denominator-1 slice of a bigger world where cycles are plentiful (Lagarias 1990 classifies rational cycles; the *Periodicity Conjecture* says every rational with odd denominator is eventually periodic). Scaling by 47 turns it into an integer problem on a different map (3x+47-type).
- **Source/code:** `angles/redteam/sanity_filter_output.txt`; `code/hunt.py` (E4); Lagarias, Acta Arith. 56 (1990), https://doi.org/10.4064/aa-56-1-33-53 (cited via the literature report).
- **Lead to chase:** a rational cycle with denominator d (odd) is the same as an integer cycle of T(n) = n/2 or (3n+d)/2 (scale by d), so rational cycles link to the whole 3x+d family (entry 13). Find the integer cycle behind 151/47 at d = 47.

### 13. The 3x+d family: no runaways at all, a "cycle zoo" at some d, and a 141-long ghost — `COMPUTED`
- **What:** The compute front scanned T(n) = n/2 or (q·n+d)/2 for odd q, d in [−199, 199] (200 values of d), 60,000 starts per d in [−L, L]. For **q = 3**: zero starts escaped to 2^100 and zero were unresolved, across all 200 values of d. There are 2006 cycle rows, **522 primitive** (the rest are scaled copies of cycles from smaller d). **d = ±139 has 36 primitive cycles** (40 rows with copies; I re-counted from the CSV), d = ±23: 11, d = ±193: 10, d = ±13: 9, while d = 1 has only 4 (1 and −1, −5, −17). d = ±13 also carries a block of 8 cycles of length 8 (elements 211 … 319, per the compute front). **d = −197 has a cycle of length 141 with 69 odd steps** (containing −5). For **q = 5**, 11,159,810 of 12,000,000 starts (93%) escape; q = 5 has cycles up to length 393 (d = −67, 167 odd steps). The compute front reports escapes of 98.6% (q = 7) and over 99.6% (q ≥ 9); 7x+1 has only the cycle through 1 (basin of 474 out of 10^7 starts).
- **Correction recorded:** an earlier compute note said the cycles' odd fractions "hug" ln2/ln3. That was withdrawn: short cycles scatter between 0.15 and 1.0, and only the longest (length 60 to 141) sit between 0.49 and 0.63, mostly just under ln2/ln3 = 0.631 (`plots/08`, `inbox/merged/compute.2.md`, restated in `angles/compute/REPORT.md` §1.8).
- **Why a clue:** q = 3 is a sharp phase boundary. For q = 3 everything is tamed even where cycles multiply with d; for q ≥ 5 runaway dominates. That is the heuristic drift sign flipping at q = 4 (drift ½ ln(q/4) < 0 iff q < 4; entry 44). Collatz's uniqueness is a delicate statement about d = 1: the zoo shows many near-miss cycles exist for other d, but none for d = 1 beyond 1→2→1.
- **Source/code:** `compute/data/cycles_q3.csv`, `cycles_q5.csv`, `cycles_q7.csv` (rows `SUM,q,d,starts,escaped,unresolved,#cycles` and `CYC,q,d,min,len,odd,g,basin`; g = 1 means primitive); `compute/src/cycles.c`. "Escape" means |n| > 2^100, a heuristic for divergence, not a proof.
- **Lead to chase:** why does d = 139 host 36 primitive cycles? Compare cycle counts against d mod 3 and the (L, K) shapes allowed by the Böhm–Sontacchi equation; a Lean statement "the cycle list for 3x+d is complete for small |n|" is decidable.

### 14. 5x+1: three cycles, a runaway nobody can prove runs away — `COMPUTED` + `HEURISTIC` (+ `PUBLISHED CLAIM`, entry 31)
- **What:** The map 5x+1 on positive integers has cycles through **1** (length 7: 1,6,3,16,8,4,2), **13** and **17** (length 10 each). In my sanity table, 1743 of 2000 starts in [1, 2000] exceeded 10^40 within 5000 steps, and 7 reached **232 bits after 2000 steps** (I reproduced it). After 100,000 steps from 7 the number is 10,295 bits long: **0.103 bits per step**, matching the random-walk prediction (log₂5 − 2)/3 = +0.107 bits/step. No one can prove 7 diverges. The variants front kernel-checks the finite fact (`C5_seven_escapes`: 7 passes 10^60 within 2000 steps) and exact minimal periods 7, 10, 10 for the cycles through 1, 13, 17 (`C5_period_1/13/17`, pairwise disjoint; not rebuilt by me). Two different 5x+1 cycles of the same length 10 means cycle length alone cannot tell cycles apart.
- **Why a clue:** the divergence half of Collatz is unprovable with current tools *even where divergence is obvious and heuristically certain*. If we cannot show 7 grows under 5x+1, the 3x+1 divergence half needs a genuinely new idea (equidistribution-type control of parities, not just heuristics).
- **Source/code:** `angles/redteam/sanity_filter_output.txt`; `code/hunt.py` (E5), `code/hunt2_output.txt` (F3); Matthews survey (numbertheory.org/pdfs/survey.pdf) via the literature front; Kontorovich–Lagarias arXiv:0910.1944.
- **Lead to chase:** formalize "7 under 5x+1 diverges" as a stated Lean target; compare with the Antihydra/Mahler obstruction (entry 29), which is the same problem in disguise.

### 56. The odd-step bound 971, and cycle exclusion that breaks exactly at semiconvergents of log₂3 — `PROVED` (Lean, main-repo commit `8380c1d` and the cycles front; not rebuilt by me) + `COMPUTED`
- **What, now in the main repo:** commit **`8380c1d`** (`8380c1dbcf47850c4cba4796a697783deba43097`) on `0thernes/unsolved-mathematics`, authored 2026-12-04 10:53 PM America/Los_Angeles (commit timestamp 2026-12-05 06:53:30 UTC), adds `lean/FormalAtlas/CollatzCycleBounds.lean` and seven headline theorems (74 → 81). It is zero Mathlib, zero `sorry`/`admit`/`native_decide`, axioms only `[propext, Classical.choice, Quot.sound]`, toolchain **Lean 4.35.0** (after the #14576 fix). Finite checks use `decide +kernel`. The headline is `thm_collatz_nontrivial_cycle_odd_steps_ge_971`: every nontrivial positive cycle has **≥ 971 odd steps and period d ≥ 1539**. The CHANGELOG states explicitly that **1539/971 is a semiconvergent of log₂3**. I checked the arithmetic: 971 = 306 + 665 and 1539 = 485 + 1054, i.e. the t = 1 semiconvergent (t·1054 + 485)/(t·665 + 306) between the convergents 1054/665 and 24727/15601 (next partial quotient 23). The descent through 2^18 is `thm_collatz_descent_verified_le_2pow18`. The same pipeline is parametric in a verification bound B supplied as a hypothesis (e.g. Barina 2^71; **not** proved here). The commit does **not** claim the Collatz conjecture; divergence is not addressed. I did not rebuild the Lean.
- **Cycles front, a matching ladder of first failures:** using the elementary bounds a^k < 2^p and 2^p·m^k ≤ (a·m+1)^k plus "all n < V reach 1", the *first* k at which exclusion fails is **V = 2^10 → k = 41** (convergent 65/41), **V = 2^14 → k = 253** (semiconvergent 401/253 = (4·84 + 65)/(4·53 + 41)), **V = 2^17 → k = 971** (the same 1539/971), **V = 2^24 → k = 12,276** (semiconvergent 19457/12276 = (18·1054 + 485)/(18·665 + 306)). I checked all four identities. Lean status there (not rebuilt): `no_nontrivial_cycle_970` is kernel `decide` at V = 2^17; `no_nontrivial_cycle_12275` is `native_decide` at V = 2^24; `no_nontrivial_cycle_barina` is `native_decide` plus the published 2^71 hypothesis, and excludes ≤ 30,000 odd terms (the certificate is said to hold much further in Python).
- **Earlier "first surviving o as L grows" table** (Lean executor, still useful): 147 (L = 2^12), 253 (2^14), 306 (2^16), 971 (2^18), 2966 (2^20). Overshoots d − o·log₂3 shrink monotonically (0.0105, 0.0045, 0.001475, 0.001412, 0.001223). This L-table and the cycles V-table are the same Diophantine phenomenon, but they are not required to list identical thresholds (slightly different sandwiches).
- **Why a clue:** cycle exclusion is governed entirely by how well p/q approximates log₂3 from above. The bound jumps *only* at convergents and semiconvergents. A continued-fraction best-approximation lemma in Lean would replace the o-by-o enumeration and let the Barina 2^71 hypothesis deliver ≈ 10^11 odd steps, matching Hercher (entry 10). Until then, every elementary cycle argument is only as strong as its verification bound (and is multiplier-blind without that bound: entry 62).
- **Source/code:** `0thernes/unsolved-mathematics` commit `8380c1d`, CHANGELOG unreleased section, `lean/FormalAtlas/CollatzCycleBounds.lean`; `angles/cycles/README.md`; `inbox/merged/main.md`, `inbox/merged/cycles.md`; `code/overshoot_table.py`, `code/refresh_verify.py`.
- **Lead to chase:** prove "the first failing k(V) is a one-sided best approximation / semiconvergent of log₂3" and wire it to the parametric Barina hypothesis already in `8380c1d`.


---

# PART 4. UNDECIDABILITY & GOD MODE

### 15. Conway 1972: Collatz-like maps can run any program — `PROVED`
- **What:** Conway, "Unpredictable iterations" (1972): every Minsky register machine can be encoded in a generalized Collatz function g (case-wise affine on residues mod m) such that **M halts on input n iff g reaches 1 on input 2n + 1** (as stated on the bbchallenge wiki). So "does this Collatz-like map reach 1?" can encode the halting problem.
- **Why a clue:** this is the "god mode": the same simple arithmetic shape (x ↦ aᵢx + bᵢ by residue) is universal. It explains why *no uniform technique* can solve all Collatz-like problems, so any proof must exploit the specific constants (2, 3, +1). It says nothing about whether 3x+1 itself is decidable or provable.
- **Source/code:** https://gwern.net/doc/cs/computable/1972-conway.pdf ; https://wiki.bbchallenge.org/wiki/Generalized_Collatz_Function . Lean: `angles/variants/CollatzVariants/Conway.lean` formalizes FRACTRAN as a generalized Collatz map (`fractran_is_genCollatz`, `halts_iff`) and the *equivalence* of FRACTRAN undecidability with GenCollatz undecidability (`conway_transfer`); Conway's theorem itself is stated, **not** proved there. (Not rebuilt by me.)
- **Lead to chase:** formalize Conway's Minsky-machine encoding (listed as a gap: no formalization on ccchallenge).

### 16. PRIMEGAME: 14 fractions that print the primes — `COMPUTED` (reproduced) + `PROVED` (Conway)
- **What:** Conway's FRACTRAN program 17/91, 78/85, 19/51, 23/38, 29/33, 77/29, 95/23, 77/19, 1/17, 11/13, 13/11, 15/14, 15/2, 55/1, started at 2, produces a power of 2 only at prime exponents. I reproduced: **2² at step 19, 2³ at 69, 2⁵ at 280, 2⁷ at 707, 2¹¹ at 2363, 2¹³ at 3876, 2¹⁷ at 8068, 2¹⁹ at 11319, 2²³ at 19201, 2²⁹ at 36866**. The variants Lean file kernel-checks the first four.
- **Why a clue:** a one-line integer iteration that "knows" the primes is the cleanest proof that Collatz-type dynamics hide computation. It is the existence proof for "something clever lives in this shape."
- **Source/code:** `code/hunt2.py` (F1); Conway, FRACTRAN (1987), https://www.cs.cmu.edu/~15455/resources/Conway87.pdf ; `Conway.lean` (`primegame_707`, `primegame_first_pow2`).
- **Lead to chase:** run PRIMEGAME's modulus (the Lean file computes it: 91·85·51·38·33·29·23·19·17·13·11·14·2·1) and compare its delay statistics against 3x+1 to see what "computational" orbits look like statistically.

### 17. Kurtz–Simon: Π⁰₂-complete, and the Π⁰₁ vs Π⁰₂ asymmetry — `PROVED` (+ logic)
- **What:** Kurtz–Simon (TAMC 2007) proved that "does every positive integer reach 1 under g?" is **Π⁰₂-complete** for generalized Collatz g. The *no-nontrivial-cycle* statement for 3x+1 is **Π⁰₁** (a counterexample is a finite checkable witness). The full conjecture ∀n∃k is **Π⁰₂**.
- **Why a clue:** if "no nontrivial cycles" were independent of PA or ZFC it would *automatically be true* (a counterexample would be a provable finite fact). The full conjecture has no such escape hatch, because a divergent orbit has no finite witness. So the two halves of Collatz differ in logical kind: cycles are "Busy Beaver–like", divergence is not.
- **Source/code:** http://people.cs.uchicago.edu/~simon/RES/collatz.pdf (host returned 403 to the red-team front; read via secondary source); literature report §2.8.
- **Lead to chase:** state this asymmetry in Lean (Π⁰₁ ⇒ truth under independence) as a lemma; see entry 31 for the machine that literally embodies the cycle half.

### 18. Kascak 1992: a universal Collatz-like map of modulus 396 — `PUBLISHED CLAIM`
- **What:** František Kascak (MFCS 1992) gave a universal "one-state linear operator algorithm" (a generalized Collatz function) with modulus **396**, per the bbchallenge wiki.
- **Why a clue:** 3x+1 has modulus 2. The distance between modulus 2 and modulus 396 is the entire distance between "open problem" and "provably as hard as the halting problem". Where between 2 and 396 does universality begin?
- **Source/code:** https://wiki.bbchallenge.org/wiki/Generalized_Collatz_Function (cites Kascak, doi 10.1007/3-540-55808-X_31); not independently read.
- **Lead to chase:** entry 20 (decidability boundary).

### 19. Ghost integers in nonstandard models — `PROVED` (textbook logic; my derivation, no Collatz-specific source)
- **What:** Suppose Collatz is *not provable* in PA. Then PA + "∃n ∀k Tᵏ(n) ≠ 1" is consistent and has a model. That model's witness n must be a **nonstandard integer** (a standard n reaching 1 is a true Σ⁰₁ fact, hence provable, hence contradicts the model). So unprovability would mean: there are "integers" in other universes whose orbits never come home, while every real integer comes home.
- **Why a clue:** it shows what an independence result would look like, and explains why Mirkowska–Salwicki–style "it fails in non-standard models" remarks appear in claimed proofs (entry 40).
- **Source/code:** the logic is standard. Related: Hiep, drheap.org/articles/2023/can-the-collatz-conjecture-be-proven-or-not/ (read in part by the red-team front).
- **Lead to chase:** no evidence of independence exists; do not mistake this for a result. It is a conceptual map only.

### 20. Open: where is the decidability boundary for Collatz-type maps? — `PUBLISHED CLAIM` (as open problem)
- **What:** Kurtz–Simon need large moduli. Is the mod-2 (or mod-p, small p) generalized Collatz problem already undecidable? Which modulus separates "tractable" from "universal"?
- **Why a clue:** the whole family is a ladder from decidable to Π⁰₂-complete; 3x+1 sits at the bottom rung and nobody knows its rung.
- **Source/code:** literature report §2.8 (Open).
- **Lead to chase:** catalog generalized maps by modulus and test which have provable behavior vs cryptid status (entries 30–34).

### 21. "Matrix glitch": arithmetic that hosts a computer — `SPECULATIVE` (flavor), substrate `PROVED`
- **What:** Entries 15–18 show that a few fractions or a mod-396 linear map can simulate any program. The *flavor* analogy (ours): the integers are a computer, and Collatz asks whether one particular tiny program halts.
- **Why a clue (weakly):** it is the best honest version of "simulation/matrix" for this problem: a bug-free universe would need a halting guarantee; Collatz is a place where arithmetic's "program" might be a self-referential trap (hailstone orbits as non-halting computations). Flagged **SPECULATIVE**: no source claims this.
- **Source/code:** analogy is ours; substrate = Conway 1972, Kascak 1992.
- **Lead to chase:** none mathematical; use it as a heuristic prompt: "what program does the 3x+1 orbit of 27 *look like* when compiled to FRACTRAN?"

---

# PART 5. CHAOS, FRACTALS, 2-ADIC STRUCTURE

### 22. On the 2-adics Collatz is the Bernoulli shift, and −1 and 1/3 are fixed points of the conjugacy — `PROVED` (theorem) + `COMPUTED` (demo)
- **What:** T extends continuously to ℤ₂, and the parity-vector map Q: ℤ₂ → ℤ₂ conjugates T to the shift (Lagarias 1985; Bernstein–Lagarias, Canad. J. Math. 48 (1996)). T on ℤ₂ is Bernoulli: ergodic, mixing, maximally chaotic. **Demo (mine):** the first k parities of T-orbit of x equal the first k binary digits of x for x = **−1** (all ones) and x = **1/3** (…10101011), exactly as the conjugacy fixing those points says: parity vector of 1/3 = 110101010101… = its 2-adic digits (24 of 24 match). For 27 and 151/47 they do *not* match (as expected). And for k = 16, all 2^16 residues give distinct parity vectors (the Terras bijection).
- **Why a clue:** in ℤ₂ every behavior (cycles, divergence) occurs, and the integers are a null set. Bernstein–Lagarias conjecture that Φ = Q⁻¹ has exactly two odd fixed points, −1 and 1/3. So the conjecture becomes "which 2-adic integers does Φ send ℤ⁺ to?" — a question about rational/periodic digit expansions.
- **Source/code:** `code/hunt2.py` (F2). https://cr.yp.to/papers/3x1conjmap-19960215-retypeset20220326.pdf ; Lean 2-adic scaffolding in `variants/CollatzVariants/TwoAdic.lean`, `TwoAdicBij.lean` (not rebuilt).
- **Lean status (variants front, not rebuilt by me):** `terras_bijective` and `parSeq_bijective`, built with `PadicInt.lift`: every infinite parity pattern is realised by exactly one 2-adic integer, and each length-k pattern by exactly one residue mod 2^k. Also `T2_fixed_iff`: the **fixed points of T itself** on ℤ₂ are only **0 and −1**. Do not confuse these with the fixed points of the conjugacy Φ (−1 and 1/3) in the demo above: different maps. The variants front's reading: all the difficulty is in which 2-adic integers are ordinary positive integers, since a positive cycle is a periodic parity pattern whose rational 2-adic point happens to be a positive integer (their wording of a Bernstein–Lagarias statement about Q(ℤ⁺) was not checked by me).
- **Lead to chase:** formalize Φ on ℤ_[2] in Lean (Mathlib `PadicInt`); then test the fixed-point conjecture for Φ mod 2^n numerically (their result: order 2^{n−4} for n ≥ 6).

### 23. Why one ghost orbit survives "almost all" — `PROVED` (Tao, peer-reviewed) + literature
- **What:** Tao (Forum Math. Pi 10 (2022)): for any f(N) → ∞, Col_min(N) < f(N) for almost all N in **logarithmic** density. Terras/Everett: a density-1 set has finite stopping time. Allouche/Korec give Col_min(N) < N^θ for almost all N when θ > log3/log4. Tao (Remark 1.4): upgrading to a fixed bound C for almost all N is "likely to be almost as hard to settle as the full Collatz conjecture."
- **Why a clue:** every density, ergodic and probabilistic method controls sets of measure 1. A *single* bad orbit (or ℤ⁺ inside ℤ₂) has measure 0, so these methods are blind to it, by construction. The wall is not a technicality: it is structural.
- **Source/code:** https://arxiv.org/abs/1909.03562 ; red-team report §1.2, literature report §0, §2.2, §2.4.
- **Lead to chase:** any method that sees measure-zero objects must be *algebraic or arithmetic* (cycle equation, Baker) or *deterministic* (inverse-tree counting, entry 26).

### 24. We cannot even prove a positive *proportion* of integers reach 1 — `PROVED` / `PUBLISHED CLAIM` (open)
- **What:** Krasikov–Lagarias (Acta Arith. 109 (2003)): at least **x^0.84** integers ≤ x reach 1 (exponent ≈ 0.84175, computer-found difference-inequality certificate with k = 11). A positive *lower density* of integers provably reaching 1 is still unknown, even though Terras proves almost all integers eventually go *below* themselves.
- **Why a clue:** this is the strangest asymmetry in the field: "almost all numbers go down" is a theorem, yet "a positive fraction reach 1" is not. The method is capped below exponent 1.
- **Source/code:** https://arxiv.org/abs/math/0205002 ; literature report §2.3 (ccchallenge lists the formalization as "Being formalised").
- **Lead to chase:** push the exponent: bigger k in the difference-inequality system; or find a structural reason for the cap.

### 25. Entire holomorphic extension: a counterexample must live in a wandering Fatou domain — `PROVED` (peer-reviewed)
- **What:** Letherman–Schleicher–Wood (Experimental Math. 8(3), 1999) construct **entire functions that realize the Collatz dynamics on the integers and have every integer in the Fatou set**. They show no integer lies in a Baker domain (domain at infinity), hence any integer that is not eventually periodic must lie in a **wandering domain**.
- **Why a clue:** this converts "divergent orbit" into a precise statement in complex dynamics: *a wandering Fatou domain exists* for this specific entire function. Wandering domains are famously delicate (standard background, not from the abstract: Sullivan's theorem forbids wandering domains for rational maps, but entire functions can have them).
- **Source/code:** https://doi.org/10.1080/10586458.1999.10504402 (abstract read).
- **Lead to chase:** a Collatz-specific obstruction to wandering domains for these functions would prove the conjecture; also look for classes of entire extensions where wandering domains are forbidden.

### 26. The inverse tree: exact thirds mod 3, growth λ = 1.2637637, and only 26% two-child nodes — `PROVED` (structure) + `COMPUTED` (growth)
- **What:** In the 3x+1 graph, n has an **odd** predecessor (n−1)/3 iff **n ≡ 4 (mod 6)**; every n also has the even predecessor 2n. So only 1/6 of *all* integers are branch points (verified through 5000; density 0.1667 through 10^6) and multiples of 3 are "orphan leaves". The compute front enumerated the tree rooted at 1 exhaustively to **depth 106** (a(106) = 39,104,443,801 nodes, matching OEIS A005186 for its first 30 terms). The level size grows like **λ^d with λ = 1.2637637** (ratio converged to 7 digits by depth ≈ 80; my own check from `invtree.csv` gave ×1.2638 at depth 87–90). At every depth the nodes split **0.333333 / 0.333333 / 0.333333 across residues 0, 1, 2 mod 3** (deviation < 3×10^-7 at depth 105). The fraction of nodes with two children tends to λ − 1 = **0.2638**, not the naive 1/3.
- **Why a clue:** the tree is the exact object of the conjecture ("it contains every integer exactly once"); Opfer and others died by assuming it. The thin branching (0.2638 vs 1/3) is what keeps the tree consistent with covering all integers. The perfect mod-3 equidistribution at every depth is a hidden exact symmetry worth a proof. A proof that the tree covers all integers is equivalent to Collatz. (The relation between λ and the Krasikov–Lagarias exponent is unexplored here.)
- **Source/code:** `compute/data/invtree.csv`, `compute/src/invtree.c`; `code/hunt.py` (E8). Interpretation of the 0.2638 and the "sub-exponential" remark are the compute front's (`inbox/compute.md`).
- **Lead to chase:** prove the exact 1/3-1/3-1/3 split in Lean and identify the algebraic number behind λ (the depth-recurrence of A005186).

### 27. Chamberland's real extension: a second, non-integer attracting 2-cycle — `PROVED` (published) + `COMPUTED` (reproduced)
- **What:** Chamberland (1996) extended T to the real line by f(x) = x + 1/4 − ((2x+1)/4)·cos(πx), with f(n) = T(n) for integers (I checked n = 1…8). Iterating from non-integers falls not to {1,2} but to a **second attracting 2-cycle at (1.19253190704664…, 2.13865633551670…)**, with multiplier (f∘f)′ = −0.2308, so |·| < 1. Starting from 1.5 or 1.19 lands there; starting from 2.2 lands on (2, 1). Chamberland conjectures there are only these two attracting 2-cycles on ℝ⁺ (as cited in a CSUN survey I read).
- **Why a clue:** the "trivial cycle 1→2→1" has a *rival attractor* in the continuum. Real-line dynamics has a basin picture: integers sit in a landscape with a second sink. Collatz is the statement that no integer falls into any basin except the trivial one's.
- **Source/code:** Chamberland, Dyn. Contin. Discrete Impuls. Syst. 2 (1996) 495–509; formula checked via the CSUN survey https://www.csun.edu/~vcmth02i/Collatz.pdf ; my numerics in this session (bisection for f∘f(x) = x; multiplier by central difference).
- **Lead to chase:** map the basin boundary in ℝ and ℂ and see which integers are nearest to the second attractor's basin.

### 28. Base conflict: ×3 is easy in base 3, ÷2 is easy in base 2 — `SPECULATIVE` (our observation) + `PUBLISHED CLAIM` (cryptid link)
- **What:** Collatz mixes ×3 (+1) and ÷2. In base 2 the ÷2 is a shift and ×3+1 is a carry-heavy add; in base 3 the ×3+1 is "append a 1" and ÷2 is hard. No base makes both trivial. The same 2-versus-3 digit tension appears in the **Strong Erdős Ternary Conjecture** ("for n > 8, 2^n has at least one 2 in base 3"), which is a bbchallenge cryptid at BB(5,4) / BBi(19), verified in Lean (bbchallenge wiki).
- **Why a clue (weakly):** the near-miss 2 ≈ 3^{0.63} is the engine of both problems (entry 8). The ternary conjecture is "Collatz without the dynamics": digits of powers of two in base 3.
- **Source/code:** observation is ours; cryptid per https://wiki.bbchallenge.org/wiki/Cryptids (read).
- **Lead to chase:** both problems should share an equidistribution obstruction (see entry 29).

---

# PART 6. MACHINES & CRYPTIDS (BUSY BEAVER)

*Background: a **cryptid** is a small Turing machine whose behavior reduces to a simple but unsolved Collatz-like problem, so computing that Busy Beaver value requires solving it (bbchallenge wiki).* 

### 29. Antihydra: the BB(6) machine whose halting is a Collatz-like problem — `PUBLISHED CLAIM` (open problem)
- **What:** Antihydra (bbch code `1RB1RA_0LC1LE_1LD1LC_1LA0LB_1LF1RE_---0RA`, discovered by `mxdys` on 28 Jun 2024; high-level rules by Racheline) halts iff, iterating m → ⌊3m/2⌋ from m = 8, the number of odd values ever exceeds twice the number of even ones. Sequence: 8 → 12 → 18 → 27 → 40 → 60 → 90 → 135 → 202 → … Simulated to **2^38 rule steps** with no halt (wiki). A repo (ErsenToplu/antihydra-hunter) claims a verified computation **past 2^38 on 18 Oct 2026**: counter 137,439,567,064 at step 2^38+16, confirmed on a second machine, and a rigorous lower bound that any halt occurs at step ≥ 413,313,356,740 — **unverified by me, labelled by its author "not a proof"**. After 2^31 steps `mxdys` reported b only 20,940 below the random-walk expectation (sligocki blog). The wiki ties the parity question to **Mahler's unsolved 3/2 Z-number problem** (Mahler 1968): by Odlyzko–Wilf the iterates are ⌊K·(3/2)ⁿ⌋, so halting is about parities of ⌊K(3/2)ⁿ⌋; equidistribution of {ξ(3/2)ⁿ} would answer it.
- **Why a clue:** it is the *same obstruction* as the Collatz divergence half: "are the parities of a single deterministic orbit random enough?" Collatz, Antihydra and Mahler's Z-numbers are three faces of one unproved equidistribution statement.
- **Source/code:** https://wiki.bbchallenge.org/wiki/Antihydra ; https://www.sligocki.com/2024/07/06/bb-6-2-is-hard.html ; https://bbchallenge.org/antihydra ; https://github.com/ErsenToplu/antihydra-hunter ; https://problemhive.org/s/cs-theory/p/r8mvz
- **Lead to chase:** formalize "Antihydra halts iff the E/O count condition fails" in Lean (the wiki lists related Lean cryptid files) and attack the parity statement via equidistribution of (3/2)ⁿ mod 1.

### 30. Hydra and Bigfoot: sibling cryptids — `PUBLISHED CLAIM`
- **What:** **Hydra** (BB(2,5), Daniel Yuan, 2024) iterates H(n) = ⌊3n/2⌋ from 3 and halts iff the number of even steps exceeds twice the number of odd ones; a simulation showed counter b = 2,005,373 after four million steps (wiki). **Bigfoot** (BB(3,3) / BB(7), Shawn Ligocki, late 2023) was the machine that gave "cryptid" its name (Ligocki, Oct 2023 blog). Antihydra is Hydra started at 8 with the halting condition reversed (O > 2E instead of E > 2O). Several more BB(6) machines (mxdys, Racheline, Daniel Yuan, sheep) show "similar random-walk mechanism to Hydra, Antihydra", classed "probviously non-halting" (the community's word for "heuristically certain, unproven").
- **Why a clue:** the 3/2 map is Collatz's skeleton: x ↦ x + ⌊x/2⌋. Hydra, Antihydra and Bigfoot are the *minimal* machines that need it. That Collatz-type behavior appears *spontaneously* in the smallest nontrivial machines (searched by brute force) suggests it is a natural "wall" in computation, not an artifact of one problem.
- **Source/code:** https://wiki.bbchallenge.org/wiki/Hydra ; https://wiki.bbchallenge.org/wiki/Cryptids ; sligocki blog.
- **Lead to chase:** compile Hydra's random-walk model and compare its first-passage statistics with 3x+1's; same large-deviation toolkit?

### 31. Weak Collatz as a 14-state Busy Beaver machine — `PUBLISHED CLAIM`
- **What:** The bbchallenge wiki lists a **"Weak Collatz"** cryptid: **BB(14)** (14 states, 2 symbols; also BB(10,3), BBi(26)), constructed by Charlie Reams (Oct 2026), with a Lean formalization and the BB(14) version verified by Shawn Ligocki, that **halts iff the weak Collatz conjecture is false**, i.e. iff the 3x+1 map has a positive-integer cycle other than 1→4→2→1 (that definition is from a search-engine summary of the wiki/TMBR page; the wiki row itself says "weak Collatz conjecture"). The DeepMind `cryptids` repo has `Cryptids.WeakCollatz41` and `WeakCollatz75` pages.
- **Why a clue:** the *cycle half* of Collatz is literally a halting question for a 14-state machine: **if you could decide whether a particular 14-state, 2-symbol Turing machine halts, you would settle the no-cycle half of Collatz** (and the converse: a nontrivial cycle exists iff it halts). It makes the Π⁰₁ asymmetry (entry 17) concrete and gives an exact "price" for the cycle problem in BB terms.
- **Source/code:** https://wiki.bbchallenge.org/wiki/Cryptids (read); https://google-deepmind.github.io/cryptids/Cryptids/WeakCollatz41/ ; https://wiki.bbchallenge.org/wiki/TMBR:_October_2026 (not read).
- **Lead to chase:** audit the Lean file `Cryptids.WeakCollatz*`: what exactly is "weak Collatz" there, and does the Lean statement match "no nontrivial positive cycle"? This is a cheap, high-value audit.

### 32. 5n+1 is a cryptid too: BB(9) and MBB(12,2) machines that halt iff 7 reaches 1 — `PUBLISHED CLAIM`
- **What:** The wiki lists a **BB(9)/BBi(17)** machine (Kevin Knight, "Math Kook", Nov 2026, CollatzWorld Forum) that **halts iff 7 eventually converges to 1 under 5n+1**, a **BB(8,3)** version (elgan65536, Nov 2026), and an **MBB(12,2)** machine (sheep, Oct 2026) with the same behavior.
- **Why a clue:** the runaway 5x+1 orbit (entry 14) is itself a *halting problem for a 9-state machine*. We believe 7 diverges (heuristically certain), which means the machine never halts, but no one can prove it. This pins the difficulty of divergence at a specific tiny machine.
- **Source/code:** https://wiki.bbchallenge.org/wiki/Cryptids (read). Not independently verified.
- **Lead to chase:** same equidistribution wall as Antihydra (entry 29). Prove 7 diverges under 5n+1 even *conditionally* on a clean statement and you have a Collatz-style method.

### 33. Conway's "Amusical" permutation: a BB(8) cryptid — `PUBLISHED CLAIM`
- **What:** The wiki lists a **Conway Amusical Conjecture** cryptid, BB(8)/BBi(15) (Kevin Knight, Nov 2026): it halts iff μᵏ(8) = 8 for some k>0, where μ(3k) = 2k, μ(3k+1) = 4k+1, μ(3k+2) = 4k+3. That μ is a Collatz-style permutation of ℕ.
- **Why a clue:** it is a Conway-designed "Collatz-like" map where the open question is whether 8 sits in an infinite orbit. Another exhibit that *permutation* versions of Collatz are equally stuck.
- **Source/code:** https://wiki.bbchallenge.org/wiki/Cryptids (read). Not independently verified.
- **Lead to chase:** run μ-orbit statistics for 8, compare with 3x+1 drift model.

### 34. BB(5) is solved, BB(6) is blocked by Collatz-like problems — `PROVED` (BB(5)) / `PUBLISHED CLAIM` (BB(6) bound)
- **What:** **BB(5) = 47,176,870** was proved by the bbchallenge collaboration (announced 2 Jul 2024), with a **Coq** proof by mxdys. For BB(6), mxdys gave the lower bound S(6) > Σ(6) > 10↑↑10↑↑10↑↑8 (June 2025, per wiki via search summary). BB(6) remains open because machines like Antihydra reduce halting to unproved Collatz-like questions.
- **Why a clue:** the Busy Beaver hierarchy runs into *exactly this class of problem* at 6 states. "Collatz-hardness" is the next barrier after the tractable ones. Mathematics hit it by brute-force enumeration of tiny machines, not by choosing it.
- **Source/code:** https://discuss.bbchallenge.org/t/july-2nd-2024-we-have-proved-bb-5-47-176-870/237 ; https://wiki.bbchallenge.org/wiki/BB(6) (not read directly).
- **Lead to chase:** none directly; it is the context for why Alex's Collatz attack and bbchallenge are the same war.

### 35. The cryptid zoo: Goldbach, Riemann, ZFC — and the one cryptid that got killed — `PUBLISHED CLAIM`
- **What:** Constructed cryptids on the wiki include **Goldbach** (BB(25) anonymous 2016, Lean-verified; a BB(19) version by Teruhashisama is unverified), **Riemann Hypothesis** (BB(130) Matiyasevich 2020; BB(95) DeepMind, "not independently verified"), **ZFC consistency** (BB(185), 1 Dec 2026, Lean proof), **Brocard, Kurepa, Legendre, Oppermann, Sierpiński, Riesel**, and **Fermat's Last Theorem** (BB(400), Randels 1965): "a cryptid until Wiles resolved FLT in 1994; it is now known that it cannot halt."
- **Why a clue:** Collatz-cycle (BB(14)) and 5n+1 (BB(9)) are among the *smallest* known cryptids, far smaller than Goldbach or RH. Collatz-type problems are cheap to encode but hard to solve: their "state complexity" is tiny compared to their difficulty. And FLT proves a cryptid *can* be killed by mathematics.
- **Source/code:** https://wiki.bbchallenge.org/wiki/Cryptids (read; table includes "not independently verified" flags).
- **Lead to chase:** use the wiki's Lean cryptid files as formal anchors for the cycle half.

### 36. A termination oracle: an 11-rule rewriting system that terminates iff Collatz holds — `PUBLISHED CLAIM` (peer-reviewed)
- **What:** Yolcu–Aaronson–Heule (J. Autom. Reasoning 67 (2023); arXiv 2105.14697) give an 11-rule mixed binary–ternary string rewriting system that terminates **iff** the Collatz conjecture holds. SAT-found matrix interpretations (dimension ≤ 5) prove automatically some weakenings. A series of 2026 AI-assisted, **unreviewed** Zenodo preprints by H. Nashida claim dimension-free barriers for natural/arctic matrix interpretations.
- **Why a clue:** Collatz as pure string rewriting: the "program" has no numbers at all. Termination provers (the same tools that prove programs halt) are an industrial attack surface. The Nashida barrier claims (if true) would say why standard termination methods *cannot* work, but they are unreviewed.
- **Source/code:** https://arxiv.org/abs/2105.14697 ; https://github.com/emreyolcu/rewriting-collatz ; Nashida DOIs 10.5281/zenodo.23081447, 10.5281/zenodo.23081491 (as cited on ccchallenge via the literature report; **not vetted**).
- **Lead to chase:** reproduce a YAH weakening and Lean-check its certificate (literature ranking #5).

---

# PART 7. FAKE PROOFS & SYSTEM FAILURES

### 37. Lean kernel bug #14576: the "disproof" that proved `False` — `PROVED` (documented)
- **What:** On 25 Jul 2026 Ramana Kumar (xrchz) posted `xrchz/CollatzLean`, an AI-assisted, `sorry`-free "disproof". Kiran Gopinathan reduced it to a small proof of `False` and filed leanprover/lean4 **issue #14576** (28 Jul 2026): the kernel accepted wrong-structure projections on nested inductive types, giving an axiom-free proof of `False` (`#print axioms` showed nothing). Leonardo de Moura's postmortem (1 Aug 2026): "an implementation bug, not a hole in Lean's meta-theory." Fix #14577 landed an hour after the report. **Fixed in Lean v4.32.2**; our projects pin v4.33.1. The independent checker `nanoda` *also* accepted it via a separate bug; `lean4lean` shared the kernel bug.
- **Why a clue:** a green build proved Collatz *false*, which contradicts 2^71 of computation, so the warning sign was the claim (existence without a witness), not the Lean log. Every theorem we ship needs `#print axioms`, a patched toolchain and a statement review.
- **Source/code:** https://github.com/leanprover/lean4/issues/14576 ; https://leodemoura.github.io/blog/2026-8-1-postmortem-for-kernel-soundness-bug-14576/ ; https://leanbugs.com/bugs/lean-0001/ ; red-team report §2.7.
- **Lead to chase:** add the `#print axioms` + toolchain-version gate to every Collatz Lean project (the variants worker already has `Axioms.lean`). Secondary sources disagree on the affected versions (one says ≤ 4.31.0; leanbugs says 4.32.1 reproduces): trust the release notes.

### 38. The AI-generated proof wave — `PUBLISHED CLAIM` (self-reported)
- **What:** Mario H. Thaler's retrospective (Zenodo 17232248, 30 Sep 2025) reports **over forty AI-generated Collatz papers** published with minimal editing, including one ("A Universal Drift Invariant and the Resolution of the Collatz Conjecture") where the AI "declared that the Collatz problem was resolved"; experts found it incorrect. Thaler's conclusion: AI "generate[s] mathematical narratives" that "can appear persuasive without being rigorous." The specific error is not given.
- **Why a clue:** any machine-written argument is guilty until reproduced. For us: our own Lean outputs get an independent reproduction plus the checklist before they are believed.
- **Source/code:** https://doi.org/10.5281/zenodo.17232248 ; red-team report §2.7(a).
- **Lead to chase:** keep a "red-flag phrases" log: "induction on all n", "density 1 ⇒ all", "assume minimal counterexample, then 3x+1 > n" (checklist P4, P9, P6).

### 39. A "quantum error-correction threshold in Collatz dynamics" paper that was withdrawn by its author — `PUBLISHED CLAIM` (withdrawn)
- **What:** A Zenodo preprint titled *"A 20-Fold Quantum Error Correction Threshold in Collatz Dynamics: Number-Theoretic Protection Surpassing Topological Codes"* (Andrés Sebastián Pirolo, doi 10.5281/zenodo.17772529) surfaced in my search for "error-correcting code + Collatz". The record I fetched now reads **"Withdrawn by the author"**, version 10, status "Abandoned", files restricted, accepted date 2025-11-30. I could not read the content, so I do not know what it claimed beyond the title.
- **Why a clue:** this is the *only* "error-correcting code" link to Collatz I found, and it is withdrawn. That is itself a finding: there is no established coding-theory interpretation of Collatz (see entry 48 for the honest version).
- **Source/code:** https://doi.org/10.5281/zenodo.17772529 (fetched 2026-12-04).
- **Lead to chase:** none; do not cite it.

### 40. Opfer, Bruckman, Cadogan: three dead proofs and what killed them — `PROVED` (documented)
- **What:** **Opfer 2011** (Hamburg preprint; withdrawn by the author 17 Jun 2011): showed every vertex of the inverse graph has a predecessor, which is consistent with several components (de Weger). **Bruckman 2008** (Int. J. Math. Educ. Sci. Technol. 39(3)): erratum, then formal **retraction in Dec 2019**; a sign case where N_k ≥ N₀ can hold when T_k is negative enough, and Lagarias's one-liner: "The author's argument as given would prove the cycle starting at 1 does not exist." **Cadogan 2006**: an index slip (1 + 2t_{i,j} ∼ 1 + 3n_{i,j}, not n_{i+1,j}) breaks the induction.
- **Why a clue:** these produce a *mechanical test*: does the argument also kill 1→4→2→1? Does it survive on −n and on 5x+1? That is the sanity filter (entry 41).
- **Source/code:** red-team report §2.1–2.3; Bruckman retraction https://www.tandfonline.com/doi/full/10.1080/0020739X.2019.1703070 ; de Weger https://math.deweger.net/reports/[2011]Opfer.pdf
- **Lead to chase:** run the checklist on every outbound claim from our own fronts.

### 41. The sanity filter: three mechanical tests any proof must pass — `COMPUTED`
- **What:** `sanity_filter_output.txt` shows: (a) on ℤ, 3x+1 has cycles −1, −5, −17 (20,000 starts, no divergence); (b) 5x+1 has cycles 1, 13, 17 and 1743/2000 starts exceed 10^40; (c) 3x−1 has cycles 1, 5, 17; (d) heuristic drift log a − 2 log 2 is −0.2877 (a = 3), +0.2231 (a = 5), +0.5596 (a = 7); (e) the stopping time of 2^k − 1 under T is erratic (7, 56, 18, 54, 119, 224 for k = 3, 5, 10, 20, 40, 80); (f) the longest total stopping time below 10^6 is n = 837799 (524 steps).
- **Why a clue:** the test says what a proof *must use*: the number 3 (not 5), positivity (not ℤ), and the trivial cycle must survive.
- **Source/code:** `angles/redteam/sanity_filter.py` and `_output.txt`.
- **Lead to chase:** extend with the 3x+d table from entry 13.

### 62. The cycle inequalities do not see the multiplier: 5x+1's real cycle passes them — `PROVED` (cycles front Lean, not rebuilt by me) + `COMPUTED` (the 13-cycle)
- **What:** The cycles front proved, for *any* odd multiplier a, the generic bounds a^k < 2^p and 2^p·m^k ≤ (a·m+1)^k on a T_a-cycle of length p with k odd terms and minimum m (`cycle_bounds` in `CollatzCycles/Cycles.lean`). Those same inequalities **hold for the genuine 5x+1 cycle** 13 → 33 → 83 → 208 → 104 → 52 → 26 → 13 (k = 3 odd steps, p = 7 T-steps, 5^3 = 125 < 2^7 = 128). I re-traced the cycle and the arithmetic. Exclusion for 3x+1 comes only from combining the inequalities with a computed bound "all n < V converge". The exclusion certificate itself fails for this 5x+1 cycle (`five_check_fails` in `CollatzCycles/Mutations.lean`).
- **Why a clue:** this is the red-team T2 test in Lean form. Every elementary cycle argument is **multiplier-blind** until it uses a 3-specific computation (or some other property of the constant 3). A "structural" no-cycle proof that never uses 3 is wrong: it would also "prove" that 13 is not a 5x+1 cycle. Same lesson as the sanity filter (entry 41) and as Bruckman (entry 40): the argument must not kill a cycle that actually exists, and it must break when 3 is replaced by 5.
- **Source/code:** `angles/cycles/README.md` (`Mutations.lean`); `inbox/merged/cycles.md`; `code/refresh_verify.py` (cycle trace). I did not rebuild the Lean.
- **Lead to chase:** keep this as a required regression on every new cycle bound; add the 125 < 128 witness next to the 5x+1 mutation guards already in commit `8380c1d`.

### 42. Mirkowska–Salwicki: "Collatz conjecture becomes theorem" and the standard-vs-nonstandard trap — `PUBLISHED CLAIM` (critiqued, unreviewed critique)
- **What:** arXiv:2310.13035 claims Collatz follows from an "algorithmic theory of natural numbers" and adds that it "cannot be proved in any elementary number theory" because it fails in non-standard models. The critique by Lafontaine & Cheong (Zenodo, 11 Sep 2026; unreviewed) says Lemma 4.1 concludes "no infinite computation exists" from an acyclic graph (an acyclic graph can have an infinite path) and then assumes the universal existence of iteration counts, which *is* the conjecture. The red-team front read the critique, not the paper's body.
- **Why a clue:** it shows the exact pit where nonstandard-model arguments fall (entry 19): an infinite path made entirely of standard numbers.
- **Source/code:** https://arxiv.org/abs/2310.13035 ; https://doi.org/10.5281/zenodo.22699324 ; red-team report §2.6.
- **Lead to chase:** none; red-flag only.

### 43. The Nichols "complete tree with the axiom of choice" — `PUBLISHED CLAIM` (preprint, community-assessed)
- **What:** arXiv:2112.07361 builds a "complete Collatz tree" and invokes the axiom of choice. The community (math.stackexchange 4369466) says it fails to show all naturals appear, no cycles, no infinite sequences. Using the axiom of choice to "construct" an object for a deterministic arithmetic map is itself an odd signal.
- **Why a clue:** AC for an arithmetical statement means the object being built was not pinned down. A safe test for any new proof: if it needs choice, it probably defines a different object.
- **Source/code:** red-team report §2.5; https://math.stackexchange.com/questions/4369466 .
- **Lead to chase:** none; red-flag.

### 58. The Lean kernel checks 65,536 trajectories in about 60 seconds, then the elaborator runs out of memory — `COMPUTED` + `PROVED` (Lean, per the Lean executor)
- **What:** `decide +kernel` verified the stopping-time descent for every n ≡ 3 (mod 4) up to 2^18 (4 chunks), using GMP-accelerated kernel Nat arithmetic, in about 60 s with no native code (`collatz_descent_verified_le_2pow18`, standard axioms only). At 10^6 in one chunk the elaborator is OOM-killed; chunking avoids it.
- **Why a clue:** this is a trusted-kernel path to finite verification that respects the repo rule (no `native_decide`). A mod-2^k sieve certificate could push it much further at the same kernel cost (entry 55 gives the survivor counts such a certificate would need).
- **Source/code:** `inbox/merged/main.md`; timings are the executor's. Not reproduced by me (the box was under heavy load while I wrote this).
- **More tooling oddities (variants front):** plain `decide` hits `maxRecDepth` on PRIMEGAME runs while `decide +kernel` checks them instantly; a 2000-step 5x+1 iterate needs `maxRecDepth 100000`; checking "every |n| ≤ 1000 enters a known cycle" by kernel `decide` ran out of memory (exit 137) on this shared 15 GB box, |n| ≤ 300 also failed, |n| ≤ 100 passes in about 25 s. The same worker wrote a false bound by mistake (10^20 < C5^[500] 7; the true value has 16 digits) and the kernel **rejected** it, a small sign that the patched kernel (Lean v4.33.1) is not rubber-stamping (compare entry 37). Kernel reduction is a poor brute-force engine: use the compute front for big ranges.
- **Lead to chase:** build a sieve-compressed certificate and compare checked range per CPU-second with Barina's GPU search.

### 60. Parking lot, not Collatz: a Lonely Runner n = 2 test failure at speeds (1, 66) — `COMPUTED` (executor's pytest run; not reproduced)
- **What:** `tests/test_properties.py::test_property_lonely_runner_n2_exact_rational_witness` fails with "Failed Lonely Runner n=2 for (1, 66)" in the Lean executor's repo, unrelated to the Collatz change.
- **Why a clue:** most likely a too-coarse Python witness-search grid for large speed ratios (a test bug), not a counterexample: the n = 2 Lonely Runner case is a theorem. Logged here because Alex asked for bugs and blindspots to be recorded.
- **Source/code:** `inbox/merged/main.md`.
- **Lead to chase:** make the witness search exact (rational endpoints) and record the finding in the repo's failed-attempts atlas.

---

# PART 8. PHYSICS, INFORMATION THEORY & COSMIC ANALOGIES

### 44. Random-walk drift as a bit budget: −0.138 bits per step — `HEURISTIC` + `COMPUTED`
- **What:** In the standard map an odd step multiplies by ~3 (+log₂3 = +1.585 bits) and an even step divides by 2 (−1 bit); with odd steps one third of all steps, drift = (log₂3 − 2)/3 ≈ **−0.138 bits/step**, predicting ≈ 7.2·log₂n steps ≈ 10.4·ln n. Data: mean standard steps for 2 ≤ n < 2×10^5 is **114.7** (≈ 10.0·ln n̄). For 5x+1 the drift flips to +0.107 bits/step; measured **+0.103** from 7 after 10^5 steps (entry 14). The literature front's model: log Tᵏ(n) is a random walk with drift ½ ln(3/4) per T-step, σ∞ ≈ 6.95 ln n.
- **Why a clue:** the whole conjecture sits on the sign of one number, log₂3 − 2 < 0. The "information budget" language (bits gained at odd steps, bits lost at even steps) is the cleanest physical reading: a 3x+1 orbit is a gas that cools.
- **Source/code:** `code/hunt2.py`; Kontorovich–Lagarias arXiv:0910.1944; literature report §2.1.
- **Lead to chase:** the first-passage distribution of this biased walk vs the observed delay histogram (`compute/data/hist_sigma.csv`): where do the tails deviate?

### 45. Collatz orbits are scale-free and look like geometric Brownian motion — `PUBLISHED CLAIM` (peer-reviewed, physics journals)
- **What:** da Luz, dos Santos, Raposo, Viswanathan (Phys. Rev. Research 3, 013073 (2021)) report **strong evidence of a scale-free power law** in hailstone sequences (orbits generated for n up to ~10^3000), analytically derived exponents, consistent with geometric Brownian motion with drift, and conjecture that the average iterations to reach 1 ∝ log n. Polli et al. (J. Phys. Complexity 5, 015011 (2024)) find "stochastic-like" behavior by cryptography tests, power spectra, detrended fluctuation, autocorrelation and entropy, claim it "cannot be ascribed to standard chaotic evolution", and identify "novel short- and mid-range correlations" in Collatz orbits.
- **Why a clue:** short- and mid-range correlations in a deterministic orbit are exactly where the random-parity model fails; they may be the same structure as the equal-delay runs (entry 5) and the paradoxical sequences (entry 9).
- **Source/code:** https://journals.aps.org/prresearch/abstract/10.1103/PhysRevResearch.3.013073 ; https://iopscience.iop.org/article/10.1088/2632-072X/ad271f (abstracts read; I did not check the papers' details).
- **Lead to chase:** locate the correlation structure Polli et al. identify; test whether it correlates with parity-vector blocks mod 2^k.

### 46. Carryless Collatz is Rule 90: a Sierpiński gasket hides in 3n — `PUBLISHED CLAIM` (unreviewed report)
- **What:** Hiroshi Harada (Zenodo 10.5281/zenodo.19413571, 2026-04-04; repo oceans20737/Collatz_Carryless) defines "shiftless" (n ↦ 3n + LSB(n)) and "carryless" Collatz models over GF(2) and argues that carryless 3n is the elementary cellular automaton **Rule 90**, generating a **Sierpiński gasket**, and that real Collatz chaos arises from interference of fractal order, LSB noise and carry avalanches. Report, not peer-reviewed; 0 citations at fetch time.
- **Why a clue:** it supplies a concrete cellular-automaton/fractal view of why 3n+1 looks structured and then breaks. The (x+1)P(x) over GF(2) identity itself is standard algebra; the interpretive claims are the author's.
- **Source/code:** https://doi.org/10.5281/zenodo.19413571 ; https://github.com/oceans20737/Collatz_Carryless (abstract/README read).
- **Lead to chase:** reproduce `code_03_3n.py`; test whether "carry avalanche lengths" predict stopping-time records (entry 3).

### 47. Information theory and entropy: what exists, honestly — `PUBLISHED CLAIM` (limited)
- **What:** The published information-theory links I found are (a) Waterman 1984 (Physica 10D), applying information theory to general cellular automata (not Collatz-specific), and (b) the Harada report (entry 46) and the Polli et al. entropy measures (entry 45). Dedicated information-theoretic *theorems* about Collatz were not found. The deepest established fact is already ergodic: T on ℤ₂ is conjugate to the full shift, so it has *maximal* entropy (log 2 per step, a consequence of the full-shift conjugacy) on Haar-typical points (entry 22).
- **Why a clue:** "Collatz has maximal entropy on ℤ₂ yet must contract on ℤ⁺" is the info-theoretic form of the measure-zero wall.
- **Source/code:** https://dornsife.usc.edu/msw/wp-content/uploads/sites/236/2023/09/msw-051.pdf ; literature report §2.6.
- **Lead to chase:** a quantitative entropy-production argument on ℤ⁺ (not ℤ₂) would be new.

### 48. Error-correcting codes: honest status, plus a rate-1 / syndrome analogy — `SPECULATIVE` (analogy is ours), built on `PROVED` facts
- **What:** *Published:* nothing established. The "quantum error correction" preprint is withdrawn (entry 39); a vixra paper and OEIS entries (A176999, A395244) encode Collatz trajectories as binary words (1 for 3x+1, 0 for ÷2) but do not claim a Hamming-distance or decoder structure (via a search summary; not read). *Ours:* the Terras bijection says the first k parities of an orbit are exactly the **low k bits of n**: every one of the 2^k bit-patterns occurs (I checked k = 16). So at the bit level Collatz is a **rate-1 code with zero redundancy**: no pattern is forbidden. The *only* redundancy appears at the integer layer, via the cycle equation n(2^L − 3^K) = Σ 3^{K−1−i}2^{a_i}, which acts like a **syndrome**: a parity sequence is "valid for a cycle" iff the right side is divisible by 2^L − 3^K and gives n > 0.
- **Why a clue (weakly):** this reframes the search for a proof as "find the missing redundancy": the constraint that kills ghost cycles is not in the digit patterns but in positivity + size. Flagged **SPECULATIVE**: no source states this.
- **Source/code:** parity/digit match in `code/hunt2.py` (F2); cycle equation per literature report §1.
- **Lead to chase:** study the set {(a_i) : (2^L − 3^K) divides Σ …} per near-miss (L,K); is it empty for all but 1→4→2?

### 49. Black-hole / event-horizon / cosmic-censorship analogy — `SPECULATIVE` (ours; no Collatz-black-hole paper found)
- **What:** My search found general black-hole thermodynamics literature (Hawking radiation, Bekenstein–Hawking entropy, the four laws of black-hole mechanics) but **no paper linking them to Collatz**. The analogy is ours: the cycle 1→4→2→1 is an *absorbing attractor*, an "event horizon" for every verified orbit (2^71 of them fall in); a hypothetical divergent orbit or a rival cycle would be a *naked singularity*, and "Collatz is true" would be a **cosmic-censorship-style** statement. The second-law analogy: the drift (entry 44) is an entropy-increasing arrow that always pushes orbits down.
- **Why a clue (weakly):** it names the two logically distinct failure modes (nontrivial cycle vs divergence) as two kinds of "naked" objects, and it suggests asking what "area theorem" would hold: is there a monotone quantity that never decreases along every orbit? (Terras-style stopping time is not monotone; 27 shows that.) Flagged **SPECULATIVE**.
- **Source/code:** analogy ours; background: https://arxiv.org/abs/hep-th/0409024 (search result).
- **Lead to chase:** look for a Lyapunov-style monotone for the *Syracuse* (odd-to-odd) map on suitably coarse-grained residue classes.

### 50. Antimatter: the negative integers as a CPT-style mirror — `SPECULATIVE` (naming), `PROVED` (symmetry)
- **What:** The map identity C3(−n) = −C3m(n) (entry 11) is a literal symmetry: "positive 3x+1" and "negative 3x+1" are the *same* system as 3x+1 and 3x−1 on positives. We can call the 3x−1 cycles (1, 5, 17) the "antimatter" attractors. The proved fact is the symmetry; the physics vocabulary is ours.
- **Why a clue (weakly):** the matter/antimatter asymmetry (one attractor with 3 elements vs three with 2, 5, 18) is a vivid statement of why the sign matters: a proof must break the symmetry.
- **Source/code:** `angles/variants/CollatzVariants/Cycles.lean` (`C3_neg`, `semiconj_neg`).
- **Lead to chase:** find the invariant that distinguishes C3's positive and negative sides (e.g., relative size of 3x+1 vs 3x−1 carries).

### 57. The step-count distribution is *not* the coin-flip model at 36 bits, but the gap shrinks with size — `COMPUTED` + `HEURISTIC` (unresolved)
- **What:** For all n < 2^36, the number of T-steps S has mean 169.92, variance 2360.5, skew 0.656 and excess kurtosis 0.665. A Monte-Carlo of the pure coin-flip walk (x → x + ln 1.5 or x − ln 2, same start law) gives mean 173.3, variance 2517, skew 0.870, kurtosis 1.235 (analytic inverse-Gaussian 0.875 / 1.28). The real skew and kurtosis plateau near 0.66 from 26 to 36 bits instead of decaying like 1/√ln n; S/ln n converges *slowly from below* to 6.952 (6.894 at 36 bits). **Correction by the same contributor:** a first guess blamed lag-1 parity anticorrelation. A test on 3000 random 256-bit n (7.4×10^5 pairs per phase) found lag-1 parity correlations −0.0013, −0.0018, −0.0010, −0.0007, +0.0016 (SE ≈ 0.0012), consistent with **zero**, and odd-step fractions 0.4944–0.5042. The remaining 5.5% variance deficit (var(S)/ln n = 95.8 vs 101.4 predicted) would need small correlations at many lags (Σρ_k ≈ −0.028) or a finite-size effect: std(S)/√ln n = 9.96 (64-bit), 10.07 (256-bit), 10.10 (1024-bit) versus the theory value 10.07, so asymptotically the random model fits. The "skew/kurtosis plateau" claim stands **only for n < 2^36**.
- **Status of the two self-corrections:** the lag-1 anticorrelation explanation is **unsupported** and was withdrawn by the compute front. The cause of the lighter tails below 2^36 is **unresolved** (possibly a finite-size effect; the REPORT also notes the S distribution is inverse-Gaussian-like, with 0.117% of mass beyond +4σ). Combined with the withdrawn "odd fractions hug ln2/ln3" claim in entry 13, both over-interpretations of small-cycle / small-n structure are off the board.
- **Why a clue:** the coin-flip model is excellent in aggregate at large bit-length; the real Collatz structure (the plateaus of entry 5, the comb holes of entry 61) lives in *neighbors'* correlations and in the log₂3 lattice of possible S, not in single-trajectory lag-1 parity statistics.
- **Source/code:** `angles/compute/REPORT.md` §1.3 (final wording), `compute/data/hist_S_by_bits.csv`, `compute/data/rw_model_mc.json`, `compute/src/parity_stats.py`, `compute/src/parity_acf.py` (I did not re-run the parity scripts). Notes: `inbox/merged/compute.md`.
- **Lead to chase:** measure correlations *between adjacent starts* (n, n+1, …) rather than within one orbit; that is where plateaus and the 5.5% deficit should show.

---

# PART 9. OPEN "WTF" QUESTIONS & META-LORE

### 51. Erdős's quote, verified, and the prize that wasn't — `PUBLISHED CLAIM` (sources read)
- **What:** The quote is **not** one fixed sentence. Lagarias, *Amer. Math. Monthly* 92 (1985), p. 3, prints "Paul Erdős commented concerning the intractability of the 3x+1 problem: **'Mathematics is not yet ready for such problems.'**" with no date, occasion, or reference. Guy, *Unsolved Problems in Number Theory* (Problem E16, p. 330) prints "**Mathematics may not be ready for such problems**", again unsourced. Lagarias (2010 overview, p. 23) records Erdős saying in conversation: "**Hopeless. Absolutely hopeless.**" ("Erdős-speak" for no promising approach known) and calls the dictum "still valid" (p. 14). The **$500 "prize"** is an estimate: erdosproblems.com reports that around 1983 Graham asked Erdős to value the problem on his prize scale and he said $500 (from Lagarias's personal communication); Erdős did not formally offer it. Other prizes (Lagarias 1985 p. 4): $50 (Coxeter, 1970; $100 for a counterexample per Trigg) and **£1000 (B. Thwaites, 1982)**, who claimed to originate the problem in 1952. Erdős published no result on 3x+1. Wikipedia currently uses the "may not be ready" wording.
- **Why a clue:** it shows how much "known quote" lore is secondhand. Use "Erdős reportedly said" and cite Lagarias, never "Erdős wrote".
- **Source/code:** https://erdosproblems.ai/wiki/library/number_theory/lagarias_1985_3x1_problem_generalizations/erdos_remarks_p3_p4 ; https://www.erdosproblems.com/1135 ; https://erdosproblems.ai/wiki/problems/number_theory/E1135 (all fetched via search).
- **Lead to chase:** none mathematical; fix attributions in any report that quotes Erdős.

### 52. Two halves, two walls: why a BB(14) machine exists for cycles but none for divergence — `HEURISTIC` (our synthesis of entries 17, 31, 32)
- **What:** The cycle half is Π⁰₁ and has a 14-state cryptid (entry 31). The divergence half ("∃ n ∀k Tᵏ(n) ≠ 1") is Σ⁰₂ in its negation and has **no finite witness**, so no halting machine can search for it. For *specific* starts (7 under 5n+1) a cryptid exists (entry 32) because "7 reaches 1" is a Σ⁰₁ event.
- **Why a clue:** it explains why partial results pile up on cycles (Hercher, Barina) and none at all on divergence: they are different kinds of statement. A proof strategy must treat them separately.
- **Source/code:** logical complexity per Kurtz–Simon / literature report §2.8; cryptid table (wiki). The synthesis is ours.
- **Lead to chase:** prove the Σ⁰₂/Π⁰₂ classification in Lean; find a *certificate form* for "no divergent orbit" (e.g., a well-founded coarse-graining) that would put it in a checkable class.

### 53. Terras's parity-proportion conjecture — `PUBLISHED CLAIM` (conjecture, supported by Rozier–Terracol)
- **What:** Terras conjectured that the proportion of odd terms in the first terms of an orbit determines its stopping time. Rozier–Terracol show that exceptions ("paradoxical" sequences, entry 9) are tied to the Collatz conjecture and "most likely occur finitely many times".
- **Why a clue:** if exceptions are finite, the conjecture says the random-parity heuristic is *exactly right* for large n; that is a precise, falsifiable form of "no conspiracies".
- **Source/code:** https://arxiv.org/abs/2502.00948 (read the abstract and intro).
- **Lead to chase:** extend my paradoxical-shape table (entry 9) to larger n with a C scan; check whether new shapes appear beyond (65,41).

### 54. Where does the verified range end, and what could it ever prove? — `PUBLISHED CLAIM`
- **What:** Collatz holds for every n < 2^71 ≈ 2.36×10^21 (Barina 2025). That enormous evidence cannot rule out a counterexample at 10^22, because the problem is Π⁰₂ and mathematics has no theorem forcing small cases to decide large ones. But it *does* constrain cycles hard (entry 10) and refutes any "disproof" without a witness (entry 37).
- **Why a clue:** computation is strong evidence only for the Π⁰₁ half (cycles via Barina+Eliahou), almost none for divergence. That is the empirical shadow of entry 52.
- **Source/code:** https://doi.org/10.1007/s11227-025-07337-0
- **Lead to chase:** none new; keep on the checklist as the statement-review baseline.

### 59. Where to mirror this dossier: Alex's atlas repo already has anomaly-log files — `PUBLISHED CLAIM` (repo files, seen by the Lean executor)
- **What:** The Lean executor reports that Alex's atlas repo has `problems/collatz-conjecture/experiments/COLLATZ-WTF-FINDINGS-BOUNDARY-ATLAS-2026-07-05.md`, `COLLATZ-WTF-ODDNESS-FIELD-GUIDE-2026-07-05.md` and `FAILED-ATTEMPTS-WEIRDNESS-ATLAS-2026-07-05.md` as the repo's native places for weird findings, with finding classes R7: bug / error / issue / problem / concern / dilemma / conflict / gap / hole / blindspot.
- **Why a clue (meta):** a new clue should be mirrored in those files so the dossier and the repo do not drift. I did not open the repo and I **do not commit or push** (task rule); the parent should decide whether to mirror.
- **Source/code:** `inbox/merged/main.md`.
- **Lead to chase:** map this dossier's tags (PROVED … SPECULATIVE) onto the repo's R7 classes.

---

# RANKING: TOP 10 MOST PROMISING CLUES

*Ranking weights: does it point at a concrete, formalizable, attackable target; how solid is the evidence; how novel versus already done (ccchallenge).*

1. **Entry 31: Weak Collatz is a 14-state Busy Beaver cryptid** with a Lean formalization. The cycle half has an exact, formal price. Audit the Lean statement against "no nontrivial positive cycle."
2. **Entry 5: plateaus of 96, 120 and 449 consecutive integers with identical flight length**, now with a measured coalescence: the 449-block collapses onto 19 values by T^54, and the longest plateau grows like n^0.23. A hidden coarse-grained invariant the independent-coin model cannot see, and a candidate covering argument.
3. **Entry 9: every paradoxical sequence has (j, q) on log₂3 mediants** (7 shapes, q/j ∈ [0.625, 0.6308]). Cheap to extend and directly tied to Terras's conjecture.
4. **Entries 55, 56, 61, 8, 10: log₂3 governs everything.** The survivor sieve doubles exactly on a Beatty rule (599 of 599 k; dead levels 3, 6, 9, 11, 14, 17, 19, 22; 2^k−1 never dies). Cycle exclusion jumps only at convergents and semiconvergents: first failing k = 41, 253, 971, 12,276, and **1539/971 is now a kernel-checked bound in main-repo commit `8380c1d`**. The total-step distribution has an exact comb of holes on the same lattice (entry 61).
5. **Entry 25: any counterexample forces a wandering Fatou domain** for an explicit entire function (Letherman–Schleicher–Wood). A complex-dynamics target the Collatz-Lean world is not chasing.
6. **Entry 22: the 2-adic conjugacy and the Bernstein–Lagarias fixed points (−1 and 1/3)**, with a clean Lean route via Mathlib `PadicInt`.
7. **Entry 29: Antihydra and Mahler's 3/2 problem** share the exact obstruction of Collatz divergence (parity equidistribution for one deterministic orbit). A breakthrough anywhere on this wall transfers.
8. **Entry 32: 5n+1 is itself a BB(9) cryptid.** Proving 7 diverges under 5n+1 is the smallest honest test of any divergence method.
9. **Entry 48: Collatz as a rate-1 code whose only redundancy is the cycle-equation syndrome** (SPECULATIVE framing on a solid substrate), a way to classify admissible cycle shapes.
10. **Entries 17 and 52: the Π⁰₁ vs Π⁰₂ asymmetry** (cycles are checkable, divergence is not). It organizes everything else and explains why cycle bounds exist while divergence has none.

*Honourable mentions:* entry 62 (elementary cycle bounds are multiplier-blind: 5x+1's 13-cycle passes them), entry 26 (inverse tree: exact thirds mod 3 and λ = 1.2637637), entry 24 (not even a positive proportion provably reaches 1), entry 27 (Chamberland's rival attracting 2-cycle), entry 13 (q = 3 as a phase boundary and the d = 139 cycle zoo; withdrawn "hugs ln2/ln3" claim), entry 57 (lighter tails below 2^36, cause unresolved), entry 3 (the 205-step record cliff).

---

# HOW TO ADD AN ENTRY

1. **Where:** drop a Markdown file in `dossier/inbox/`, named `<front>-<short-slug>.md` (fronts: literature, redteam, compute, variants, cycles). One file may hold several entries. Do **not** edit this file directly: the dossier worker merges inbox files and renumbers.
2. **Template** (copy exactly):

```
### <Title> — `TAG`
- **What:** plain words, with numbers.
- **Why a clue:** one or two sentences; say what it might constrain.
- **Source/code:** URL/DOI or file path + command/range. Mark anything you did not read yourself.
- **Lead to chase:** one concrete next step.
- **Theme:** Outliers & records | Near-misses | Ghost cycles & mirror worlds | Undecidability & god mode | Chaos/fractals/2-adic | Machines & cryptids | Fake proofs & system failures | Physics/info-theory/cosmic | Open WTF
```
3. **TAG** must be one of: `PROVED`, `COMPUTED`, `PUBLISHED CLAIM`, `HEURISTIC`, `SPECULATIVE`. If an entry mixes (e.g., a proved symmetry with an analogy we named), write both tags and say which part is which.
4. **Rules:** never invent a source. If an analogy or woo item is folklore or your own, tag it `SPECULATIVE` and write "analogy is ours". For `COMPUTED`, give code and range so someone can re-run it in under a few minutes, or point to a file under `compute/`. For anything unreviewed (viXra, Zenodo, AI-assisted preprints), say "unreviewed". No commits or pushes to GitHub from this workflow.
5. **Merge:** run `python3 dossier/code/merge_inbox.py`. It appends each new inbox file under the appendix below, then moves it to `inbox/merged/`.

---

# APPENDIX: MERGED INBOX ENTRIES

<!-- INBOX-START -->
*(Inbox notes received so far were promoted by hand: first wave into entries 5, 11, 13, 14, 22, 26, 55–60 (`compute.md` two batches, `main.md`, `variants.md`); second wave into updates of 5, 10, 13, 55, 56, 57 and new entries 61–62 (`compute.md` third batch, `cycles.md`), plus main-repo commit `8380c1d`. Originals are in `inbox/merged/`. Notes arriving later are appended here by `code/merge_inbox.py`.)*
<!-- INBOX-END -->
