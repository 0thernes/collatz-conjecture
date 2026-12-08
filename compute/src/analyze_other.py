import numpy as np, pandas as pd, json, math, collections, os
import matplotlib; matplotlib.use('Agg'); import matplotlib.pyplot as plt
OUT={}
# ---- sieve
dp=json.load(open('data/sieve_dp.json')); surv=[int(x) for x in dp['surv']]; K=len(surv)-1
fig,ax=plt.subplots(1,3,figsize=(16,4.5))
ks=np.arange(1,K+1); ax[0].plot(ks,[math.log2(surv[k])/k for k in ks]); H=lambda p:-p*math.log2(p)-(1-p)*math.log2(1-p); p0=math.log(2)/math.log(3)
ax[0].axhline(H(p0),ls='--',c='gray',label='H(log3 2)=%.4f'%H(p0)); ax[0].set_xlabel('k'); ax[0].set_ylabel('log2(survivors)/k'); ax[0].legend(); ax[0].set_title('Exact surviving residues mod 2^k (A076227)')
r=[surv[k+1]/surv[k] for k in range(1,min(K,120))]; ax[1].plot(range(1,len(r)+1),r,'.-'); ax[1].axhline(2**H(p0),ls='--',c='gray'); ax[1].set_title('survivor ratio s(k+1)/s(k): exactly 2 or ~1.8–1.9'); ax[1].set_xlabel('k')
ax[2].semilogy(range(1,41),[surv[k]/2**k for k in range(1,41)],'o-'); ax[2].set_title('unresolved fraction s(k)/2^k'); ax[2].set_xlabel('k')
plt.tight_layout(); plt.savefig('plots/06_sieve_survivors.png',dpi=130); plt.close()
dbl=[k for k in range(2,K+1) if surv[k]==2*surv[k-1]]; OUT['sieve_doubling_ks_first']=dbl[:40]; OUT['sieve_doubling_count_le_200']=len([k for k in dbl if k<=200])
# convergents of log2 3
conv=[1,2,5,12,41,53,306,665,15601]; OUT['frac_doubling_le_600']=len(dbl)/ (K-1)
# floor(k log2 3) jumps vs doubling: doubling iff floor(k*log2 3) == floor((k-1)*log2 3)?
L=math.log2(3); agree=sum(1 for k in range(2,K+1) if (surv[k]==2*surv[k-1])==(math.floor(k*L)==math.floor((k-1)*L)+1)); OUT['doubling_iff_floor_jump?']=agree/(K-1)
agree2=sum(1 for k in range(2,K+1) if (surv[k]==2*surv[k-1])==(math.floor(k*L)==math.floor((k-1)*L))); OUT['doubling_iff_floor_nojump?']=agree2/(K-1)
OUT['surv_first30']=surv[:30]
# ---- inverse tree
T=pd.read_csv('data/invtree.csv'); D=int(T.depth.max()); c=T['count'].values.astype(float)
OUT['invtree_depth']=D; OUT['invtree_counts_first30']=[int(x) for x in T['count'][:30]]; OUT['invtree_last']=int(T['count'].iloc[-1])
r=c[1:]/c[:-1]; r3=c[3:]/c[:-3]
fig,ax=plt.subplots(1,3,figsize=(16,4.5)); ax[0].semilogy(T.depth,T['count']); ax[0].set_title('Inverse tree from 1: nodes at depth d (A005186)'); ax[0].set_xlabel('depth')
ax[1].plot(np.arange(1,D+1),r,'.-',label='a(d)/a(d-1)'); ax[1].plot(np.arange(3,D+1),r3**(1/3),'.-',label='(a(d)/a(d-3))^(1/3)'); ax[1].set_ylim(1.2,1.4); ax[1].legend(); ax[1].set_title('growth rate')
bf=(T.branch_nodes/T['count'])[:D]; ax[2].plot(bf,'.-'); ax[2].axhline(1/3,ls='--',c='gray'); ax[2].set_title('fraction of nodes with 2 children (≡4 mod 6)'); ax[2].set_xlabel('depth')
plt.tight_layout(); plt.savefig('plots/07_inverse_tree.png',dpi=130); plt.close()
OUT['invtree_growth_last']=[float(r[-1]),float(r3[-1]**(1/3))]; OUT['invtree_branch_frac_last']=float(bf.iloc[-3]); OUT['invtree_odd_frac_last']=float(T.odd_nodes.iloc[-2]/T['count'].iloc[-2])
m3=T[['mod3_0','mod3_1','mod3_2']].values; frac=m3/m3.sum(axis=1,keepdims=True); OUT['invtree_mod3_frac_last']=frac[-1].tolist()
# ---- cycles
sumrows=[];cyc=[]
for q in (3,5,7,9,11,13,15,17):
    for l in open(f'data/cycles_q{q}.csv'):
        p=l.strip().split(',')
        if p[0]=='SUM': sumrows.append(dict(q=int(p[1]),d=int(p[2]),tot=int(p[3]),esc=int(p[4]),unres=int(p[5]),ncyc=int(p[6])))
        elif p[0]=='CYC': cyc.append(dict(q=int(p[1]),d=int(p[2]),mn=int(p[3]),len=int(p[4]),odd=int(p[5]),g=int(p[6]),basin=int(p[7])))
