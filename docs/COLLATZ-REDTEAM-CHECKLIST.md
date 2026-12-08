# Collatz Red-Team Checklist (pitfalls + sanity filter + Lean checks)

Use on **any** candidate proof or disproof: ours, an AI's, an arXiv/viXra paper. Details and sources for every item are in `REPORT.md` (section numbers in brackets). Empirical numbers come from `sanity_filter.py` / `sanity_filter_output.txt`.

**Rule of thumb:** the claim must survive Part A (no known pitfall), Part B (sanity filter: it must not "prove" known-false or known-cycling things), and Part C (if Lean is involved, trust base + statement fidelity). Failing any one is disqualifying until explained.

---

## Part 0. 5-minute triage (answer before reading further)

| # | Question | Disqualifying answer |
|---|---|---|
| T1 | What exactly is the final statement? Is it `∀ n ≥ 1, ∃ k, T^k(n) = 1` (or "no nontrivial cycle AND no divergence")? | It is about "almost all," a density, a model, ℤ₂, or a *different* map. |
| T2 | Where does the proof use that the multiplier is **3** (not 5) and the offset is **+1**? | Nowhere / "any odd a works." |
| T3 | Where does it use that n is **positive**? | Nowhere. Then it contradicts the cycles −1, −5, −17. |
| T4 | Does it handle **cycles** and **divergence** separately and explicitly? | Only one of them, or "by contradiction, the orbit must go down." |
| T5 | Does any step assume the orbit terminates, or that every integer lies in a tree/graph built from 1? | Yes (circularity / unproved coverage). |
| T6 | Is there a probabilistic or "typical" step whose conclusion is used as "all"? | Yes. |
| T7 | Would it also kill the trivial cycle 1→4→2→1? | Yes (Bruckman test). |
| T8 | If machine-checked: toolchain version, `#print axioms`, statement read by a human? | Unknown/unchecked. |

---

## Part A. Pitfall checklist (P1–P20)

Each entry: **mistake**, **red-flag phrasing**, **test**, **example**.

**P1. Circular reasoning / assuming termination.**
Red flag: "let i(r) be the number of steps to reach 1" before termination is known; "no infinite computation exists because ...".
Test: delete the conjecture as a hypothesis; does every object in the proof still exist? 
Example: Mirkowska–Salwicki, per Lafontaine–Cheong: ∀r ∃i(r) is the conjecture [§2.6].

**P2. Unjustified induction on the inverse (Collatz) tree.**
Red flag: "the tree contains every natural number because we can always go up", "complete tree", "by induction on level".
Test: give a *constructive* proof that an arbitrary n, e.g. n = 837799 or a hypothetical counterexample, appears at some finite level. If that proof is "n eventually reaches 1" you are circular.
Example: Opfer 2011 (de Weger, Yorgey); Nichols 2021 (MSE answer) [§2.1, §2.5].

**P3. "Every vertex has a predecessor" ≠ "every integer is reachable from 1" (connectivity).**
The Collatz conjecture ⇔ the 3n+1 graph is weakly connected. Existence of predecessors is perfectly consistent with extra components (a second tree, a cycle, a divergent branch).
Test: construct a toy graph with the property you proved but with a second component.
Example: Opfer (de Weger: "completely consistent with the possibility that the annihilation graph has more connected components") [§2.1].

**P4. "Almost all" ≠ "all"; and density 1 ≠ proof of existence for a given n.**
Red flag: "geometric series sum to 100%", "99%", "measure one", "density 1 of the integers".
Test: is the exceptional set shown *empty*? Remember: a single exceptional orbit (a cycle or a divergent one) is exactly what the conjecture forbids and is invisible to density.
Also: **know which density** (natural vs logarithmic) and **what is proved**: Tao proves Col_min(N) < f(N) for almost all N, *not* "reaches 1". [§3]

**P5. Probabilistic heuristic → deterministic claim.**
Red flag: "on average", "by the law of large numbers", "random-like", independence of parity bits assumed.
Test: identify the independence assumption and exhibit a deterministic orbit where it fails (e.g. n = 2^k − 1 has k consecutive odd steps; stopping time ≥ k, see sanity output). Also: the heuristic (E[ln step] = ln(3/4) < 0) speaks to divergence only, not cycles [§4.5].

**P6. Minimal-counterexample argument with a hidden sign/size case.**
Red flag: a free integer parameter (like T_k) that "may be positive or negative" but only one sign is treated.
Test: **does the argument also exclude the trivial cycle at 1?** If yes, it is wrong. Also run it on the negative cycles and 5x+1.
Example: Bruckman 2008: T_k → −∞ so N_k ≥ N₀ can happen; Lagarias: the argument "would prove the cycle starting at 1 does not exist" [§2.2].

