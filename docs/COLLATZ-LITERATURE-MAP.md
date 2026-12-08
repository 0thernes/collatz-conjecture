# Collatz Conjecture: Map of Approaches, Obstructions, and Lean-Attackable Targets

*Literature angle. Compiled 2026-12-04 (America/Los_Angeles) for the 0thernes Collatz attack. Every URL below came up in a live search or fetch during compilation. Numerical facts marked (computed) were recomputed in `facts.py`, which sits next to this file.*

---

## 0. TL;DR

- **Status:** open. Nobody has a proof. All known results are of three kinds: (a) "almost all" density statements, (b) constraints on what a counterexample would have to look like (cycle bounds, verification bounds), and (c) meta-results showing that *generalized* Collatz problems are undecidable.
- **The two ways the conjecture could fail** (Hercher 2023 frames it this way): a **nontrivial cycle**, or a **divergent orbit**. Cycle work is in good shape: any cycle would need at least 92 local minima and on the order of 10^11 odd terms. Divergence is the real wall. No technique rules out even a single divergent orbit.
- **Core obstruction, in one line:** every density or probabilistic method controls sets of density 1 (or Haar measure 1 in ℤ₂). A single bad orbit, or the positive integers as a whole inside ℤ₂, has density/measure 0, so those methods cannot see it.
- **Big blindspot for this project:** the **Collatz Conjecture Challenge** (https://ccchallenge.org/) is already formalising the Collatz literature paper by paper in Lean and other proof assistants. Tao 2022, Eliahou 1993, Hercher 2023, Bernstein–Lagarias 1996, Monks 2013, Rozier–Terracol 2025 and others are listed as "Ready to be audited". Böhm–Sontacchi 1978 is "Formalised". Krasikov–Lagarias, Monks 2006 and Knight 2026 are "Being formalised". A zero-`sorry` Lean 4 proof of Terras's density-one theorem also exists (https://github.com/lechmazur/terras_density_one), and so does a Tao blueprint (https://gotrevor.github.io/tao-collatz/blueprint/dep_graph_document.html). **We should reuse or audit these rather than duplicate them.** Auditing is itself a contribution that the challenge counts.

---

## 1. Definitions used throughout

- Col(n) = n/2 if n is even, 3n+1 if n is odd.
- Shortcut (Terras) map: T(n) = n/2 if n is even, (3n+1)/2 if n is odd.
- Stopping time σ(n) = least k with Tᵏ(n) < n. Total stopping time σ∞(n) = least k with Tᵏ(n) = 1.
- Cycle equation (Böhm–Sontacchi 1978): a T-cycle with K odd steps and L total steps through n satisfies n·(2^L − 3^K) = Σ_{i<K} 3^{K−1−i}·2^{a_i}, with 0 ≤ a_0 < a_1 < … < L. Everything in cycle theory follows from this together with how close 2^L can get to 3^K.

---

## 2. Approach-by-approach map

For each entry: **Proves** / **Obstruction** / **Open sub-questions** / **Lean feasibility**.

### 2.1 Probabilistic heuristics (random-walk models)
- **Sources:** Lagarias, "The 3x+1 problem and its generalizations", Amer. Math. Monthly 92 (1985), https://web.williams.edu/Mathematics/sjmiller/public_html/355Sp24/addcomments/Lagarias_3x+1AndItsGeneralizations.pdf. Kontorovich–Lagarias, "Stochastic models for the 3x+1 and 5x+1 problems", https://arxiv.org/abs/0910.1944. Lagarias, "The 3x+1 Problem: An Overview", https://arxiv.org/abs/2111.02635.
- **Proves:** nothing rigorous about the integers. The model treats parities as fair coin flips, so log Tᵏ(n) is a random walk with drift ½·log(3/4) < 0 per step. That predicts every orbit descends, with σ∞(n) ≈ (2/log(4/3))·log n ≈ 6.95·log n on average. The same model predicts **divergence for 5x+1**, which matches experiment: under 5x+1, the number 7 has grown to 232 bits after 2000 steps (computed).
- **Obstruction:** parities along a single deterministic orbit are not independent random bits. The model holds for "most" n, but a conspiracy on a set of density zero is invisible to it. The heuristic cannot distinguish "no exceptions" from "a measure-zero set of exceptions".
- **Open:** prove that *any* deterministic orbit has asymptotically half odd steps, or even a positive lower bound on its fraction of even steps.
- **Lean:** the model itself is easy to state (Mathlib probability). It proves nothing about Collatz, so it is low value.

### 2.2 Terras / Everett: almost all n have finite stopping time
- **Sources:** Terras, Acta Arith. 30 (1976), https://matwbn.icm.edu.pl/ksiazki/aa/aa30/aa3034.pdf (DOI https://doi.org/10.4064/aa-30-3-241-252). Everett, Adv. Math. 25 (1977), https://doi.org/10.1016/0001-8708(77)90087-1.
- **Proves:** {n : σ(n) < ∞} has natural density 1. The key lemma is the **Terras bijection**: the parity vector of the first k steps of T induces a bijection between ℤ/2ᵏ and {0,1}ᵏ. Refinements: Allouche showed Col_min(N) < N^θ for almost all N when θ > 0.869, and Korec extended this to θ > log3/log4 ≈ 0.7924. (Both are cited in Tao's introduction, https://arxiv.org/abs/1909.03562.)
- **Obstruction:** natural density 1 still allows infinitely many exceptions. Iterating the argument fails because the descended values are not uniformly distributed. Tao identifies this as the reason naive iteration stalls.
- **Open:** whether the set of n with σ(n) = ∞ is empty. A 2026 preprint (Nashida, Zenodo, AI-assisted, **not peer-reviewed**, listed on ccchallenge) claims a strict improvement of the Terras-type exponent with Lean support.
- **Lean:** **highly feasible, and already done for Terras** (https://github.com/lechmazur/terras_density_one, with a Zenodo record at https://doi.org/10.5281/zenodo.23629483). **The Allouche and Korec N^θ refinements have no formalisation listed on ccchallenge. That is a gap.**

### 2.3 Krasikov–Lagarias: lower bounds on the inverse tree
- **Source:** "Bounds for the 3x+1 problem using difference inequalities", Acta Arith. 109 (2003), https://arxiv.org/abs/math/0205002.
- **Proves:** for every a ≢ 0 mod 3, the number of n ≤ x whose orbit reaches a is at least x^0.84 for large x. In particular, at least x^0.84 integers up to x reach 1. The proof uses a system of difference inequalities with k = 11 and a feasibility certificate found by computer via linear programming (exponent log₂ λ ≈ 0.84175).
- **Obstruction:** the method improves as k grows, but by its nature it seems capped below exponent 1. A bound of x^1 would still not prove the conjecture, which needs *all* n, not a positive proportion.
- **Open:** push the exponent toward 1. Prove a positive lower density of n that reach 1, which is still unknown in natural density.
- **Lean:** feasible but heavy. The LP certificate verification is mechanical. ccchallenge lists it as **"Being formalised"**, so avoid duplicating.

### 2.4 Tao 2019/2022: almost all orbits attain almost bounded values
- **Source:** https://arxiv.org/abs/1909.03562; Forum Math. Pi 10 (2022), https://doi.org/10.1017/fmp.2022.8; blog post https://terrytao.wordpress.com/2019/09/10/almost-all-collatz-orbits-attain-almost-bounded-values/.
- **Proves:** for *any* f(N) → ∞, Col_min(N) < f(N) for almost all N in **logarithmic density**. For example, Col_min(N) < log log log log N almost always. The method uses the Syracuse map, a first-passage stabilisation property, and Fourier decay of a skew random walk on ℤ/3ⁿℤ, controlled by a 2-D renewal process and a union of triangles.
- **Obstruction:** (i) it is logarithmic density rather than natural density. (ii) It gives "almost bounded", not "reaches 1". (iii) Like every density result, it cannot rule out a density-zero set of divergent or cyclic orbits. Tao's blog post discusses why the full conjecture remains out of reach of these methods.
- **Open:** upgrade to natural density. Get Col_min(N) ≤ C for a fixed constant C on a density-1 set, which would be "almost all orbits reach 1" if combined with the verification bound.
- **Lean:** a formalisation is **already listed as "Ready to be audited"**, with 3 formalisations on ccchallenge (blueprint: https://gotrevor.github.io/tao-collatz/blueprint/dep_graph_document.html). An **audit** is the highest-leverage contribution here.

### 2.5 Cycle bounds: Steiner, Simons, Simons–de Weger, Hercher, Eliahou
- **Sources:**
  - Steiner 1977, "A theorem on the Syracuse problem", Proc. 7th Manitoba Conf. 553–559: no nontrivial 1-cycles ("circuits"). The follow-up for qx+1 is in Fibonacci Quarterly 19.3 (1981), https://www.fq.math.ca/Scanned/19-3/steiner.pdf.
  - Simons 2005, no 2-cycles, Math. Comp. 74, https://www.ams.org/journals/mcom/2005-74-251/S0025-5718-04-01728-4/S0025-5718-04-01728-4.pdf.
  - Simons–de Weger, Acta Arith. 117 (2005), https://doi.org/10.4064/aa117-1-3 (PDF https://deweger.net/papers/%5B35%5DSidW-3n+1-ActaArith%5B2005%5D.pdf): no m-cycles for m ≤ 68, later improved to 75 (m ≥ 76).
  - **Hercher, J. Integer Seq. 26 (2023) Art. 23.3.5**, https://cs.uwaterloo.ca/journals/JIS/VOL26/Hercher/hercher5.html: **m ≥ 92**. A corrigendum fixes an inequality in Thm 21: https://cs.uwaterloo.ca/journals/JIS/VOL26/Hercher/corrigendum.pdf.
  - Eliahou, Discrete Math. 118 (1993), https://doi.org/10.1016/0012-365x(93)90052-u: any nontrivial T-cycle has at least 17,087,915 elements, with that bound tied to the verification limit of its time.
  - Knight, "Collatz high cycles do not exist", Discrete Math. 349 (2026), https://doi.org/10.1016/j.disc.2025.114812.
  - Lagarias, "The set of rational cycles for the 3x+1 problem", Acta Arith. 56 (1990), https://doi.org/10.4064/aa-56-1-33-53.
- **Proves:** cycle structure is heavily constrained. Combining Eliahou's method with Barina's 2^71 verification forces any nontrivial cycle to have length ≥ 355,504,839,929; Barina states this in his 2025 paper (§6). Hercher showed that verifying all n ≤ 3·2^69 would push the minimum number of odd terms to ≥ 1.375·10^11. Barina's timeline shows that threshold (1.5·2^70) was passed on 2023-11-03.
- **The Baker / linear-forms-in-logs link:** a cycle requires 2^L − 3^K > 0 to be small relative to the cycle elements. Lower bounds for |L·log2 − K·log3| (Baker theory; Rhin's bound; Laurent–Mignotte–Nesterenko as used by Simons) give an upper bound on the cycle length. The verification bound X₀ together with continued fractions of log₂3 gives a lower bound. When the two clash, the cycle is ruled out. Convergents of log₂3 are 3/2, 8/5, 19/12, 65/41, 84/53, 485/306, 1054/665, 24727/15601, … (computed). These are the "near misses" where 2^L ≈ 3^K and cycles would be cheapest.
- **Obstruction:** each m (number of local minima, or "excursions") needs separate work, and the bounds grow only logarithmically with X₀. Simons–de Weger estimated that m ≥ 83 would be out of reach for centuries at the 2005 pace; Hercher beat that with new ideas. **No method handles all m simultaneously.** Baker bounds are too weak to close the general case.
- **Open:** no cycles for all m (that is the full cycle half of the conjecture). Find an effective bound that is uniform in m.
- **Lean:** **feasible and well-scoped.** The Böhm–Sontacchi cycle equation is already formalised (ccchallenge). Eliahou and Hercher are "Ready to be audited". Steiner and Simons rely on Baker-type theorems that Mathlib lacks; the practical route is to take the linear-forms bound as an **explicit named hypothesis** and verify everything else, including the continued-fraction and interval arithmetic.

### 2.6 2-adic extension and conjugacy to the shift
- **Sources:** Lagarias 1985 (Monthly, above). Bernstein–Lagarias, "The 3x+1 conjugacy map", Canad. J. Math. 48 (1996), https://doi.org/10.4153/cjm-1996-060-x (retypeset PDF: https://cr.yp.to/papers/3x1conjmap-19960215-retypeset20220326.pdf).
- **Proves:** T extends to a continuous map on ℤ₂. The parity-vector map Q: ℤ₂ → ℤ₂ is a measure-preserving homeomorphism (an isometry) that conjugates T to the one-sided shift S. So T on ℤ₂ is Bernoulli, ergodic, strongly mixing, and topologically "maximally chaotic". Bernstein–Lagarias study Φ = Q⁻¹ and show Φ mod 2ⁿ has order 2^{n−4} for n ≥ 6. They conjecture that Φ has exactly two odd fixed points, −1 and 1/3.
- **Obstruction:** in ℤ₂ the dynamics is completely understood, and *that is exactly the problem*. Every behaviour (cycles, divergence) occurs for some 2-adic integers. ℤ⁺ is a Haar-null countable subset, so the conjugacy says nothing about which parity sequences are realised by positive integers. The conjecture becomes the question of which 2-adic integers Φ sends ℤ⁺ to, a statement about rationality and periodicity of digit sequences that looks as hard as the original problem.
- **Open:** the Bernstein–Lagarias fixed-point conjecture. The **Periodicity Conjecture**: every rational with odd denominator has an eventually periodic T-orbit (Lagarias overview).
- **Lean:** **very feasible.** Mathlib has `PadicInt` (ℤ_[2]). We can define T on ℤ_[2], prove continuity, prove that Q is an isometric bijection, and derive the Terras bijection mod 2ᵏ as a corollary. ccchallenge lists Bernstein–Lagarias as "Ready to be audited", so check that formalisation's scope first.

### 2.7 Ergodic / measure views
- **Sources:** Lagarias 1985; Matthews' survey "Generalized 3x+1 mappings: Markov chains and ergodic theory", http://www.numbertheory.org/pdfs/survey.pdf.
- **Proves:** Haar measure on ℤ₂ is invariant and mixing for T (via 2.6). For generalized maps, Markov-chain models on residue classes predict orbit statistics.
- **Obstruction:** same as 2.6. Ergodic theorems give almost-everywhere statements, and ℤ⁺ has measure zero. "Typical" never implies "every".
- **Lean:** measure preservation on ℤ_[2] is feasible after 2.6. Mixing is harder.

### 2.8 Conway / FRACTRAN undecidability; Kurtz–Simon Π⁰₂-completeness
- **Sources:**
  - Conway, "Unpredictable iterations" (1972), https://gwern.net/doc/cs/computable/1972-conway.pdf.
  - FRACTRAN (1987), https://www.cs.cmu.edu/~15455/resources/Conway87.pdf.
  - Kurtz–Simon, "The undecidability of the generalized Collatz problem", TAMC 2007, https://doi.org/10.1007/978-3-540-72504-6_49 (draft: http://people.cs.uchicago.edu/~simon/RES/collatz.pdf).
  - Survey of Conway's iteration work: https://par.nsf.gov/servlets/purl/10276329.
- **Proves:** for generalized Collatz maps g(x) = aᵢx + bᵢ on x ≡ i (mod p), it is undecidable whether g reaches 1 from all 2ᵏ (Conway). It is **Π⁰₂-complete** whether *every* positive integer reaches 1 (Kurtz–Simon). Kurtz–Simon handle "garbage" starting states with a double simulation, an outer machine plus an inner, clocked consistency checker.
- **What it implies:** no uniform algorithm or proof method settles all Collatz-like maps. The specific 3x+1 instance could still be easy or hard; undecidability of the family says nothing definite about one member. It does explain why there is no "generic" technique.
- **Logical-complexity insight:** "no nontrivial cycle" is a **Π⁰₁** statement (it is checkable for each (n, k)). If it were independent of PA or ZFC it would therefore be *true*: a counterexample would be a finite, provable witness. The full conjecture "∀n ∃k Tᵏ(n) = 1" is **Π⁰₂**, so an independence result would not automatically make it true. That is the space where "Collatz is unprovable" speculation lives (Conway raised the possibility; Lagarias's overview discusses it). **There is no evidence of independence.**
- **Open:** is the mod-2 (or mod-p for small p) generalized Collatz problem already undecidable? Kurtz–Simon need large moduli. Which modulus marks the decidability boundary?
- **Lean:** **feasible, with medium difficulty.** Mathlib has computability theory (`Nat.Partrec`, Turing machines). Conway 1972 has **no formalisation listed** on ccchallenge. Kurtz–Simon has 1 listed.

### 2.9 Automata / rewriting / SAT (Yolcu–Aaronson–Heule)
- **Source:** "An Automated Approach to the Collatz Conjecture", J. Autom. Reasoning 67 (2023), https://arxiv.org/abs/2105.14697; code at https://github.com/emreyolcu/rewriting-collatz.
- **Proves:** an 11-rule mixed binary–ternary string rewriting system terminates **iff** Collatz holds. Natural matrix interpretations provably cannot prove termination of Zantema's unary system. SAT-found matrix interpretations (up to dimension 5) prove nontrivial *weakenings* automatically.
- **Obstruction:** the needed termination orders apparently do not exist in the searched classes. A series of 2026 AI-assisted, **unreviewed** Zenodo preprints by H. Nashida claims dimension-free barriers: natural/arctic matrix interpretations alone make no progress on collatz-T in *any* dimension. They also claim a dichotomy, "entangled" maps such as Collatz admit no staged valuation certificate (DOIs 10.5281/zenodo.23081447 and 10.5281/zenodo.23081491, as cited in the ccchallenge listing). Treat these as claims, not established results.
- **Open:** the four mod-8 weakening conjectures of YAH (classes 1, 5, 7 mod 8) are reported open.
- **Lean:** **feasible.** Termination ⇔ Collatz is a clean equivalence proof. Certificates for the proven weakenings can be checked in the Lean kernel.

### 2.10 Verification bounds (Barina)
- **Source:** Barina, J. Supercomput. 81 (2025) Art. 810, https://doi.org/10.1007/s11227-025-07337-0; project page https://pcbarina.fit.vutbr.cz/; code at https://github.com/xbarin02/collatz/.
- **Proves:** every n < 2^71 converges (2025-01-15). The live project page reports ≈ 2075·2^60 ≈ 2^71.02. Barina found new path records, and peak values follow the Lagarias–Weiss prediction of ~n² growth.
- **Obstruction:** finite. Its value is that it feeds cycle bounds (2.5) and the minimum size of a counterexample.
- **Lean:** kernel-checking up to 2^71 is infeasible. Small bounds plus certified sieve lemmas (residue classes that provably descend, à la Monks 2006, https://doi.org/10.1090/s0002-9939-06-08567-4) are feasible but of low value.

### 2.11 Stopping-time and total-stopping-time records
- **Sources:** Eric Roosendaal's tables: https://www.ericr.nl/wondrous/, delay records https://ericr.nl/wondrous/delrecs.html, glide records https://www.ericr.nl/wondrous/glidrecs.html. Applegate–Lagarias, "Lower bounds for the total stopping time of 3x+1 iterates", Math. Comp. 72 (2003), https://arxiv.org/abs/math/0103054.
- **Facts:** Roosendaal lists 147 delay records, the highest being 2456 at N = 28,019,077,177,231,758,495, and a glide record of 1575 at N = 180,352,746,940,718,527. Applegate–Lagarias prove that infinitely many n have σ∞(n) ≥ 6.14316·log n, via a depth-60 tree search with ~3.5·10^8 critical paths. Stochastic models predict the record ratio is much larger (Kontorovich–Lagarias).
- **Obstruction:** records are empirical. Upper bounds on σ∞(n) of the form c·log n are equivalent in strength to the conjecture.
- **Lean:** the Applegate–Lagarias certificate is huge but mechanical. Feasible only with heavy engineering.

### 2.12 Complex/real extensions and Julia-set fractals
- **Sources:** Letherman–Schleicher–Wood, "The 3n+1 problem and holomorphic dynamics", Exp. Math. 8 (1999), http://dml.mathdoc.fr/item/1047262405/. Chamberland, "A continuous extension of the 3x+1 problem to the real line" (1996), listed at https://chamberland.sites.grinnell.edu/publications/ (map f(x) = x + ¼ − ((2x+1)/4)·cos(πx)).
- **Proves:** entire functions interpolate Collatz. Letherman–Schleicher–Wood show the integers lie in the Fatou set, and that the conjecture becomes a question about Fatou components (none of the integers lie in Baker domains). The real and complex pictures produce fractal Julia sets: the famous "Collatz fractal".
- **Obstruction:** the extension adds new real and complex behaviour, such as other attracting cycles and escaping orbits, that does not constrain the integers. Many interpolations exist, and conclusions depend on which one you pick.
- **Lean:** low value. Complex-dynamics infrastructure in Mathlib is thin.

### 2.13 Inverse tree / Wirsching
- **Source:** Wirsching, *The Dynamical System Generated by the 3n+1 Function*, LNM 1681 (1998), https://doi.org/10.1007/BFb0095985.
- **Proves:** asymptotic analysis of predecessor-set counting functions; the backward branching structure, which is mod-3 sensitive (multiples of 3 have no odd predecessors); links to Krasikov–Lagarias-type bounds.
- **Obstruction:** showing that the tree rooted at 1 covers *all* of ℤ⁺ is exactly the conjecture. Counting bounds give x^c with c < 1.
- **Lean:** basic predecessor-tree lemmas are easy. Asymptotics are harder.

### 2.14 Logic-independence speculation
- See 2.8. The Π⁰₁ / Π⁰₂ split is the rigorous content. Everything else is speculation. **Don't spend Lean effort here** beyond formally stating the arithmetic complexity of each sub-conjecture, which is a cheap, nice lemma.

---

## 3. Strange, eerie and "cursed" phenomena (verified or sourced)

1. **27 takes 111 steps** and peaks at **9232** before collapsing (computed). Its glide (steps until it first drops below 27) is 96. 97 also peaks at 9232 (118 steps). 871 takes 178 steps with peak 190,996. 837,799 (the record below 10^6) takes 524 steps with peak ~2.97·10^9. 63,728,127 takes 949 steps with peak ~9.67·10^11 (all computed).
2. **Negative integers have three extra cycles**: {−1, −2}, {−5, −14, −7, −20, −10}, and an 18-element cycle starting at −17 (computed; cf. Matthews https://www.numbertheory.org/keith/markov_matrix.html). On ℤ, the conjecture "everything falls into 4 cycles" is the natural generalisation.
3. **5x+1 runs away**: the same heuristic that predicts Collatz convergence predicts divergence for 5x+1. The number 7 seems to escape (232 bits after 2000 steps, computed), while 13 and 17 sit in cycles (Matthews survey, http://www.numbertheory.org/pdfs/survey.pdf). Nobody can *prove* that 7 diverges under 5x+1 either. **The divergence half is unprovable with current tools even where divergence is obvious.**
4. **Undecidable cousins**: change the coefficients slightly and the problem can encode the halting problem (Conway, Kurtz–Simon). Collatz sits in a family whose general member is as hard as anything of its logical form.
5. **Paradoxical sequences**: Rozier–Terracol (https://arxiv.org/abs/2502.00948, Discrete Math. 2026) found 593 sequences for starting values 7–4614 whose multiplicative coefficient 3^q/2^j is below 1, yet the value returns to or exceeds the start. They found none up to 2.8·10^19. These "should" have descended and didn't, at least for a while.
6. **2-adic chaos**: on ℤ₂, T is literally the Bernoulli shift. Every conceivable behaviour happens, and the integers hide in a measure-zero set.
7. **Near-misses 2^L ≈ 3^K**: 2^8 = 256 vs 3^5 = 243, and 2^19 = 524,288 vs 3^12 = 531,441. Cycles would have to live near convergents of log₂3, and that is where Baker theory bites.
8. **Path-record peaks scale like n²** (Lagarias–Weiss prediction, confirmed up to 2^71 by Barina).
9. **Fractals**: the Julia-set picture of the holomorphic extension, and the self-similar fractal structure of the inverse tree.
10. **Bounded-but-unproven weakenings**: SAT solvers can prove some weakenings, but the mod-8 class versions remain stubbornly open (YAH).

---

## 4. Ranked: the 5 most promising Lean-attackable sub-targets

The ranking weighs feasibility in Lean 4/Mathlib, novelty (it is not already done or in progress on ccchallenge), and relevance to an eventual proof.

| # | Target | Why | Difficulty | Prior art to check first |
|---|---|---|---|---|
| **1** | **2-adic foundation:** T on `ℤ_[2]`, continuity, the parity-vector map Q as an isometric bijection (conjugacy to the shift), with the Terras mod-2ᵏ bijection as a corollary and Haar-measure preservation. | This is the backbone of the density, ergodic and cycle work. It is clean mathematics, and Mathlib already has `PadicInt`. It makes a reusable library for the whole attack. | Medium | ccchallenge `BernsteinLagarias1996` (ready to audit); lechmazur/terras_density_one |
| **2** | **Cycle-bound pipeline with a parametric verification bound:** from the Böhm–Sontacchi equation, prove that a nontrivial cycle has length ≥ f(X₀) (Eliahou-style), with X₀ = 2^71 as a hypothesis certified by Barina. Do the log₂3 continued-fraction and interval bounds with `norm_num`/`decide`. | This directly attacks the cycle half. Each inequality is concrete and checkable. Plugging in Barina should give length ≥ ~3.5·10^11 as a Lean theorem conditional on the verification. | Medium | ccchallenge `Eliahou1993`, `Hercher2023` (ready to audit), `BohmSontacchi1978` (formalised): **audit or extend, don't redo** |
| **3** | **Allouche/Korec: Col_min(N) < N^θ for almost all N (θ > log3/log4)**, built on the existing Terras formalisation. | No formalisation is listed. It is the natural next rung below Tao, and it uses the same parity-vector counting plus entropy and large-deviation estimates. | Medium-hard | lechmazur/terras_density_one |
| **4** | **Conway 1972 undecidability:** generalized Collatz maps simulate Minsky/register machines, so "reaches a power of 2 / reaches 1 from 2ᵏ" is undecidable. Stretch goal: Kurtz–Simon Π⁰₂-completeness. | Conway has no formalisation listed. Mathlib computability supports it. It gives the "why it's hard" meta-theorem a formal home, and it is a cool headline. | Medium-hard | ccchallenge `Conway1972` (wishlist), `KurtzSimon2007` (1 formalisation) |
| **5** | **Steiner no-1-cycles / Simons no-2-cycles, with the linear-forms-in-logs lower bound as an explicit named hypothesis.** Alternative: the Yolcu–Aaronson–Heule "rewriting termination ⇔ Collatz" equivalence plus kernel-checked weakening certificates. | Both pieces are well-defined, finite, and certificate-friendly. They extend the cycle story (#2) to the "m-cycle" framework that Hercher pushed to m ≥ 92. | Medium (assuming Baker) | ccchallenge Steiner entries (no formalisation listed); Knight 2026 high cycles is "being formalised"; YAH repo |

**Honourable mentions:** Lean statements of the arithmetic complexity of each sub-conjecture (no cycles is Π⁰₁, the full conjecture is Π⁰₂), plus the Π⁰₁ "independence ⇒ truth" lemma; Monks 2006 sufficiency of arithmetic progressions (being formalised); a human **audit of the Tao 2022 formalisation** (highest community value, lowest new-code cost).

**What NOT to do:** don't attempt a direct full proof in Lean, and don't trust "proofs" found online. ccchallenge lists hundreds of literature entries and a stream of 2026 AI-assisted preprints, and none settles the conjecture. Lean's kernel is the only judge we accept.

---

## 5. Core sources (quick list)
- Lagarias overview: https://arxiv.org/abs/2111.02635 · annotated bibliography: https://arxiv.org/abs/math/0309224 · Lagarias 3x+1 page: https://websites.umich.edu/lagarias/3x+1.html
- Tao: https://arxiv.org/abs/1909.03562
- Hercher: https://cs.uwaterloo.ca/journals/JIS/VOL26/Hercher/hercher5.html
- Barina: https://doi.org/10.1007/s11227-025-07337-0 · https://pcbarina.fit.vutbr.cz/
- Kurtz–Simon: http://people.cs.uchicago.edu/~simon/RES/collatz.pdf · Conway: https://gwern.net/doc/cs/computable/1972-conway.pdf
- YAH: https://arxiv.org/abs/2105.14697
- Bernstein–Lagarias: https://cr.yp.to/papers/3x1conjmap-19960215-retypeset20220326.pdf
- Krasikov–Lagarias: https://arxiv.org/abs/math/0205002 · Applegate–Lagarias: https://arxiv.org/abs/math/0103054
- Kontorovich–Lagarias: https://arxiv.org/abs/0910.1944
- Formalisation landscape: https://ccchallenge.org/ · https://ccchallenge.org/method · DeepMind formal-conjectures statement: https://github.com/google-deepmind/formal-conjectures/blob/main/FormalConjectures/Wikipedia/CollatzConjecture.lean · https://github.com/lechmazur/terras_density_one

*Caveat:* Steiner 1977 (Manitoba proceedings) and Chamberland 1996 were cited from bibliographic listings, not read in full. The Nashida 2026 preprints are AI-assisted and unreviewed. Roosendaal record values are as reported on his site.