S=pd.DataFrame(sumrows); C=pd.DataFrame(cyc); C['prim']=C.g.abs()==1
esc=S.groupby('q').apply(lambda g:g.esc.sum()/g.tot.sum()).to_dict(); OUT['escape_fraction_by_q']=esc
P=C[C.prim].groupby(['q','d']).size().reset_index(name='n'); 
fig,ax=plt.subplots(1,3,figsize=(16,4.5))
for q in (3,5,7):
    g=P[P.q==q]; ax[0].plot(g.d,g.n,'.',ms=4,label=f'q={q}')
ax[0].set_xlabel('d'); ax[0].set_ylabel('#primitive cycles with |n|<=30000'); ax[0].legend(); ax[0].set_title('qx+d cycle zoo: primitive cycle count by d')
ax[1].semilogy(list(esc.keys()),[1-v+1e-4 for v in esc.values()],'o-'); ax[1].set_title('fraction of starts that do NOT escape 2^100 (q-multiplier)'); ax[1].set_xlabel('q')
g=C[(C.q==3)&C.prim]; ax[2].scatter(g.len,g.odd/g.len,s=8); ax[2].axhline(math.log(2)/math.log(3),ls='--',c='gray',label='ln2/ln3'); ax[2].legend(); ax[2].set_xlabel('cycle length (T-steps)'); ax[2].set_ylabel('odd fraction'); ax[2].set_title('q=3 cycles: odd-fraction hugs ln2/ln3 (=0.63 + tiny d/n term)')
plt.tight_layout(); plt.savefig('plots/08_cycles_qx_plus_d.png',dpi=130); plt.close()
for q in (3,):
    g=P[P.q==q].sort_values('n',ascending=False).head(8); OUT['q3_most_cycles_d']=g.values.tolist()
OUT['max_cycle_len_q3_prim']=int(C[(C.q==3)&C.prim].len.max()); 
OUT['d1_cycles']={q:C[(C.q==q)&(C.d==1)][['mn','len','odd']].values.tolist() for q in (3,5,7)}
# ---- peaks
pk=pd.read_csv('data/peak_records.csv'); pr=pd.read_csv('data/peak_ratio_records.csv')
fig,ax=plt.subplots(1,2,figsize=(12,4.5)); ax[0].loglog(pk.n,pk.peak,'o-',ms=3,label='peak records'); xs=pk.n.values.astype(float); ax[0].loglog(xs,xs**2,'--',label='n^2'); ax[0].loglog(xs,13.83*xs**2,':',label='13.8 n^2'); ax[0].legend(); ax[0].set_title('Max-excursion records (odd n<2^32, standard map)')
ax[1].semilogx(pr.n,pr.peak/pr.n.astype(float)**2,'o-'); ax[1].set_title('peak/n^2 at ratio-record holders'); ax[1].set_xlabel('n')
plt.tight_layout(); plt.savefig('plots/09_peak_records.png',dpi=130); plt.close()
OUT['peak_over_n2_last']=(pk.peak.astype(float)/pk.n.astype(float)**2).tail(5).tolist()
# ---- parity stats
if os.path.exists('data/parity_stats.json'):
    P2=json.load(open('data/parity_stats.json')); st=P2['stats']; OUT['parity_stats']=st
    fig,ax=plt.subplots(1,3,figsize=(16,4.5))
    for b,s in st.items():
        x=np.arange(1,13); ax[0].semilogy(x,np.array(s['run1_hist'])/sum(s['run1_hist']),'o-',label=f'odd runs {b}b')
    ax[0].semilogy(x,2.0**-x,'k--',label='geometric 2^-k'); ax[0].legend(fontsize=7); ax[0].set_title('run-length distribution of parity vector')
    ts=np.array([st[b]['tri_freq'] for b in st]); ax[1].bar(np.arange(8)-0.25,ts[0],0.25,label='64b'); ax[1].bar(np.arange(8),ts[1],0.25,label='256b'); ax[1].bar(np.arange(8)+0.25,ts[2],0.25,label='1024b'); ax[1].axhline(0.125,c='k',ls='--'); ax[1].set_xticks(range(8)); ax[1].set_xticklabels(['000','001','010','011','100','101','110','111']); ax[1].legend(); ax[1].set_title('3-gram parity frequencies (whole trajectory, uniform=1/8)')
    fam=P2['fam']; 
    for name,mk in (('2^k-1','o'),('2^k+1','s'),('(4^k-1)/3','^')):
        f=[x for x in fam if x[0]==name]; ax[2].plot([x[1] for x in f],[x[2]/x[1] for x in f],mk,ms=2,label=name)
    ax[2].set_ylim(0,40); ax[2].legend(); ax[2].set_xlabel('k'); ax[2].set_title('std steps / k for structured families')
    plt.tight_layout(); plt.savefig('plots/10_parity_statistics.png',dpi=130); plt.close()
    # families extremes
    f=[x for x in fam if x[0]=='2^k-1']; OUT['fam_2k-1_steps_over_k']= [(x[1],round(x[2]/x[1],2)) for x in f if x[1] in (10,100,500,1000,1499)]
    best=max(fam,key=lambda x:x[2]/x[1]); OUT['fam_max_steps_over_k']=best; best2=max(fam,key=lambda x:x[4]); OUT['fam_max_logpeak_ratio']=best2
json.dump(OUT,open('data/analysis_other.json','w'),indent=1,default=str); print(json.dumps(OUT,indent=1,default=str)[:5000])
