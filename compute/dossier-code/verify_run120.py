# Reproduces entry 5: 120 consecutive integers from 136,696,632 share the same standard step count (247).
def std(n):
    s=0
    while n!=1:
        n=3*n+1 if n&1 else n//2; s+=1
    return s
st=136696632
vals=[std(st+i) for i in range(-3,125)]
print("steps for n-3 .. n+124:",vals)
print("run of 247:", sum(1 for i in range(0,130) if std(st+i)==247 and all(std(st+j)==247 for j in range(0,i+1))))
def traj(n):
    t=[n]
    while n!=1:
        n=3*n+1 if n&1 else n//2; t.append(n)
    return t
t0=traj(st);s0=set(t0)
for d in [1,2,3,4,8,60,119,120]:
    t=traj(st+d); j=next(i for i,v in enumerate(t) if v in s0)
    print("n+%d first joins trajectory of n at index %d (value %d); steps %d vs %d"%(d,j,t[j],len(t)-1,len(t0)-1))
