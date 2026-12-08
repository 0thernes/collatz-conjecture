# Exact DP for the classic mod-2^k sieve (Terras parity vectors), T(n)=n/2 | (3n+1)/2.
# surv[k] = number of residue classes mod 2^k whose first k steps have not yet "dropped" (3^a >= 2^j for all prefixes)
# first-drop d[a] = number of classes (parity vectors) that first satisfy 3^a < 2^j with exactly a odd steps -> A100982(a)
import sys, json, math
K=int(sys.argv[1]) if len(sys.argv)>1 else 400
# state: dict a -> count at step j; survive iff 3^a >= 2^j  <=>  a >= j*log2(3)^-1 ... use exact integer compare
cur={0:1}; surv=[1]; drop={}   # drop[(j,a)]
firstdrop={}  # a -> count
for j in range(1,K+1):
    nxt={}
    for a,c in cur.items():
        for da in (0,1):
            a2=a+da
            if 3**a2 < 2**j: firstdrop[(j,a2)]=firstdrop.get((j,a2),0)+c
            else: nxt[a2]=nxt.get(a2,0)+c
    cur=nxt; surv.append(sum(cur.values()))
json.dump({'surv':[str(x) for x in surv],'firstdrop':[[j,a,str(c)] for (j,a),c in sorted(firstdrop.items())]},open('data/sieve_dp.json','w'))
print('surv[:20]',surv[:20])
print('ratio surv[k]/2^k:',[round(surv[k]/2**k,4) for k in (10,20,40,80,160,K)])
print('growth surv[K]/surv[K-1]',surv[K]/surv[K-1], 'log2(surv[K])/K',math.log2(surv[K])/K)
fd=[0]*60
for (j,a),c in sorted(firstdrop.items()):
    if a<60: fd[a]=fd[a]+c
print('firstdrop by a (should equal A100982(a), a>=1):',fd[:18])
print('drop depth j for a:',[ (a,j) for (j,a) in sorted(firstdrop) if a<12])
