# Archived atlas site generator (pre-move)

`build_site_atlas_v0.12.0.py` is a verbatim copy of `scripts/build_site.py` from
[`0thernes/unsolved-mathematics`](https://github.com/0thernes/unsolved-mathematics) at
commit `d87bfa0`, the last atlas commit before the Collatz move (2026-12-08). It
generated the atlas GitHub Pages blueprint and the three Collatz dashboards
(`collatz-hydra.html`, `collatz-chimera.html`, `collatz-ouroboros.html`) from
`problems/collatz-conjecture/experiments/results/*.json`, which now live under
`dossier/experiments/results/` here.

It is kept for provenance only. It is **not wired** into this repo's build or CI and
still uses atlas paths. The atlas now serves pointer pages at those three URLs.
