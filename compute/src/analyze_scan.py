import numpy as np, pandas as pd, json, math, re
import matplotlib; matplotlib.use('Agg'); import matplotlib.pyplot as plt
OUT={}
def oeis_terms(a):
    t=open(f'oeis/{a}.txt').read(); v=[]
    for l in t.split('\n'):
        if l.startswith(('%S','%T','%U')): v+=[int(x) for x in l.split(' ',2)[2].split(',') if x]
    return v
# ---- records vs OEIS
rS=pd.read_csv('data/records_Std.csv'); A877=oeis_terms('A006877'); A878=oeis_terms('A006878')
mine=list(zip(rS.n,rS.value)); omine=list(zip(A877,A878))
k=min(len(A877),len(rS)); omine=omine[1:]; k=min(len(omine),len(mine)); OUT['records_Std_match_A006877_excluding_n1']=all(mine[i]==omine[i] for i in range(k)); OUT['n_rec_compared']=k; OUT['n_rec_compared']=k
OUT['records_Std_last']=mine[-3:]; OUT['A006877_listed_max']=A877[-1]
rT=pd.read_csv('data/records_S.csv'); OUT['records_T_last']=list(zip(rT.n,rT.value))[-3:]
sig=pd.read_csv('data/records_sigma.csv'); A412=oeis_terms('A060412'); OUT['sigma_T_records_first']=list(zip(sig.n,sig.value))[:14]; OUT['A060412']=A412
rr=pd.read_csv('data/records_ratio.csv'); 
fig,ax=plt.subplots(1,2,figsize=(12,4.5))
ax[0].semilogx(rS.n,rS.value/np.log(rS.n.astype(float)),'o-',ms=3); ax[0].axhline(10.41,ls='--',c='gray',label='typical 10.41 (std steps / ln n)'); ax[0].set_xlabel('n (record holder)'); ax[0].set_ylabel('steps / ln n'); ax[0].set_title('Total-steps records: how extreme vs typical'); ax[0].legend()
ax[1].plot(np.log(rS.n.astype(float)),rS.value,'o-',ms=3,label='record steps'); xs=np.linspace(1,np.log(rS.n.max()),50); ax[1].plot(xs,10.41*xs,'--',label='10.41 ln n (mean)'); ax[1].set_xlabel('ln n'); ax[1].set_ylabel('standard Collatz steps'); ax[1].legend(); ax[1].set_title('Records vs log n (linear in ln n; record holders ~4-5x the mean slope)')
plt.tight_layout(); plt.savefig('plots/01_step_records.png',dpi=130); plt.close()
OUT['record_ratio_max']=float((rS.value/np.log(rS.n.astype(float))).iloc[1:].max())
# ---- sigma hist vs DP
h=pd.read_csv('data/hist_sigma.csv'); N=int(h['count'].sum())
dp=json.load(open('data/sieve_dp.json')); surv=[int(x) for x in dp['surv']]
cum=N-h['count'].cumsum()  # count with sigma > s
sg=h['sigma'].values; tail=dict(zip(sg,cum.values))
rows=[]
for kk in range(1,41):
    ge=N-h[h.sigma<=kk]['count'].sum()   # n with sigma>kk  (n=1 has sigma 0 here)
    rows.append((kk,int(ge),surv[kk]*N/2**kk, ge/(surv[kk]*N/2**kk)))