**P7. Treating cycles and divergence as one failure mode.**
Test: list two separate lemmas, (L-cyc) no nontrivial cycle, (L-div) every orbit bounded (or reaches a bounded set). Equivalent formulations are fine (Kohl: "almost contracting" ⇔ finitely many cycles and no divergent trajectories on ℤ) but both parts must be proved.
Note: cycle exclusion needs Diophantine/transcendence-type input (Steiner, Eliahou, Simons–de Weger, Hercher, Baker-type bounds). A purely dynamical "drift" argument cannot see cycles [§3, §4.3, §4.5].

**P8. Index or sign slip in a long chain of equivalences.**
Red flag: a chain "a ∼ b ∼ c" derived from a relation that, rewritten carefully, only gives "a ∼ b".
Test: re-derive every displayed equation symbolically; mechanize with Lean/CAS.
Example: Cadogan 2006, eq. (2.5)→(2.6) [§2.3].

**P9. Induction misuse.**
(a) Strong induction on n fails because T(n) > n for odd n. (b) Induction on stopping time or level presupposes it is finite. (c) "Prove for a finite set of residue classes, then induct" proves nothing because no finite modulus controls stopping time (n = 2^k − 1: stopping time ≥ k for every k).
Test: state the induction hypothesis and verify the step handles n whose image is larger than n.

**P10. Standard vs non-standard models; infinite paths among standard numbers.**
"Every node is a standard natural number and the graph is acyclic" does **not** imply no infinite path (e.g. 1,3,5,7,...). Conversely, claims that "Collatz fails in some non-standard model, so it is unprovable" do not follow without a proof that PA (or ZFC) fails to prove it.
Example: Lafontaine–Cheong critique of Mirkowska–Salwicki, Lemma 4.1 [§2.6].

**P11. 2-adic / ergodic / measure arguments.**
ℕ is countable, hence measure zero in ℤ₂. "Almost every 2-adic integer ..." says nothing about a given integer. Also ℤ₂ contains rational cycles (e.g. 151/47 → ... → 151/47) so extension to ℤ₂ or ℚ₍₂₎ brings genuine cycles that the positive-integer conjecture must avoid via positivity or integrality [§4.4].
Test: show exactly how the ℤ₂ statement descends to ℤ⁺ (equivalent form: Q(ℤ⁺) ⊂ ⅓ℤ).

**P12. The argument is blind to 3 vs 5, or to the sign of n.** See sanity filter B1–B3; this is the most useful single test.

**P13. Extrapolating from computation.**
Verification up to ≈ 2^71 (Barina 2025) and cycle-length bounds (m ≥ 92 local minima; Hercher) do not bound the first counterexample. Pólya/Mertens are the standard warnings. Never write "numerically proven".

**P14. Reduction to an equivalent open statement, mistaken for progress.**
Test: prove the reverse implication of your "key lemma". If it is equivalent to Collatz (e.g. "every integer appears in the tree", "D_n > 0 for all n", "the graph is weakly connected"), you have reformulated, not solved. Reformulations are fine, but label them [§2.1, Yorgey].

**P15. Invariant/monovariant asserted, not constructed.**
Red flag: "universal drift invariant", "potential function exists", "Lyapunov function".
Test: give it explicitly and run it against (i) 5x+1, (ii) negative integers, (iii) the 18-term cycle through −17. Orbits are far from monotone (27 climbs to 9232 before descending), so n and log n are not Lyapunov functions; check any proposed function numerically on 10^6 starts first. Source of the red flag: Thaler's AI-paper retrospective [§2.7a].

**P16. Non-constructive devices for an arithmetical statement (axiom of choice, "choose a tree", "assume a minimal counterexample exists" with no extremal principle).**
The forward map is deterministic; a canonical object exists, so "construct with AC" signals the object was never pinned down. Not an error alone; a red flag. Example: Nichols abstract [§2.5].

**P17. Moving the goalposts across the statement.**
Proving the result for the accelerated map, the Syracuse map, the modified Terras map, or a restricted domain (odds not divisible by 3) and quoting it for the standard map without proving equivalence of the stopping behavior.
Test: write the dictionary between the maps and prove it (a Lean lemma if possible).

**P18. Appeal to "Lean/Coq/Isabelle checked it".**
A checker certifies *this statement* given a sound trust base. See Part C.

**P19. Misusing the undecidability results.**
Conway (1972) and Kurtz–Simon (2007, Π⁰₂-complete) concern *families*. They do **not** show the single map x↦(x/2 | 3x+1) is undecidable/unprovable, and "Conway says it can't be proved" is a non sequitur. Conversely the results are a real constraint on method (Part B6) [§4.1].

