#!/usr/bin/env python3
"""Empirical sanity facts used in the red-team report (NOT proofs).
Each section prints data a candidate Collatz proof must be consistent with.
Run: python3 sanity_filter.py
"""
from fractions import Fraction
import math

def make_map(a, b):
    """x -> x/2 if even else a*x+b (standard, un-accelerated)."""
    def f(x):
        return x // 2 if x % 2 == 0 else a * x + b
    return f

def find_cycles(f, lo, hi, cap=10**60, maxsteps=100000):
    """Brute-force: iterate each start in [lo,hi]; return set of cycles found
    (as canonical min-abs rotation) and list of starts that exceeded cap
    (divergence CANDIDATES, not proofs)."""
    cycles, blown = set(), []
    for n in range(lo, hi + 1):
        if n == 0:
            continue
        seen, x, steps = {}, n, 0
        while steps < maxsteps:
            if x in seen:
                # cycle: collect
                cyc, y = [x], f(x)
                while y != x:
                    cyc.append(y); y = f(y)
                m = min(range(len(cyc)), key=lambda i: (abs(cyc[i]), cyc[i]))
                cycles.add(tuple(cyc[m:] + cyc[:m]))
                break
            if abs(x) > cap:
                blown.append(n); break
            seen[x] = steps
            x = f(x); steps += 1
    return cycles, blown

def show(title):
    print("\n=== " + title + " ===")

# 1. 3x+1 on Z (|n| <= 20000): which cycles do orbits fall into?
show("3x+1 on Z, 1<=|n|<=20000: cycles reached + divergence candidates")
c, b = find_cycles(make_map(3, 1), -20000, 20000)
for cyc in sorted(c, key=lambda t: (len(t), t)):
    print("  cycle (len %d):" % len(cyc), cyc[:8], "..." if len(cyc) > 8 else "")
print("  divergence candidates (>1e60):", b[:10])

# 2. 5x+1 on positive ints: cycles + runaways
show("5x+1 on N, 1<=n<=2000: cycles + runaway candidates")
c, b = find_cycles(make_map(5, 1), 1, 2000, cap=10**40, maxsteps=5000)
for cyc in sorted(c, key=lambda t: (len(t), t)):
    print("  cycle (len %d):" % len(cyc), cyc[:8], "..." if len(cyc) > 8 else "")
print("  #starts exceeding 1e40 within 5000 steps: %d of 2000 (first few: %s)" % (len(b), b[:8]))

# 3. Same for 3x-1 on N  (== 3x+1 on negatives up to sign)
show("3x-1 on N, 1<=n<=20000: cycles")
c, b = find_cycles(make_map(3, -1), 1, 20000)
for cyc in sorted(c, key=lambda t: (len(t), t)):
    print("  cycle (len %d):" % len(cyc), cyc[:8], "..." if len(cyc) > 8 else "")
print("  divergence candidates:", b[:10])

# 4. Drift of the accelerated (odd-step) map: log(a) - 2 log 2 per odd step (heuristic only)
show("Heuristic drift per odd step: log(a) - 2*log 2   (E[v2(ax+1)] = 2)")
for a in (3, 5, 7):
    print("  a=%d: %+.4f  (%s)" % (a, math.log(a) - 2 * math.log(2),
          "contracting heuristic" if a == 3 else "EXPANDING heuristic; yet 'a=3' cycles exist on Z"))

# 5. Rational cycle: 151/47 (odd denominator => lives in Z_2), shortcut map
show("Rational cycle 151/47 under shortcut T (x/2 | (3x+1)/2) in Z_(2)")
def T(x):
    return x / 2 if (x.numerator % 2 == 0) else (3 * x + 1) / 2
x0 = Fraction(151, 47); x = x0; orbit = [x0]
for _ in range(20):
    x = T(x)
    if x == x0: break
    orbit.append(x)
print("  returns to start after %d steps:" % len(orbit), [str(q) for q in orbit])

# 6. No finite-modulus bound on stopping time: n = 2^k - 1
show("Stopping time (shortcut map) of n=2^k-1: first index with T^i(n) < n")
for k in (3, 5, 10, 20, 40, 80):
    n = 2**k - 1; x = n; i = 0
    while x >= n:
        x = (3 * x + 1) // 2 if x % 2 else x // 2
        i += 1
    print("  k=%2d  n=2^k-1  stopping time = %d" % (k, i))

# 7. 'Almost all' vs 'all': count of n<=N with big max / long total stopping time
show("Largest total stopping time for n<=10^6 (3x+1, standard map)")
best, arg = 0, 0
for n in range(1, 10**6 + 1):
    x, s = n, 0
    while x != 1:
        x = x // 2 if x % 2 == 0 else 3 * x + 1; s += 1
    if s > best: best, arg = s, n
print("  max total stopping time: n=%d, steps=%d" % (arg, best))