OUT['sigma_tail_vs_DP']=[(a,b,round(c,1),round(d,5)) for a,b,c,d in rows[:40:3]]
fig,ax=plt.subplots(1,2,figsize=(12,4.5))
ks=[r[0] for r in rows]; ax[0].semilogy(ks,[r[1]/N for r in rows],'o',label=f'measured P(σ>k), n<2^{int(math.log2(N))}'); ax[0].semilogy(ks,[surv[k]/2**k for k in ks],'-',label='exact sieve DP  A076227(k)/2^k'); ax[0].legend(); ax[0].set_xlabel('k'); ax[0].set_title('Stopping-time tail = surviving residues')
ax[1].plot(ks,[r[3] for r in rows],'o-'); ax[1].set_ylim(0.9,1.1); ax[1].set_title('ratio measured / DP (→1; deviations = small-n exceptions)'); ax[1].set_xlabel('k')
plt.tight_layout(); plt.savefig('plots/02_sigma_tail_vs_sieve.png',dpi=130); plt.close()
# ---- S distribution by bit-length vs random-walk first-passage (inverse gaussian) model
H=pd.read_csv('data/hist_S_by_bits.csv'); st=[]
v=math.log(4/3)/2; s2=(math.log(3)/2)**2
for b,g in H.groupby('bits'):
    if b<12: continue
    S=g['S'].values.astype(float); c=g['count'].values.astype(float); n=c.sum(); m=(S*c).sum()/n; var=(((S-m)**2)*c).sum()/n
    sk=(((S-m)**3)*c).sum()/n/var**1.5; ku=(((S-m)**4)*c).sum()/n/var**2-3
    x=(b-0.5)*math.log(2)  # ~E ln n (n uniform in [2^(b-1),2^b)): mean of ln = (b-1)ln2 + ln(2)*0.... approx
    # exact E[ln n] for uniform on [2^(b-1),2^b): 
    lo=2.0**(b-1); hi=2.0**b; Eln=(hi*math.log(hi)-hi-lo*math.log(lo)+lo)/(hi-lo)
    # IG model with additional variance from spread of ln n
    mean_th=Eln/v; var_th=s2*Eln/v**3 + (1/v**2)*(((math.log(2))**2)*0.0+ 0.0)
    skth=3*math.sqrt(s2)/math.sqrt(v*Eln); kuth=15*s2/(v*Eln)
    st.append(dict(bits=int(b),n=int(n),mean=m,var=var,skew=sk,exkurt=ku,mean_th=mean_th,var_th=var_th,skew_th=skth,exkurt_th=kuth,mean_over_lnn=m/Eln,var_over_lnn=var/Eln,max=int(S.max())))