**P20. Misquoting the literature (inside the paper under review).**
Typical: "Tao proved almost all numbers reach 1"; "Terras showed Collatz holds for almost all n"; "Korec proved a positive proportion converge to 1". Check each citation against the exact statements in REPORT §3. A paper that misstates a theorem it relies on has a gap.

---

## Part B. Sanity filter: facts a valid proof must respect

Treat each as a **must-not-contradict** test. Failing = the argument proves something false, or is not specific enough.

**B1. 5x+1 test.** The same dynamics with x ↦ x/2 or 5x+1 has cycles (1,6,3,16,8,4,2), (13,66,33,166,83,416,208,104,52,26), (17,86,43,216,108,54,27,136,68,34) (recomputed) and heuristically mostly divergent orbits (1743/2000 starts exceed 10^40 in 5000 steps; Lagarias II item 115, Volkov: most trajectories expected to diverge). Replace 3→5 in your proof. Which line stops working? If none, reject. Same for 7x+1 (drift log 7 − 2 log 2 = +0.56).

**B2. Negatives test.** On ℤ, 3x+1 has cycles (−1,−2), (−5,−14,−7,−20,−10), and the 18-term cycle through −17 (and 0 fixed). Equivalently 3x−1 on ℕ has (1,2), (5,14,7,20,10), the 17-cycle. A proof must use positivity (or a well-ordering of ℕ) essentially. If it is stated only through algebra of the map on ℤ, ℚ or ℤ₂ it contradicts these cycles.

**B3. Positive-integer Collatz variants with different offsets.** For T_d (x ↦ x/2 | (3x+d)/2) with gcd(d,3)=1, nontrivial integer cycles exist for other d, e.g. T_47 has the cycle 151→250→125→211→340→170→85→151 (numerators of the rational cycle at 151/47; verified). A proof must clearly depend on d = 1.

**B4. Trivial cycle test.** The argument must not exclude 1→4→2→1 (Bruckman failure). Run the argument on n = 1 symbolically.

**B5. Two-part obligation.** It must give (L-cyc) and (L-div) as separate proven statements (P7), consistent with the known cycle constraints: no nontrivial 1-cycle (Steiner 1977), no 2-cycle (Simons 2005), none with ≤ 91 local minima (Hercher 2023), cycle length strongly restricted (Eliahou 1993). A "counterexample cycle" claim must satisfy these constraints, and one with e.g. 3 local minima is already ruled out.

**B6. Must not be a uniform theorem about generalized Collatz maps.** Termination of "g(n)=a_i n + b_i on n ≡ i mod P" is undecidable (Conway; Kurtz–Simon, Π⁰₂-complete, even for modulus 6480 per Ben-Amram) and there are maps in such classes with provably divergent trajectories (Levy 2004, an injective example, Lagarias II item 58). If your proof never uses the arithmetic specifics of 2, 3 (e.g. 3 < 4, log 3/log 2 irrational), it cannot be right.

**B7. Compatible with the "almost all" ceiling.** Tao's method yields almost-bounded values for almost all N, and Remark 1.4 says getting a fixed bound for almost all N is about as hard as Collatz. If a proof claims a cheap route to "bounded for almost all" or "positive density reaches 1", demand an explanation of why Tao's difficulty (skewing of the weighting as orbits approach 1) does not arise.

**B8. Compatible with 2-adic structure.** Q is an isometry of ℤ₂ (Bernstein–Lagarias); every periodic parity sequence is realized by exactly one rational (Lagarias 1990); the conjecture is Q(ℤ⁺) ⊂ ⅓ℤ. Any 2-adic statement must be consistent with the rational cycles and must explain the measure-zero gap.

**B9. Computation-consistent.** No contradiction with: all n up to ≈ 2^71 reach 1 (Barina 2025); max total stopping time for n ≤ 10^6 is 524 at n = 837799 (recomputed); stopping time of 2^k − 1 is ≥ k (recomputed for k up to 80). A claimed counterexample must be an explicit witness (a cycle is finitely checkable); a "witness-free" disproof is not credible.

**B10. Direction of known reductions.** Lagarias II item 83: D_n := lim T^{(k)}(n)/2^{y_0+…+y_{k−1}} equals 0 for orbits that enter a nontrivial cycle *or* diverge; Collatz ⇔ D_n > 0 for all n. If a proof only establishes some D_n > 0 statement for "typical" n, see P4.

---

## Part C. Lean / machine-check checklist

