# Red-Team Report: Claimed Collatz Proofs, Their Exact Gaps, and the Sanity Filter

Angle: red-team. Prepared 2026-12-04 (America/Los_Angeles) for Alex Donahue's multi-front Collatz effort.
Companion file: `CHECKLIST.md` (pitfall checklist + sanity filter + Lean-specific checks).
Reproducible numerics: `sanity_filter.py` and its output `sanity_filter_output.txt`.
Raw material I downloaded and quoted from: `sources/` (Lagarias bibliography II, Tao's paper, Wikipedia source, Hercher corrigendum).

## 0. Read this first: what is and is not verified

- **Nothing here claims to prove or disprove Collatz.** The task was to collect claimed proofs, locate the exact error, and distill a filter.
- Every claim about a paper below is tagged with an **evidence level**:
  - **[P]** I read the primary text (paper/preprint/issue) and the gap is quoted from it or from the refuting note.
  - **[S]** Secondary: the gap is documented by a reputable survey or refereed/curated source I read, but I did not read the original paper.
  - **[C]** Community/informal assessment (blog, StackExchange, press). Weaker.
  - **[A]** Abstract-level only: I read only the abstract/landing page. I flag red-flag language but **do not assert the actual flaw**.
- Things I tried and could not read: Kurtz–Simon PDF (uchicago host returned 403), Conway 1972 itself, Lagarias 1985 Monthly paper, Yamada 1981 paper, Barina's project page (timed out). Where I rely on those I cite the secondary source I did read and say so.
- I did not invent any citation. Some web-search "synthesis" blurbs I saw were wrong (e.g. one said Tao showed almost all orbits reach 1; the paper says almost all reach *almost bounded values*). I only relied on text I fetched and read.

## 1. Executive summary

1. **Every documented failed proof reduces to a small number of repeating mistakes**: (a) assuming the thing to be proved (termination, or "the tree contains every integer"); (b) proving an "almost all"/density statement and treating it as "all"; (c) proving "every vertex has a predecessor" and calling it "every integer is reachable from 1"; (d) a sign/size case that silently fails (Bruckman); (e) an index slip in a long chain of equivalences (Cadogan); (f) heuristic/probabilistic steps promoted to theorems.
2. **The strongest, most-cited, correctly-scoped result is Tao (2019/2022): for any f→∞, Col_min(N) < f(N) for almost all N in logarithmic density.** It is *not* "almost all reach 1." Tao himself (Remark 1.4) says upgrading to a fixed bound C0 for almost all N is "likely to be almost as hard to settle as the full Collatz conjecture."
3. **Meta-results any valid proof must respect** (the sanity filter, expanded in CHECKLIST.md):
   - A proof must use something specific to (2, 3, +1). The same iteration with 5x+1 has the cycles 1, 13 and 17 and (heuristically) mostly divergent orbits (I recomputed this). With negative integers, 3x+1 has the cycles −1, −5, −17. A "proof" that would go through unchanged for these is wrong.
   - The *generalized* Collatz problem is undecidable (Conway 1972; Π⁰₂-complete by Kurtz–Simon 2007). So no argument can be a uniform theorem about all piecewise-affine maps of this form. This says **nothing** about whether the specific 3x+1 map is provable.
   - A proof must exclude **both** nontrivial cycles **and** divergent orbits. The usual probabilistic heuristic addresses divergence only.
   - Measure-theoretic or 2-adic ergodic arguments live on a space where ℕ has measure zero.
4. **New and very relevant to our Lean angle (July–Aug 2026):** an AI-assisted Lean "disproof" of Collatz (xrchz/CollatzLean) was accepted by the Lean kernel *and* an outdated external checker because it exploited a kernel soundness bug (lean4 issue #14576). It proved `False`, so it "proved" Collatz false and true alike. Fixed in Lean v4.32.2. Our own projects pin v4.33.1 (≥ fix). Lesson: a green `lake build` is not a proof; you also need statement review, `#print axioms`, a patched toolchain, and ideally a second kernel.
5. **An AI-generated "proof" wave exists.** Thaler (2025) self-reports >40 AI-written Collatz papers, including one asserting a complete resolution that experts found incorrect. Treat any machine-written Collatz argument as guilty until independently reproduced.

## 2. Case files: claimed proofs and their exact errors

### 2.1 Gerhard Opfer, Univ. Hamburg, "An analytic approach to the Collatz 3n+1 problem" (May 2011) [P]

- **Claim:** Using Berg–Meinardus (1994/95) functional equations on holomorphic functions on the unit disk, Opfer claimed the solution space K equals the known 2-dim space Δ₂, which would give Collatz.
- **Outcome:** Preprint hbam 2011-09 now carries an author's note (17 June 2011): the reasoning on p. 11 "The set of all vertices (2n, l) in all levels will contain all even numbers 2n ≥ 6 exactly once" "has turned out to be incomplete. Thus, the statement 'that the Collatz conjecture is true' has to be withdrawn, at least temporarily." Source: preprint.math.uni-hamburg.de/public/papers/hbam/hbam2011-09.pdf
- **Exact gap (Benne de Weger, "Comments on Opfer's alleged proof of the 3n+1 Conjecture", v0.2, 9 June 2011):**
  - The 3n+1 conjecture ⇔ the 3n+1 graph is weakly connected. The "annihilation graph" components correspond one-to-one to components of the 3n+1 graph, so it suffices (and is necessary) to show the annihilation graph has *one* component.
  - Opfer's argument (pp. 10–11) shows every vertex has at least one predecessor. de Weger: this "albeit being correct on its own, however is completely consistent with the possibility that the annihilation graph has more connected components."
  - The "crucial assumption" in Thm 4.12 (some value in the 2ℓ column falls below the start value 2ℓ₀) and the p. 11 "contains all even numbers exactly once" are not proven when read as "all in the one known component."
  - Brent Yorgey ("The Math Less Traveled", 4 June 2011) gave the same diagnosis in plain terms: the whole argument rests on a tree containing every natural number, which is "stated but not proven", and proving it is "no easier than proving the Collatz conjecture itself." [C]
  - Der Spiegel (15 June 2011) reports Opfer confirmed to them the proof was not watertight; Parabola editorial also records the withdrawal.
- **Pitfall tags:** P2 (unjustified induction on the inverse tree), P3 (predecessor existence vs. connectivity), P14 (reduction to an equivalent open statement).

### 2.2 Paul S. Bruckman, "A proof of the Collatz conjecture", Int. J. Math. Educ. Sci. Technol. 39(3) (2008) 403–407 [S, from Lagarias]

- **Outcome:** An erratum (39(4), 567) pointed out the gap and withdrew the proof. In Dec 2019 the journal formally **retracted** the note, stating it "contained results that could not be relied upon" (Taylor & Francis retraction notice, doi 10.1080/0020739X.2019.1703070) [P for the retraction notice].
- **Exact gap (Lagarias, "3x+1 Problem: An Annotated Bibliography II", item 19):** with N₀ the start value, N_k the k-th odd iterate, E_k the number of halvings, one has 2^{E_k}N_k − 3^k N₀ = S_k, and N₀ = A_k + T_k 2^{E_k}, N_k = B_k + T_k 3^k, where T_k may be positive or negative. Bruckman argued a *minimal counterexample* must satisfy 2^{E_k} < 3^k for all k (hence diverge). The justification supposes 2^{E_k} > 3^k and asserts the contradiction N_k < N₀. But "N_k ≥ N₀ may hold if T_k is sufficiently negative, and in fact for every starting value n₀ ≥ 1 the values T_k → −∞ as k → ∞."
- **Diagnostic one-liner from Lagarias:** "The author's argument as given would prove the cycle starting at 1 does not exist." This is a perfect sanity test: if your minimal-counterexample argument also kills the trivial cycle, it is wrong.
- **Pitfall tags:** P6 (hidden sign/size case in a minimal-counterexample argument), S4 (must not exclude the trivial cycle).

### 2.3 Charles C. Cadogan, "A Solution to the 3x+1 Problem", Caribbean J. Math. Comput. Sci. 13 (2006) 1–11 [S, from Lagarias]

- **Exact gap (Lagarias II, item 22):** on the line before equation (2.6) the expression 1 + 2t_{i,j} ∼ 1 + 3n_{i+1,j} "should instead read 1 + 2t_{i,j} ∼ 1 + 3n_{i,j}", as in (2.5). So instead of t_{i,j} ∼ t_{i+1,j} ∼ t_{i+2,j}, "one only obtains t_{i,j} ∼ t_{i+1,j}". This breaks Theorem 2.15, hence the induction step in Lemma 3.1, hence the main Theorem 3.3.
- Context: Cadogan's earlier paper (2000) proves only a *conditional* result: his conjecture 9n+4 ∼ 3n+1 (trajectories coalesce) would imply Collatz. A conditional reduction is legitimate; the 2006 paper's attempt to remove the condition is where the slip occurs.
- **Pitfall tags:** P8 (index/typo in a long chain), P9 (induction whose step silently needs the unproven stronger relation).

### 2.4 Yamada (1981) [S, weak]

- Lagarias II states at the outset: "The proofs claimed in Yamada (1981), Cadogan (2006) and Bruckman (2008) are incomplete." I could not obtain Yamada's paper or a gap description and **do not assert the specific gap**. Include only as a documented-incomplete claim.

### 2.5 Robert H. Nichols, "A Collatz Conjecture Proof", arXiv:2112.07361 (Dec 2021) [A + C]

- Abstract: recasts the map with the ruler function, builds a "complete acyclic (except for the trivial cycle) Collatz tree in odds not divisible by 3", and "construct[s] a complete Collatz tree with the axiom of choice."
- Status: still a preprint on arXiv (not withdrawn). Not accepted by experts as far as I could find; no published refutation by a named expert located.
- Community assessment (math.stackexchange 4369466, accepted answer by "Collag3n", score 9): the construction is a re-arrangement producing "another (Collatz) tree which has the same pitfalls as the classical tree: It fails to show the presence of all natural numbers in the tree..., it fails to show there are no cycles (several trees), it fails to show there are no infinite sequences." [C]
- Red flag worth recording: invoking the **axiom of choice** to "construct" a tree is odd for an arithmetical statement where the forward map is a fixed deterministic function. Not an error by itself, but a signal that the object being "constructed" was not pinned down.
- **Pitfall tags:** P2, P3, P7, P16.

### 2.6 Mirkowska & Salwicki, "Collatz conjecture becomes theorem", arXiv:2310.13035 (Oct 2023) [A for original; P for critique]

- Claim: Collatz termination is a theorem of their "algorithmic theory of natural numbers" via a calculus of programs; they add that Collatz "cannot be proved in any elementary number theory" because it "can be falsified in non-standard models of such theories."
- **Critique (Lafontaine & Cheong, "A Note on Circular Reasoning in a Claimed Proof of the Collatz Conjecture", Zenodo, 11 Sep 2026; unreviewed preprint)** [P for that note, treat as a claim by two authors I cannot vet]: (i) Lemma 4.1 concludes "Hence no infinite computation exists" from the graph consisting of standard odd naturals; but "an infinite sequence may consist entirely of standard natural numbers" and an acyclic digraph can have an infinite path. (ii) The authors then introduce, for every r, an iteration count i(r) with T^{i(r)}(r) = 1, which "is an equivalent formulation of the Collatz conjecture itself": universal existence of i(r) ⇔ universal Collatz termination. So the recursive-family construction assumes the result.
- Another look: Hans-Dieter Hiep, "Can the Collatz conjecture be proven, or not?" (dr. heap, 1 Nov 2023, rev. 3 Apr 2025) reviews the preprint and explains why standard vs non-standard interpretations of the loop program matter. I read parts only. [C]
- **Pitfall tags:** P1 (circularity), P10 (standard vs non-standard / infinite path of standard numbers).

### 2.7 AI-assisted "proofs" and a Lean "disproof" (2025–2026)

**(a) Mario H. Thaler, "Proofing Collatz with AI: A Retrospective on an Experimental Publication Process" (Zenodo 17232248, 30 Sep 2025)** [P, self-reported]
- Over forty AI-generated Collatz papers published with minimal human editing. Includes "A Universal Drift Invariant and the Resolution of the Collatz Conjecture" (Aug 2025) where the AI "declared that the Collatz problem was resolved"; "on inspection by experts" it "turned out to be incorrect." The author concludes the AI "generate[s] mathematical narratives" that "can appear persuasive without being rigorous." The *specific* error in the "drift invariant" paper is not stated in this retrospective. I do not assert one.

**(b) xrchz/CollatzLean "disproof" (25 July 2026) and Lean kernel bug #14576** [P for the issue and postmortem]
- Repo by Ramana Kumar (xrchz) published a `sorry`-free, AI-assisted Lean proof that some integer's Collatz orbit diverges, i.e. a disproof (witness-free per math.observer's description of the README).
- Kiran Gopinathan, while reviewing it, reduced it to a small proof of `False` and filed leanprover/lean4 issue #14576 on 2026-07-28: "Kernel accepts wrong-structure projections, allowing an axiom-free proof of False." The reported repro adds declarations via metaprogramming straight to the kernel (`addDecl`), yet `#print axioms boom` reports no axioms.
- Leonardo de Moura's postmortem (1 Aug 2026): "It is not a valid proof because it exploits a bug in the kernel's handling of nested inductive types"; phantom parameters of a nested occurrence vanish from the generated auxiliary type and escape type checking. Reachable only through metaprogramming; "an implementation bug, not a hole in Lean's meta-theory." Fix #14577 was pushed one hour after the report; hardening in #14582. Fixed in **v4.32.2** (leanbugs.com lean-0001; also in v4.33.0+).
- Independent checker `nanoda` *also* accepted the original Collatz repo, via a **separate** nanoda bug (it did not verify the structure name in a projection node; that was fixed a week before). `lean4lean` shares the kernel bug. Release notes (via gocheckyourself.org, a secondary summary) say it "can be exploited even when using comparator." The postmortem: independent kernels still help, "but users who rely on it need current versions of both."
- Minor inconsistency across sources: an oss-security post summarized by gocheckyourself.org lists affected versions as up to 4.31.0, while leanbugs.com reproduces the bug on v4.32.1 and says fixed in v4.32.2. Use the Lean release notes/postmortem (fixed in 4.32.2) as authoritative and re-check yourself.
- Why this is a red-team case: the artifact *looked* like a machine-checked result and the headline conclusion (Collatz false) conflicts with 2^71 of computation. The flag was never the Lean log; it was an "existence without witness" claim contradicting massive evidence, plus an unvetted trust base.
- **Pitfall tags:** L1–L6 in CHECKLIST.md, P18 (appeal to "Lean says so").

### 2.8 viXra and similar archives [A, not evaluated]

viXra hosts many claimed proofs; none are refereed and viXra itself notes admin policy on repetition and AI-assisted papers. Examples I looked at the landing pages of (no judgment on the actual argument; I did not read the PDFs):
- vixra:2508.0161, Jim Rock, "A Proof of the Collatz Conjecture": the abstract says a "binary series" with mathematical induction and "geometric series that sum to one (100%)" shows "all natural numbers satisfy" the conjecture and "eliminates the need to test every integer." That language is the signature of **P4 (density 1 vs. all)** and **P9 (induction misuse)**. Red flag only; I did not verify the body.
- vixra:2305.0153, Henok Tadesse, "Proof of the Collatz Conjecture": abstract-only; no inference. Revised as recently as 25 Jan 2026 (v4).
- Quanta (Dec 2019) put the general situation bluntly: "The internet is awash in unfounded amateur proofs that claim to have resolved the problem one way or the other."

## 3. Legitimate results that get misquoted (use exact statements)

| Result | Exact scope | Typical misquote |
|---|---|---|
| Terras (1976), Everett (1977) | Almost all n (natural density) have finite stopping time (some iterate < n). | "Almost all numbers reach 1." |
| Korec (1994) | For any θ > log3/log4 ≈ 0.7924, Col_min(N) ≤ N^θ for almost all N (natural density). | Same. |
| Krasikov–Lagarias (2003) | #{N ≤ x : Col_min(N)=1} ≫ x^0.84 for large x. | "A positive proportion reaches 1." (Not shown.) |
| **Tao (2019; Forum Math Pi 10 (2022) e12; arXiv:1909.03562, last revised v7, 16 Jul 2026)** | For any f(N)→∞, Col_min(N) < f(N) for almost all N in **logarithmic** density. | "Tao proved 99% of numbers reach 1" or "Collatz is true for almost all numbers." |
| Computation (Barina 2025, per Wikipedia citing J. Supercomput. 81(7):810) | Verified for all starting values up to 2^71 ≈ 2.36×10^21. (Tao's paper cites 2^68.) | "Verified, therefore true." Wikipedia itself warns of Pólya and Mertens counterexamples beyond large computations. |
| Cycle constraints | Steiner (1977): no nontrivial 1-cycle; Simons (2005): no 2-cycle; Simons–de Weger (2005): no m-cycle for m ≤ 68; Hercher (J. Integer Seq. 26 (2023) art. 23.3.5): none for m ≤ 91, i.e. a nontrivial cycle has ≥ 92 local minima. Eliahou (1993): cycle lengths restricted using the continued fraction of ln3/ln2. | "No cycles exist." (Only constraints.) |

Notes:
- Tao's own Remark 1.4: if for some C0 there were an orbit that never drops below C0 (infinitely many periodic orbits, or one unbounded orbit), probabilistic heuristics suggest a positive-density set of N would eventually merge into it. So "almost all orbits bounded by an absolute constant" is "almost as hard as the full Collatz conjecture." His method also cannot get to a full proof; Quanta (Hartnett, 11 Dec 2019) paraphrases that the sample "skews" as orbits near 1.
- Even refereed, published work gets repaired: Hercher's paper has a 2026 corrigendum fixing an error in the derivation of inequalities in the proof of Theorem 21 (found by Xinjun Wang); the conclusion m ≥ 92 reportedly stands (I read the corrigendum text; the repair argument is self-contained but I did not independently verify it). This is a data point for **formalizing** such results rather than trusting them.

## 4. Meta-results: the sanity filter's theoretical basis

### 4.1 Undecidability of generalizations (Conway; Kurtz–Simon) [S]
- Conway (1972, "Unpredictable iterations"): for generalized Collatz functions g(n)=a_i n + b_i on n ≡ i (mod P), the question "given g and n, does the orbit reach 1?" is undecidable (he encodes Minsky machines / the halting problem, with multiplicative functions, all b_i = 0).
- Kurtz–Simon (2007, TAMC; LNCS 4484, pp. 542–553): the universally quantified version ("does g reach 1 from every n?") is **Π⁰₂-complete**. Lagarias's bibliography notes it is a conference paper without detailed proofs. Ben-Amram (2015) shows the hardness persists with modulus fixed at 6480 (as reported on Wikipedia).
- Lehtonen (2008, TCS 407): undecidable variants using maps of the form 3x+t with t∈[−9,9] chosen by *recursive* sets, and a bijective Collatz-type map for which "is n in a finite cycle?" is undecidable (Lagarias II item 57).
- **What this does and doesn't imply.** It implies no proof technique can be a general theorem about all such maps. It does **not** imply the specific 3x+1 map is independent of ZFC/PA or undecidable (that is an open meta-question; BusyBeaver-wiki and Wikipedia are explicit that the results apply to broader families). Any claim "Collatz is undecidable because of Conway" or "Conway proves it can't be proved" is a non sequitur (P19). Conversely, a valid proof must exploit arithmetic that the undecidable family lacks.
- Corollary for the filter: a proof strategy that never uses special features of the numbers 2 and 3 (e.g., that ln3/ln2 is irrational, that 3 < 4) and works for an arbitrary class containing Conway-type functions is invalid.

### 4.2 The same iteration with a different constant: 5x+1 and friends [S + recomputed]
- Lagarias II (item 115, Volkov 2006) records that for 5x+1 "most trajectories are expected to diverge" and that the number of n ≤ x reaching 1 appears to grow like x^α with α ≈ 0.68. Item 82 (Ohira–Yamashita, the related "p-Collatz" family f_p(x) = (px + p − 2)/2 on odd x, a different map from px+1) likewise notes that for p ≥ 5 "most trajectories of the map f_p are expected to be divergent." Kontorovich–Lagarias, "Stochastic models for the 3x+1 and 5x+1 problems" (arXiv:0910.1944), builds comparison stochastic models.
- **My recomputation** (`sanity_filter_output.txt`): for 5x+1 on 1 ≤ n ≤ 2000, orbits fall into at least three cycles: (1,6,3,16,8,4,2) [length 7], (13,66,33,166,83,416,208,104,52,26) [length 10], (17,86,43,216,108,54,27,136,68,34) [length 10]; and 1743 of 2000 starts exceed 10^40 within 5000 steps (runaway *candidates*, a numerical observation, not a proof of divergence).
- Heuristic drift per odd step, log a − 2 log 2: −0.288 for a=3, +0.223 for a=5, +0.560 for a=7. The probabilistic heuristic for 3x+1 depends on that negative number.
- **Filter:** a proof must visibly use "3" (not "any odd a"), or it would prove things false for 5x+1 (multiple cycles; expected divergence).

### 4.3 Negative integers and other domains where cycles exist [S + recomputed]
- On ℤ, 3x+1 has cycles (−1,−2), (−5,−14,−7,−20,−10), and an 18-term cycle through −17 besides the positive (1,4,2) (and the fixed point 0). Recomputed for 1 ≤ |n| ≤ 20000: every orbit fell into exactly these four, none escaped 10^60 (still not a proof). 3x−1 on ℕ (equivalent to 3x+1 on negatives) shows (1,2), (5,14,7,20,10), and the 17-cycle likewise.
- Lagarias, II item 44 (Kohl 2008): the almost-contracting property of the 3x+1 map on ℤ "is equivalent to establishing that its iteration on ℤ has only finitely many cycles and no divergent trajectories", and for surjective-nonInjective RCWA maps, a permutation certifying the property cannot itself be RCWA. That blocks naive "conjugate to something monotone" strategies.
- **Filter:** an argument for positives must use positivity or a well-ordering argument on ℕ in an essential way (or else explain why it is not refuted by −1, −5, −17).

### 4.4 2-adic and rational extensions [S + recomputed]
- The shortcut map T extends to ℤ₂, is continuous, measure-preserving and ergodic (Lagarias 1985, as summarized on Wikipedia). The parity-vector map Q is a 2-adic isometry (Bernstein–Lagarias 1996, "The 3x+1 conjugacy map", Canad. J. Math. 48). Equivalent form of the conjecture: Q(ℤ⁺) ⊂ ⅓ℤ.
- Rational cycles exist on ℤ₍₂₎: Lagarias (1990): every periodic parity sequence is generated by exactly one rational; e.g. 151/47 → 250/47 → 125/47 → 211/47 → 340/47 → 170/47 → 85/47 → 151/47 (I verified with exact fractions). The Periodicity Conjecture says every rational with odd denominator is eventually periodic.
- **Pitfall:** ℕ is countable, hence measure zero in ℤ₂; ergodic/Lebesgue statements ("almost every 2-adic integer has ...") say nothing about any particular integer. Also positives with 3 | denominator behave differently.
- **Filter:** a claim proved on ℤ₂ or ℚ₍₂₎ must say how it descends to ℤ⁺, and must be consistent with those rational cycles.

### 4.5 Heuristics do not prove, and do not address cycles
- Wikipedia's summary of Lagarias's heuristic: the average odd step multiplies by 3/4, "which is not evidence against other cycles, only against divergence," and it "assumes that Hailstone sequences are assembled from uncorrelated probabilistic events." Lagarias–Weiss (1992) and Kontorovich–Lagarias give rigorous models of *models*, not of the map.

## 5. Implications for our Lean/formalization effort

1. **Pin and record the toolchain.** Our projects use `leanprover/lean4:v4.33.1` (checked in `angles/cycles` and `angles/variants`); that is after the #14576 fix (v4.32.2). Box also has v4.35.0. Record the toolchain version beside every result.
2. **Never accept a "closed" claim from `lake build` alone.** Require: (i) `#print axioms` showing only `propext`, `Classical.choice`, `Quot.sound` (or fewer); (ii) no `sorry`/`native_decide` unless intended and documented; (iii) human reading of the *statement*; (iv) re-check with an independent kernel (e.g. current `nanoda`/lean4lean, with the caveat that lean4lean shared the 2026 bug) if a result is headline-level; (v) rerun on a newer toolchain.
3. **Statement fidelity traps specific to Collatz in Lean:** `Nat` division/mod junk values; n = 0 (0 → 0 never reaches 1, so the statement must assume n > 0); using `n ≤ 1`/`n < 2` vs `= 1`; defining the accelerated map and forgetting the oddness domain; proving a lemma about a *different but similar* function than the one in the headline theorem.
4. **Make every key lemma generic in (a,b)** and see where the proof needs a = 3. If it typechecks for a = 5, it is false-in-spirit or the Lean statement is vacuous (see CHECKLIST S1/L5).
5. **Claim hygiene in our own repo/whitepaper:** label each result *proved in Lean / proved on paper only / computationally verified up to N / heuristic / conjectural*. Do not write "we solved Collatz" anywhere unless the final Lean theorem is the unrestricted `∀ n > 0, ∃ k, collatz^[k] n = 1` and passes the checks above.
6. The red team applied to disproofs too: a counterexample claim must come with an explicit witness (a cycle is finitely checkable; a divergent orbit is not). A "witness-free" disproof that contradicts 2^71 of computation deserves immediate suspicion (that is exactly the xrchz case).

## 6. Limits of this report

- The viXra/arXiv universe of claimed proofs is huge; I documented the cases where a reliable source gave the error, not an exhaustive census.
- I did not read the bodies of Nichols, Rock or Tadesse. Their flaws are not asserted.
- Kurtz–Simon, Conway 1972, Lagarias 1985, Yamada, Eliahou, Steiner and Simons are cited through survey/secondary text I did read; I have not re-derived those results.
- Numerical results in `sanity_filter.py` are empirical illustrations (small ranges, finite step caps), not proofs.

## 7. Sources (all fetched or read in this session unless marked)

- Opfer preprint with author's withdrawal note: https://preprint.math.uni-hamburg.de/public/papers/hbam/hbam2011-09.pdf
- de Weger, "Comments on Opfer's alleged proof of the 3n+1 Conjecture" (v0.2, 9 Jun 2011): https://math.deweger.net/reports/[2011]Opfer.pdf
- Yorgey, "The Collatz conjecture is safe (for now)" (4 Jun 2011): https://mathlesstraveled.com/2011/06/04/the-collatz-conjecture-is-safe-for-now/
- Der Spiegel (15 Jun 2011): https://www.spiegel.de/wissenschaft/mensch/zahlenraetsel-mathematiker-zweifeln-am-beweis-der-collatz-vermutung-a-768289.html
- Parabola editorial: https://www.parabola.unsw.edu.au/sites/default/files/2024-04/vol47_no2_e.pdf
- Lagarias, "The 3x+1 Problem: An Annotated Bibliography, II (2000–2009)": https://arxiv.org/abs/math/0608208 (local copy `sources/lagarias2.txt`; items 19, 22, 44, 52, 57, 58, 115)
- Bruckman retraction notice: https://www.tandfonline.com/doi/full/10.1080/0020739X.2019.1703070
- Nichols: https://arxiv.org/abs/2112.07361 ; MSE: https://math.stackexchange.com/questions/4369466/status-of-the-nichols-claim-to-proof-of-the-collatz-conjecture
- Mirkowska–Salwicki: https://arxiv.org/abs/2310.13035 ; Lafontaine–Cheong: https://doi.org/10.5281/zenodo.22699324 ; Hiep review: https://www.drheap.org/articles/2023/can-the-collatz-conjecture-be-proven-or-not/
- Thaler: https://doi.org/10.5281/zenodo.17232248
- Lean bug: https://github.com/leanprover/lean4/issues/14576 ; postmortem https://leodemoura.github.io/blog/2026-8-1-postmortem-for-kernel-soundness-bug-14576/ ; https://leanbugs.com/bugs/lean-0001/ ; secondary summaries https://math.observer/breakthroughs/collatz-lean-disproof-withdrawn-2026/ and https://gocheckyourself.org/data/files/lean-verified/chapters/04-kernel-bugs-and-second-checkers.md ; repo https://github.com/xrchz/CollatzLean (landing page only)
- Tao: https://arxiv.org/abs/1909.03562 (local `sources/tao.txt`); Quanta: https://www.quantamagazine.org/mathematician-proves-huge-result-on-dangerous-problem-20191211/
- Kontorovich–Lagarias: https://arxiv.org/abs/0910.1944 (abstract only)
- Wikipedia "Collatz conjecture" wikitext (local `sources/wiki_collatz.txt`; used for Barina 2^71, cycle bounds, ℤ cycles, 2-adic section, undecidability section)
- Hercher paper and corrigendum: https://cs.uwaterloo.ca/journals/JIS/VOL26/Hercher/hercher5.html ; https://cs.uwaterloo.ca/journals/JIS/VOL26/Hercher/corrigendum.pdf
- BusyBeaverWiki, Generalized Collatz Function: https://wiki.bbchallenge.org/wiki/Generalized_Collatz_Function
- viXra landing pages: https://vixra.org/abs/2508.0161 , https://vixra.org/abs/2305.0153
