<!-- SPDX-License-Identifier: CC-BY-4.0 -->
# AGENTS.md — Canonical Agent Instructions for `collatz-conjecture`

Standalone public repository for **one** problem: the Collatz Conjecture (3x+1). It follows the
same Build Standard style as the sibling `0thernes/*-frontier` repos. `0thernes/unsolved-mathematics`
and the mega-atlas are only public archives/atlases; this repo holds the working code.

## Hard Rules (`R1`–`R8`)
- **R1–R3:** Nothing may gate, block, or slow a commit or push. No branch protection, no required checks, no mandatory hooks. Commit and push straight to `main`; CI is informational.
- **R2:** No pull requests, no feature branches, no rebases, no merges. Ordinary commits on `main` only.
- **R4:** No Dependabot/Renovate, no PR templates, no Copilot instructions, no CodeRabbit, no `FUNDING.yml`.
- **R5:** One-person lean, reproducible, plain-text first. History lives in GitHub Issues and `CHANGELOG.md`.
- **R6:** Never fabricate numbers, citations, DOIs, axioms, counts, or test runs. Unverified means labeled unverified.
- **R7:** Classify every audit finding as exactly one of: `bug`, `error`, `issue`, `problem`, `concern`, `dilemma`, `conflict`, `gap`, `hole`, `blindspot`.
- **R8:** Precedence: owner's explicit instruction → R1–R8 → Build Standard / Playbook → ecosystem conventions.

## Epistemic rules
1. **The Collatz Conjecture is OPEN.** Never write "solved/proved" for it. Cycle results are about *cycles only*; divergence is not addressed anywhere in this repo.
2. Label every result: `kernel-checked` (Lean, standard axioms), `conditional` (named hypothesis such as Barina `2^71`), `native-trust` (uses `native_decide`), `computed`, `published-claim`, `heuristic`, `open-conjecture`.
3. **Verified core (`lean/`):** zero Mathlib, `autoImplicit = false`, every file starts with `module`, zero `sorry` (except the statement-only `Challenge.lean`), zero `admit`, **zero `native_decide`**, zero custom `axiom`. Only `[propext, Classical.choice, Quot.sound]` (or a subset). Finite checks use `decide +kernel`.
4. **Toolchain:** Lean ≥ v4.32.2 (the fix for kernel soundness bug #14576). The verified core pins v4.35.0.
5. **Quarantine:** Mathlib-based or `native_decide` material lives ONLY in `mathlib-and-native/`, with trust labels in its READMEs. It must never be imported by `lean/`.
6. **Red-team before claiming:** run `docs/COLLATZ-REDTEAM-CHECKLIST.md` (Part 0 triage, mutation tests: 5x+1, 3x−1, negatives −1/−5/−17, trivial cycle must survive).
7. **Identity hygiene:** attribute to Alexander S. Donahue (ORCID 0009-0006-8168-9648), independent researcher; `0thernes` is a handle/brand, not an entity. Never commit local machine paths.
8. **Dual license:** Apache-2.0 for code, CC-BY-4.0 for docs.

## Layout
`lean/` verified core · `mathlib-and-native/` quarantined Mathlib / native_decide work · `contfrac/` pass-2 continued-fraction notes and certificate generators · `compute/` numerical experiments, data, plots · `docs/` white-paper pointers, anomaly dossier (`COLLATZ-WTF-*`), compute report, red-team checklist, literature map · `redteam/` sanity-filter script.

## Commands
`cd lean && lake build && lake env lean VerifyAxioms.lean` — builds and prints axioms for all 125 audited declarations. `python -m pytest -q tests` runs the oracles and native parity tests; `python3 scripts/check_forbidden_tokens.py` rejects `sorry`/`admit`/`native_decide`/`axiom` in proof modules.