**L1. Toolchain.** Record `lean-toolchain` next to the result. It must be **≥ v4.32.2** (Lean kernel soundness bug #14576, fixed; our `angles/cycles` and `angles/variants` pin v4.33.1; the box also has v4.35.0). Results checked on 4.32.0/4.32.1 or earlier are weaker (or void if produced by adversarial/AI-generated declarations).

**L2. Axioms.** `#print axioms main_theorem` must list only {`propext`, `Classical.choice`, `Quot.sound`} or fewer. No `sorryAx`, no custom `axiom`, no `native_decide`/`ofReduceBool` unless intended and documented.

**L3. Trust base hygiene.** Reject: declarations built via `addDecl`/metaprogramming/Environment manipulation in the proof path, `unsafe`, `implemented_by`/`extern` used in specs, `set_option debug.skipKernelTC`, modified `.olean`. The 2026 exploit lived in exactly such a path. Any Lean artifact whose proof path contains `addDecl`/`Lean.Elab.Command` metaprogramming needs a manual audit before it is believed.

**L4. Independent re-check.** For anything headline-level: export the environment and re-check with a second kernel (current `nanoda`, `lean4lean` shared the pre-fix kernel bug, so it was not independent for that class), on a newer toolchain, in a fresh container. Agreement is evidence, not a guarantee (the 2026 forged proof beat nanoda's older version through a separate bug).

**L5. Statement fidelity (human review of the statement is mandatory).**
- Domain: `n > 0`/`1 ≤ n`; note 0 → 0 never reaches 1.
- Map: `if n % 2 = 0 then n / 2 else 3 * n + 1`; check `Nat` division/mod conventions; state the accelerated-map equivalence as a lemma if you use it.
- Goal: `∃ k, f^[k] n = 1` (not `≤ 1`, not "eventually periodic", not "reaches some small set").
- Quantifier order and implicit arguments: confirm no `∃ n` vs `∀ n` swap; confirm the final theorem is not about a hypothesis-laden structure `Conjecture → ...` that can't be discharged.
- No vacuity: instantiate the theorem at n = 27 and at a cycle-prone mutant (a = 5) and check it *fails* for the mutant (so the proof is not secretly vacuous).
- Make lemmas generic in (a, b) and see exactly which line needs a = 3, b = 1 (ties to B1).

**L6. Disproof claims.** Require an explicit witness plus a `decide`-style or `norm_num`-style certificate checkable independently (e.g. a Python big-int cycle check). Never accept "∃ n, Diverges n" without a witness (that is the xrchz pattern).

**L7. Reproducibility and provenance.** Repo SHA, toolchain, Mathlib rev, build log, `#print axioms` log. AI-generated Lean files get the *same* scrutiny as AI-generated prose (Thaler 2025; Kumar/xrchz 2026).

**L8. Labels.** Every theorem gets one of: *Lean-proved (axioms: …, toolchain: …)*, *paper-proved, not formalized*, *computed up to N*, *heuristic*, *conjecture*. "Solved Collatz" appears only for the unrestricted statement passing L1–L5 and independent human review.

---

## Part D. Mutation test harness (do this for every key lemma)

1. **Mutate the constants:** (a,b) ∈ {(3,1),(5,1),(7,1),(3,−1),(3,5),(3,7)}. Re-run the lemma/proof sketch. Expected: the lemma that supposedly proves termination must fail or become false for 5x+1; the cycle-exclusion lemma must fail for 3x−1 (cycles at 1,5,17) and for 3x+1 on negatives.
2. **Mutate the domain:** ℤ, ℚ₍₂₎ (odd denominators), ℤ₂. Expected: cycles at −1, −5, −17, 151/47 etc. must be consistent with the lemma.
3. **Run the Bruckman test (B4)** on n = 1.
4. **Run the numeric spot-checks** in `sanity_filter.py` (positive/negative cycles, 5x+1 runaways, 2^k−1 stopping times, rational cycle 151/47) and compare with what the proof predicts.
5. **Search the text for red-flag words:** "obviously", "clearly", "without loss of generality", "by symmetry", "it is easy to see", "almost", "measure", "typical", "on average", "random", "heuristically", "100%", "complete tree", "choose".

---

## Part E. Where our own pipeline should apply this

- Every Lean file in `angles/*` should carry a header listing which of P1–P20 and B1–B10 it was tested against and its toolchain (≥ v4.32.2).
- Add `CollatzMutations.lean`: statements for a = 5 and for negative cycles proven *true* (finite, decidable cycle certificates), to serve as regression tests that no later general lemma contradicts them.
- Before anything is committed as "result", run Part 0 triage; the other worker owns git, so hand them the label (L8) with the artifact.
