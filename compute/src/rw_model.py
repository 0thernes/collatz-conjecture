# Monte-Carlo of the 'coin-flip' model: x -> x+ln(3/2) (p=1/2) or x-ln2; S = first step with x<=0 (x=ln n, n ~ U[2^(b-1),2^b)).
import numpy as np, json, math
rng=np.random.default_rng(7); out={}
def sk(S): m=S.mean(); v=S.var(); return m,v,((S-m)**3).mean()/v**1.5,((S-m)**4).mean()/v**2-3
for b in (16,24,30,36,48,64):
    M=400000
    n=2.0**(b-1)*(1+rng.random(M)); x=np.log(n); S=np.zeros(M,int); alive=np.ones(M,bool)
    up=math.log(1.5); dn=-math.log(2)
    t=0
    while alive.any():
        t+=1
        step=np.where(rng.random(M)<0.5,up,dn)
        x=np.where(alive,x+step,x); S=np.where(alive,S+1,S); alive&=(x>0)
    m,v,s,k=sk(S.astype(float)); out[b]=dict(mean=m,var=v,skew=s,exkurt=k); print(b,round(m,2),round(v,1),round(s,3),round(k,3))
json.dump(out,open('data/rw_model_mc.json','w'))
