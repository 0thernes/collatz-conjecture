from fractions import Fraction
import math
def col(n): return n//2 if n%2==0 else 3*n+1
def traj(n):
    s=0;m=n
    while n!=1: n=col(n); s+=1; m=max(m,n)
    return s,m
for n in [27,97,871,77031,837799,63728127]: print(n,traj(n))
# negative cycles
def cyc(n):
    seen=[];
    while n not in seen: seen.append(n); n=col(n)
    return seen[seen.index(n):]
for n in [-1,-5,-17]: print(n,cyc(n))
# 5x+1 from 7
n=7;mx=0
for i in range(2000):
    n = n//2 if n%2==0 else 5*n+1
print("5x+1 from 7 after 2000 steps bits:",n.bit_length())
# convergents of log2 3
x=math.log2(3); a=[];y=x
for i in range(10):
    a.append(int(y)); y=1/(y-int(y))
h=[1,a[0]];k=[0,1]
for ai in a[1:]:
    h.append(ai*h[-1]+h[-2]); k.append(ai*k[-1]+k[-2])
print("cf",a); print([(h[i],k[i]) for i in range(2,len(h))])
# glide of 27 (steps until below 27)
n=27;s=0
while True:
    n=col(n);s+=1
    if n<27: break
print("glide 27",s)
