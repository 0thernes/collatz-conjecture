import math
def T(n): return n//2 if n%2==0 else (3*n+1)//2
def desc(k,r):
    A,B=2**k,r
    for i in range(k+1):
        if A<2**k and A+B<2**k+r: return True
        if i==k: break
        if B%2==0: A,B=A//2,B//2
        else: A,B=3*A//2,(3*B+1)//2
    return False
for k in range(1,25):
    s=sum(1 for r in range(2**k) if not desc(k,r))
    print(k,s,s/2**k)
