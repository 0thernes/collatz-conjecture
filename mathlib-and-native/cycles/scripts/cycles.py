from fractions import Fraction
import math
# exclusion test for k: (3V+1)^k < 2^p0 V^k  <=> k*log2(3+1/V) < p0
def K_for(V, kmax=10**6):
    for k in range(1,kmax):
        p0=math.floor(k*math.log2(3))+1
        lhs=k*(math.log2(3)+math.log2(1+1/(3*V)))
        if not lhs < p0 - 1e-9: return k-1
    return kmax
for e in [10,16,20,24,30,40,60,71]:
    print("V=2^%d"%e, "excluded k <=", K_for(2**e))
