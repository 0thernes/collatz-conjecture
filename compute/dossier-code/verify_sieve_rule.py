# Re-verifies entry 55: s(k)=2 s(k-1) iff ceil(k log_3 2)==ceil((k-1) log_3 2), on the compute front's DP data, plus brute force k<=18.
import json,math
d=json.load(open('compute/data/sieve_dp.json'))
dp={i:int(v) for i,v in enumerate(d['surv'])}
def survives(k,r):
    m=r;a=0
    for j in range(1,k+1):
        if m&1: m=(3*m+1)>>1; a+=1
        else: m>>=1
        if 3**a<2**j: return False
    return True
bf={k:sum(1 for r in range(1<<k) if survives(k,r)) for k in range(1,19)}
print("brute force == DP for k<=18:",all(bf[k]==dp[k] for k in bf))
L=math.log(2)/math.log(3); ok=n=nj=0
for k in range(2,601):
    nojump=math.ceil(k*L-1e-12)==math.ceil((k-1)*L-1e-12)
    n+=1; ok+=((dp[k]==2*dp[k-1])==nojump); nj+=nojump
print("rule holds for",ok,"of",n,"k; density of non-jump k =",nj/n,"vs 1-log_3(2) =",1-L)
