import json,sys
def survives(k,r):
    m=r;a=0
    for j in range(1,k+1):
        if m&1: m=(3*m+1)>>1; a+=1
        else: m>>=1
        if 3**a < 2**j: return False
    return True
res={}
for k in range(1,23):
    res[k]=sum(1 for r in range(1<<k) if survives(k,r))
print(res)
dp=json.load(open('data/sieve_dp.json'))['surv']
ok=all(res[k]==int(dp[k]) for k in res)
print('brute==DP for k<=22:',ok)
# A076227 b-file compare
import urllib.request
txt=urllib.request.urlopen('https://oeis.org/A076227/b076227.txt',timeout=30).read().decode().split('\n')
oe={}
for l in txt:
    if l and not l.startswith('#'):
        a,b=l.split(); oe[int(a)]=int(b)
print('A076227 b-file range',min(oe),max(oe))
# offsets: A076227 offset?
for off in (0,1):
    m=[k for k in oe if k+off<len(dp)]
    print('offset',off, all(oe[k]==int(dp[k+off]) for k in m), len(m))
d=json.load(open('data/sieve_dp.json'))
fd={}
for j,a,c in d['firstdrop']: fd[a]=fd.get(a,0)+int(c)
txt=urllib.request.urlopen('https://oeis.org/A100982/b100982.txt',timeout=30).read().decode().split('\n')
o2={int(l.split()[0]):int(l.split()[1]) for l in txt if l and not l.startswith('#')}
print('A100982 match a=1..%d:'%max(o2), all(fd[a]==o2[a] for a in o2 if a in fd), len([a for a in o2 if a in fd]))
