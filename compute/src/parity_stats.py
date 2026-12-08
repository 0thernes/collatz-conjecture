# Parity-vector statistics of random large-n trajectories vs the "random coin" model.
import random, math, json, sys
import numpy as np
random.seed(20261204)
def traj_par(n):
    p=[]
    while n!=1:
        if n&1: n=(3*n+1)>>1; p.append(1)
        else: n>>=1; p.append(0)
    return p
def runs(p):
    r1=[];r0=[];i=0;L=len(p)
    while i<L:
        j=i
        while j<L and p[j]==p[i]: j+=1
        (r1 if p[i] else r0).append(j-i); i=j
    return r1,r0
def acf(x,lag): 
    x=np.asarray(x,float)-np.mean(x); return float((x[:-lag]*x[lag:]).mean()/(x.var()+1e-12))
out={}
for bits,ns in ((64,20000),(256,4000),(1024,600)):
    A=[];S=[];first=[];late=[];R1=[];R0=[];ac=[];tri=np.zeros(8);Ntri=0; lnn=[]
    for _ in range(ns):
        n=random.getrandbits(bits)|(1<<(bits-1))|1
        p=traj_par(n); s=len(p); S.append(s); A.append(sum(p)); lnn.append(math.log(n))
        h=int(0.5*bits) # first half of 'bits' steps: exactly uniform by bijection
        first.append(np.mean(p[:h])); late.append(np.mean(p[int(0.6*s):]) if s>20 else 0.5)
        r1,r0=runs(p); R1+=r1; R0+=r0
        ac.append([acf(p[:max(h,50)],l) for l in (1,2,3)])
        for i in range(len(p)-2): tri[p[i]*4+p[i+1]*2+p[i+2]]+=1
        Ntri+=len(p)-2
    S=np.array(S);A=np.array(A);lnn=np.array(lnn)
    r=dict(bits=bits,N=ns,meanS=float(S.mean()),meanS_over_lnn=float((S/lnn).mean()),stdS=float(S.std()),
           odd_frac_all=float((A/S).mean()),odd_frac_first_half_bits=float(np.mean(first)),odd_frac_last_40pct=float(np.mean(late)),
           std_S_over_sqrt_lnn=float(S.std()/math.sqrt(lnn.mean())),
           run1_mean=float(np.mean(R1)),run0_mean=float(np.mean(R0)),
           run1_hist=[int(sum(1 for x in R1 if x==k)) for k in range(1,13)],
           run0_hist=[int(sum(1 for x in R0 if x==k)) for k in range(1,13)],
           maxrun1=int(max(R1)),maxrun0=int(max(R0)),
           acf_lags123=np.mean(ac,axis=0).tolist(),
           tri_freq=(tri/Ntri).tolist(),
           mean_odd_over_S_end=float(A.sum()/S.sum()))
    out[bits]=r; print(bits,{k:(round(v,4) if isinstance(v,float) else v) for k,v in r.items() if k not in('run1_hist','run0_hist','tri_freq')})
# structured families
fam=[]
for k in range(2,1500,1):
    for name,n in (('2^k-1',(1<<k)-1),('2^k+1',(1<<k)+1),('(4^k-1)/3',((4**k)-1)//3 if k<750 else None),('2^k',1<<k)):
        if n is None or n<2: continue
        m=n;s=0;a=0;pk=n
        while m!=1:
            if m&1: m=3*m+1; a+=1; pk=max(pk,m)   # standard map
            else: m>>=1
            s+=1
        fam.append((name,k,s,a,math.log2(pk)/math.log2(n)))
json.dump({'stats':out,'fam':fam},open('data/parity_stats.json','w'))
