# Dossier hunt: reproducible numerics for ANOMALY_DOSSIER.md  (python3 hunt.py)
import math
from fractions import Fraction
def std(n):
    steps=0;peak=n;odd=0
    while n!=1:
        if n&1: n=3*n+1; odd+=1
        else: n//=2
        peak=max(peak,n); steps+=1
    return steps,odd,peak
def T(n): return (3*n+1)//2 if n&1 else n//2
print("== E1 flights")
for n in [27,97,871,6171,77031,837799,63728127,670617279,9780657630,1980976057694848447]:
    s,o,p=std(n); print(n,"steps",s,"odd",o,"even",s-o,"peak",p,"peak/n=%.3g"%(p/n),"peak/n^2=%.3g"%(p/n**2),"steps/ln n=%.2f"%(s/math.log(n)))
# 27 detail: when peak, step of first descent below 27
n=27;k=0;path=[27]
while n!=1:
    n=3*n+1 if n&1 else n//2; k+=1; path.append(n)
print("27 peak 9232 at index",path.index(9232),"first below 27 at index",next(i for i,v in enumerate(path) if v<27 and i>0))
print("27 first 20:",path[:20])
print("== E2 near-misses")
print("2^19=",2**19,"3^12=",3**12,"3^12/2^19=",3**12/2**19)
print("2^8=256 3^5=243",243/256)
# continued fraction of log2(3)
x=math.log2(3)
from decimal import Decimal,getcontext
getcontext().prec=60
L=Decimal(3).ln()/Decimal(2).ln()
cf=[];y=L
for _ in range(18):
    a=int(y); cf.append(a); y=1/(y-a)
print("log2(3) CF:",cf)
h0,h1,k0,k1=1,cf[0],0,1
convs=[(h1,k1)]
for a in cf[1:]:
    h0,h1=h1,a*h1+h0; k0,k1=k1,a*k1+k0; convs.append((h1,k1))
for p,q in convs[:12]:
    # q = number of odd steps K, p = L total steps ; compare 2^p vs 3^q
    r=Decimal(2)**p/Decimal(3)**q
    print("conv %d/%d  (L=%d,K=%d): 2^L/3^K = %s  (|2^L-3^K| = %s)"%(p,q,p,q,str(r)[:14],'%.3e'%abs(Decimal(2)**p-Decimal(3)**q) if p>60 else abs(2**p-3**q)))
print("== E3 paradoxical sequences (Rozier-Terracol def, shortcut T)")
cnt_pairs=0; starts=set(); first=[]
lt=math.log(2)/math.log(3)
for n in range(3,4615):
    m=n;q=0;j=0
    seq=0
    while True:
        if m&1: q+=1
        m=T(m); j+=1
        if m==1 or m==2: 
            if m<n: break
        if m>=n and 3**q<2**j:   # C<1 and T^j(n)>=n
            cnt_pairs+=1; starts.add(n); 
            if len(first)<8: first.append((n,j,q,m))
        if j>5000 or (m<n and m<=2): break
        if m<n and j>400: break
print("pairs(n,j) paradoxical, 3<=n<=4614:",cnt_pairs," distinct n:",len(starts)," first:",first)
print("== E4 rational cycle 151/47 (shortcut T on Z_(2))")
x=Fraction(151,47);o=[x]
for _ in range(7): 
    x = (3*x+1)/2 if (x.numerator&1 and True) else x/2
    o.append(x)
print([str(v) for v in o])
print("== E5 5x+1 and 7x+1 growth from 7 (standard-ish)")
n=7
for i in range(2000):
    n = 5*n+1 if n&1 else n//2
print("5x+1 from 7 after 2000 steps: bits =",n.bit_length())
n=1
print("== E6 3x+1 on negatives")
for s in [-1,-5,-17,-7,-3,-25]:
    n=s;seen=[]
    while n not in seen:
        seen.append(n); n=3*n+1 if n&1 else n//2
    print(s,"-> cycle len",len(seen)-seen.index(n),"entry",n)
print("== E7 2^k-1 and (4^k-1)/3 families")
for k in [2,4,6,10,20,40,80,100]:
    n=(4**k-1)//3; print("(4^%d-1)/3 ->"%k,"step 1 ->",3*n+1==4**k, "total steps", k*2+1 if k<8 else "=2k+1")
for k in [10,50,100,500]:
    n=2**k-1; s=0;n0=n
    while n!=1: n=3*n+1 if n&1 else n//2; s+=1
    print("2^%d-1 steps %d"%(k,s))
print("== E8 mod-3 orphan check (Garden of Eden, no odd predecessor)")
print("multiples of 3 have no odd predecessor; fraction of n<=10^6 with predecessor m odd (3m+1=n,m>=1 odd):",sum(1 for n in range(2,10**6) if (n-1)%3==0 and ((n-1)//3)%2==1)/10**6)
