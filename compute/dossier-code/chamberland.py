# Reproduces entry 27: Chamberland real extension and its second attracting 2-cycle.
import math
def f(x): return x+0.25-(2*x+1)/4*math.cos(math.pi*x)
print("f(n)=T(n):",[(n,round(f(n),9)) for n in range(1,9)])
for x0 in (1.19,1.5,2.2):
    x=x0
    for _ in range(500): x=f(x)
    print("from",x0,"->",x,f(x))
g=lambda x:f(f(x))-x
a,b=1.19,1.195
for _ in range(100):
    m=(a+b)/2
    if g(a)*g(m)<=0: b=m
    else: a=m
h=1e-6
print("2-cycle x0=%.12f f(x0)=%.12f multiplier=%.6f"%(a,f(a),(f(f(a+h))-f(f(a-h)))/(2*h)))