st=pd.DataFrame(st); st.to_csv('data/S_moments_by_bits.csv',index=False); OUT['S_moments_last']=st.iloc[-1].to_dict()
fig,ax=plt.subplots(2,2,figsize=(12,8))
ax[0,0].plot(st.bits,st.mean_over_lnn,'o-'); ax[0,0].axhline(1/v,ls='--',c='gray'); ax[0,0].set_title('mean(S)/E[ln n]  → 6.952'); 
ax[0,1].plot(st.bits,st.var_over_lnn,'o-'); ax[0,1].axhline(s2/v**3,ls='--',c='gray'); ax[0,1].set_title('var(S)/E[ln n] → 101.4 predicted (+ln n spread within bit-bin)')
ax[1,0].plot(st.bits,st['skew'],'o-',label='measured'); ax[1,0].plot(st.bits,st['skew_th'],'--',label='inverse-Gaussian model'); ax[1,0].legend(); ax[1,0].set_title('skewness of S')
ax[1,1].plot(st.bits,st.exkurt,'o-',label='measured'); ax[1,1].plot(st.bits,st.exkurt_th,'--',label='inverse-Gaussian model'); ax[1,1].legend(); ax[1,1].set_title('excess kurtosis of S')
mc=json.load(open('data/rw_model_mc.json'))
mb=[int(b) for b in mc]; ax[1,0].plot(mb,[mc[str(b)]['skew'] for b in mb],'s',c='r',label='coin-flip MC'); ax[1,1].plot(mb,[mc[str(b)]['exkurt'] for b in mb],'s',c='r',label='coin-flip MC'); ax[1,0].legend(); ax[1,1].legend()
for a in ax.flat: a.set_xlabel('bit-length of n')
plt.tight_layout(); plt.savefig('plots/03_S_moments_vs_model.png',dpi=130); plt.close()
# pdf of S for the top bit-length, with IG fit
bmax=int(H.bits.max()); g=H[H.bits==bmax]; S=g.S.values; c=g['count'].values; n=c.sum(); m=(S*c).sum()/n; var=(((S-m)**2)*c).sum()/n
fig,ax=plt.subplots(1,2,figsize=(12,4.5)); ax[0].bar(S,c/n,width=1); 
mu=m; lam=mu**3/var; xs=np.arange(S.min(),S.max()+1); ig=np.sqrt(lam/(2*np.pi*xs**3))*np.exp(-lam*(xs-mu)**2/(2*mu**2*xs)); ax[0].plot(xs,ig,'r-',label='inverse-Gaussian (same mean/var)'); ax[0].plot(xs,np.exp(-(xs-m)**2/2/var)/math.sqrt(2*math.pi*var),'k--',label='Gaussian'); ax[0].legend(); ax[0].set_title(f'total T-steps, n in [2^{bmax-1},2^{bmax})')
ax[1].semilogy(S,c/n,'o',ms=3); ax[1].semilogy(xs,ig,'r-'); ax[1].semilogy(xs,np.exp(-(xs-m)**2/2/var)/math.sqrt(2*math.pi*var),'k--'); ax[1].set_ylim(1e-12,0.1); ax[1].set_title('tails (log scale): measured vs IG vs Gaussian')
plt.tight_layout(); plt.savefig('plots/04_S_distribution_tails.png',dpi=130); plt.close()
# tail exceedance beyond 4 sd
z=(S-m)/math.sqrt(var); OUT['top_bits']=bmax; OUT['S_mean_var']=(m,var,int(S.max()),int(S.min())); OUT['tail_frac_gt4sd']=float(c[z>4].sum()/n); OUT['tail_frac_lt-4sd']=float(c[z<-4].sum()/n)
# ---- equal-run histogram
R=pd.read_csv('data/runhist_S.csv'); mx=R.groupby('bits').runlen.max(); OUT['max_run_by_bits']={int(k):int(v) for k,v in mx.items()}
fig,ax=plt.subplots(1,2,figsize=(12,4.5))
for b in sorted(R.bits.unique())[-8:]:
    g=R[R.bits==b]; ax[0].loglog(g.runlen,g['count']/g['count'].sum(),'o-',ms=3,label=f'{b} bits')
ax[0].legend(fontsize=7); ax[0].set_xlabel('run length of consecutive n with equal total steps'); ax[0].set_ylabel('fraction of runs'); ax[0].set_title('Plateaus: runs of equal total stopping time')
ax[1].plot(mx.index,mx.values,'o-'); ax[1].set_yscale('log'); ax[1].set_xlabel('bit-length'); ax[1].set_title('longest equal-steps plateau (single run, per bit-length)')
plt.tight_layout(); plt.savefig('plots/05_equal_steps_plateaus.png',dpi=130); plt.close()
xs=np.array([b for b in mx.index if b>=22],float); ys=np.log2(mx[[int(b) for b in xs]].values.astype(float)); sl=np.polyfit(xs,ys,1); OUT['plateau_loglog_slope_per_bit']=float(sl[0])
fig,ax=plt.subplots(1,1,figsize=(7,4.5)); ax.semilogy(mx.index,mx.values,'o-'); ax.set_xlabel('bit-length of start'); ax.set_title('longest equal-total-steps plateau per bit-length (slope %.3f bits/bit => ~n^%.2f)'%(sl[0],sl[0]),fontsize=9); plt.tight_layout(); plt.savefig('plots/05b_plateau_growth.png',dpi=130); plt.close()
json.dump(OUT,open('data/analysis_scan.json','w'),indent=1,default=str)
print(json.dumps(OUT,indent=1,default=str)[:6000])
