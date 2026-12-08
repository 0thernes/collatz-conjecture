from fractions import Fraction
import math
print("== F1 Conway PRIMEGAME (FRACTRAN), start 2: steps at which a power of 2 appears")
P=[(17,91),(78,85),(19,51),(23,38),(29,33),(77,29),(95,23),(77,19),(1,17),(11,13),(13,11),(15,14),(15,2),(55,1)]
n=2;out=[]
for step in range(1,40000):
    for a,b in P:
        if n*a%b==0: n=n*a//b;break
    if n&(n-1)==0:
        out.append((step,n.bit_length()-1))
    if len(out)>=10: break
print("(steps, exponent k with n=2^k):",out)
print("== F2 parity-vector = 2-adic digits (Terras/Bernstein-Lagarias conjugacy Q)")
def Tf(x): # shortcut T on rationals with odd denominator
    return (3*x+1)/2 if x.numerator%2==1 else x/2
def pv(x,k):
    bits=[]
    for _ in range(k):
        bits.append(x.numerator%2); x=Tf(x)
    return bits
for x in [Fraction(-1),Fraction(1,3),Fraction(27),Fraction(151,47)]:
    k=24
    # compare with binary digits of x mod 2^k (x = a/b, b odd): a * b^{-1} mod 2^k
    xm = (x.numerator*pow(x.denominator,-1,2**k))%2**k
    digs=[(xm>>i)&1 for i in range(k)]
    print(str(x).ljust(7),"parity vector:",''.join(map(str,pv(x,k))),"\n        2-adic digits :",''.join(map(str,digs)),"  match:",pv(x,k)==digs)
print("bijection check: for k=16 all 2^16 residues give distinct parity vectors:",
      len({tuple(pv(Fraction(r),16)) for r in range(2**16)})==2**16)
print("== F3 5x+1 witnesses (BB 'cryptid' target: does 7 reach 1 under 5n+1?)")
n=7;mx=7
for i in range(1,100001):
    n=5*n+1 if n&1 else n//2
print("after 100000 steps bits:",n.bit_length(),"; log2 growth/step=%.4f"%(n.bit_length()/100000),"; heuristic E[log2 mult]/step = (log2(5)-2)/2 per odd..")
print("== F4 3n+1 average: Lagarias/Kontorovich random-model prediction vs data")
import statistics
tot=0;N=200000
def std(n):
    s=0
    while n!=1:
        n=3*n+1 if n&1 else n//2; s+=1
    return s
vals=[std(n) for n in range(2,N)]
mean=statistics.mean(vals)
print("mean steps n<2e5: %.2f ; mean/ln(n_avg)~ ; prediction 6.95*ln n for n=1e5 -> %.1f"%(mean, 6.95*math.log(1e5)))
print("== F5 Collatz 'delay' ratio: records of steps vs 2^k near-misses; 2^k-1 behaviours")
for k in [27,54,55]:
    pass
print("== F6 Which n have no odd predecessor?  n has odd pred iff n=4 mod 6")
ok=all(((n%6==4 and n>=4) == any(3*m+1==n and m%2==1 for m in [ (n-1)//3 ] if m>0)) for n in range(1,5000))
print(ok)
