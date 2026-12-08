# Re-verifies plateau claims (entry 5): 96 @24455681, 120 @136696632, 449 @23545148970 -- all members share one standard step count.
def std(n):
    s=0
    while n!=1:
        n=3*n+1 if n&1 else n//2; s+=1
    return s
def Ts(n):
    s=0
    while n!=1:
        n=(3*n+1)//2 if n&1 else n//2; s+=1
    return s
for st,L in [(24455681,96),(136696632,120),(23545148970,449)]:
    v=[std(st+i) for i in range(-2,L+2)]
    print("start",st,"len",L,"distinct step counts inside run:",sorted(set(v[2:2+L])),"| two before:",v[:2],"| two after:",v[2+L:],"| T-steps first/last:",Ts(st),Ts(st+L-1))
