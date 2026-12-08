<!-- SPDX-License-Identifier: CC-BY-4.0 -->
# Provenance of `dossier/`

This folder is the former atlas dossier `problems/collatz-conjecture/` of
[0thernes/unsolved-mathematics](https://github.com/0thernes/unsolved-mathematics), copied file-for-file
(492 files) from atlas commit `d87bfa0ad53c3120217f0aef277a46de3900e095` on 2026-12-08.
It includes the work of atlas releases v0.9.0 (Asymmetric Hydra), v0.11.0 Operation Chimera
(`3f9c81a`) and v0.12.0 Operation Ouroboros (`b461458`). The atlas keeps only a catalog entry that points here.

Edits made while moving: Markdown links that left the dossier now point either to this repo
(`lean/CollatzLean/*.lean`, `docs/benchmarks.md`, `docs/COLLATZ-TOOLSTACK-AND-CATALYTIC-AUDIT.md`) or to the
pinned atlas commit above. Paths in prose such as `lean/FormalAtlas/Collatz.lean` are historical; that module
is now `lean/CollatzLean/Collatz.lean` (namespace `CollatzLean` instead of `FormalAtlas`).

Trust labels: everything here is **computed** or **observation**. The native engines (`native/`) are C/C++/Rust/Zig/asm
programs, not Lean; they and the Python labs prove nothing. Sketches under `experiments/` marked WITHDRAWN/REFUTED
stay quarantined with their banners. The Collatz Conjecture remains OPEN.
