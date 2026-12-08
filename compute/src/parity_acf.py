import random,numpy as np,json
random.seed(5)
bits=256;N=3000
pairs=np.zeros((4,));  # 00,01,10,11 pooled counts by trajectory phase
ph=[np.zeros(4) for _ in range(5)]
for _ in range(N):
    n=random.getrandbits(bits)|(1<<(bits-1))|1; p=[]
    while n!=1:
        if n&1:n=(3*n+1)>>1;p.append(1)
        else:n>>=1;p.append(0)
    L=len(p)
    for i in range(L-1):
        k=min(4,int(5*i/L)); ph[k][p[i]*2+p[i+1]]+=1
res=[]
for k in range(5):
    c=ph[k]; tot=c.sum(); P1=(c[2]+c[3])/tot; P11=c[3]/tot
    corr=(P11-P1*((c[1]+c[3])/tot))/np.sqrt(P1*(1-P1)*((c[1]+c[3])/tot)*(1-(c[1]+c[3])/tot)); res.append((k,tot,float(P1),float(corr)))
print(res); json.dump(res,open('data/parity_acf_phase.json','w'))
