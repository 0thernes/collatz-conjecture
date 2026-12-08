// Exhaustive scan of n in [1, 2^NB): stopping time sigma, total steps (T-map & standard), odd count,
// records, histograms, runs of equal total-steps.   T(n)=n/2 | (3n+1)/2.
// build: gcc -O3 -march=native -fopenmp -o scan scan.c
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <omp.h>
#include <math.h>
typedef unsigned __int128 u128; typedef uint64_t u64;
#define TB 24
#define TN (1u<<TB)
static uint16_t *tS,*tA;      // total T-steps and odd steps for n<2^24
static u64 p3[16];
static u64 jc[256]; static uint8_t ja[256];
#define MAXS 4096
typedef struct { u64 n; int v; } Rec;
typedef struct {
  u64 hs[MAXS];            // hist of sigma
  u64 hS[40][MAXS];        // hist total T-steps by bit-length
  Rec recS[4096]; int nrecS; int bestS;      // records total T-steps
  Rec recStd[4096]; int nrecStd; int bestStd;// records standard steps
  Rec recSig[4096]; int nrecSig; int bestSig;// records sigma (first n with sigma>best)
  Rec recRatio[4096]; int nrecRatio; double bestRatio; // records of S/ln n  (n>=27)
  Rec recAlpha[4096]; int nrecAlpha; double bestAlpha;
  u64 runlen; u64 runstart; int runval; u64 bestrun; u64 bestrunstart; int bestrunval; // equal S runs
  u64 runlenStd; u64 runstartStd; int runvalStd; u64 bestrunStd; u64 bestrunstartStd; int bestrunvalStd;
  u64 runSigLen; u64 runSigStart; int runSigVal; u64 bestSigRun; u64 bestSigRunStart; int bestSigRunVal;
  u64 runH[40][4096]; u64 lr[2048][3]; int nlr;
} Acc;
static inline void addrec(Rec*r,int*nr,u64 n,int v){ if(*nr<4096){r[*nr].n=n;r[*nr].v=v;(*nr)++;} }
int main(int argc,char**argv){
  int NB = argc>1?atoi(argv[1]):28; u64 N=1ull<<NB;
  tS=malloc(TN*2); tA=malloc(TN*2); tS[1]=0; tA[1]=0; tS[0]=0;tA[0]=0;
  for(u64 n=2;n<TN;n++){ u64 m=n; int s=0,a=0; while(m>=n){ if(m&1){m=(3*m+1)>>1;a++;} else m>>=1; s++; }
    tS[n]=tS[m]+s; tA[n]=tA[m]+a; }
  p3[0]=1; for(int i=1;i<16;i++)p3[i]=p3[i-1]*3;
  for(int r=0;r<256;r++){ u64 m=r; int a=0; for(int j=0;j<8;j++){ if(m&1){m=(3*m+1)>>1;a++;} else m>>=1;} jc[r]=m; ja[r]=a; }
  int NT=omp_get_max_threads(); Acc*acc=calloc(NT,sizeof(Acc));
  u64 CH=1ull<<20; u64 nchunks=N/CH; if(nchunks==0){nchunks=1;CH=N;}
  double t0=omp_get_wtime();
  #pragma omp parallel for schedule(dynamic,1)
  for(u64 c=0;c<nchunks;c++){
    Acc*A=&acc[omp_get_thread_num()];
    u64 lo=c*CH, hi=lo+CH; if(lo==0) lo=1;
    int first=1;
    for(u64 n=lo;n<hi;n++){
      int S,Aodd,sig;
      if(n<TN){ S=tS[n]; Aodd=tA[n];
        // sigma
        u64 m=n; int s=0; if(n==1){sig=0;} else { while(m>=n){ if(m&1)m=(3*m+1)>>1; else m>>=1; s++; } sig=s; }
      } else {
        u64 m=n; int s=0,a=0; while(m>=n){ if(m&1){m=(3*m+1)>>1;a++;} else m>>=1; s++; }
        sig=s;
        while(m>=TN){ u64 r=m&255; m=p3[ja[r]]*(m>>8)+jc[r]; a+=ja[r]; s+=8; }
        S=s+tS[m]; Aodd=a+tA[m];
      }
      int Std=S+Aodd;
      int b=64-__builtin_clzll(n); // bitlength
      A->hs[sig<MAXS?sig:MAXS-1]++; A->hS[b][S<MAXS?S:MAXS-1]++;
      if(S>A->bestS){A->bestS=S; addrec(A->recS,&A->nrecS,n,S);} // thread-local records; globally filtered later
      if(Std>A->bestStd){A->bestStd=Std; addrec(A->recStd,&A->nrecStd,n,Std);}
      if(sig>A->bestSig){A->bestSig=sig; addrec(A->recSig,&A->nrecSig,n,sig);}
      if(n>=27){ double ra=(double)S/log((double)n); if(ra>A->bestRatio){A->bestRatio=ra; addrec(A->recRatio,&A->nrecRatio,n,S);} }
      // equal-run tracking
      if(!first&&S!=A->runval){ int bb=64-__builtin_clzll(A->runstart); A->runH[bb][A->runlen<4095?A->runlen:4095]++; if(A->runlen>=64&&A->nlr<2048){A->lr[A->nlr][0]=A->runstart;A->lr[A->nlr][1]=A->runlen;A->lr[A->nlr][2]=A->runval;A->nlr++;} }
      if(first||S!=A->runval){ A->runlen=1;A->runstart=n;A->runval=S; } else A->runlen++;
      if(A->runlen>A->bestrun){A->bestrun=A->runlen;A->bestrunstart=A->runstart;A->bestrunval=S;}
      if(first||Std!=A->runvalStd){ A->runlenStd=1;A->runstartStd=n;A->runvalStd=Std; } else A->runlenStd++;
      if(A->runlenStd>A->bestrunStd){A->bestrunStd=A->runlenStd;A->bestrunstartStd=A->runstartStd;A->bestrunvalStd=Std;}
      if(first||sig!=A->runSigVal){ A->runSigLen=1;A->runSigStart=n;A->runSigVal=sig; } else A->runSigLen++;
      if(A->runSigLen>A->bestSigRun){A->bestSigRun=A->runSigLen;A->bestSigRunStart=A->runSigStart;A->bestSigRunVal=sig;}
      first=0;
    }
  }
  // merge: global records = scan thread-local records, sort by n, keep running maxima.
  // NOTE thread-local "records" are w.r.t. each thread's visit order (chunks increasing within a thread), superset of global.
  u64 hs[MAXS]={0}; static u64 hS[40][MAXS];
  for(int t=0;t<NT;t++){ for(int i=0;i<MAXS;i++){hs[i]+=acc[t].hs[i]; for(int b=0;b<40;b++)hS[b][i]+=acc[t].hS[b][i];} }
  FILE*f;
  f=fopen("data/runhist_S.csv","w"); fprintf(f,"bits,runlen,count\n"); for(int b=0;b<40;b++)for(int l=0;l<4096;l++){u64 c=0;for(int t=0;t<NT;t++)c+=acc[t].runH[b][l]; if(c)fprintf(f,"%d,%d,%llu\n",b,l,(unsigned long long)c);} fclose(f);
  f=fopen("data/hist_sigma.csv","w"); fprintf(f,"sigma,count\n"); for(int i=0;i<MAXS;i++) if(hs[i]) fprintf(f,"%d,%llu\n",i,(unsigned long long)hs[i]); fclose(f);
  f=fopen("data/hist_S_by_bits.csv","w"); fprintf(f,"bits,S,count\n"); for(int b=0;b<40;b++)for(int i=0;i<MAXS;i++) if(hS[b][i]) fprintf(f,"%d,%d,%llu\n",b,i,(unsigned long long)hS[b][i]); fclose(f);
  f=fopen("data/long_runs.csv","w"); fprintf(f,"start,len,S\n"); for(int t=0;t<NT;t++)for(int i=0;i<acc[t].nlr;i++)fprintf(f,"%llu,%llu,%llu\n",(unsigned long long)acc[t].lr[i][0],(unsigned long long)acc[t].lr[i][1],(unsigned long long)acc[t].lr[i][2]); fclose(f);
  const char*names[]={"records_S.csv","records_Std.csv","records_sigma.csv","records_ratio.csv"};
  for(int k=0;k<4;k++){
    // gather
    Rec*all=malloc(sizeof(Rec)*4096*NT); int na=0;
    for(int t=0;t<NT;t++){ Rec*r; int nr; if(k==0){r=acc[t].recS;nr=acc[t].nrecS;} else if(k==1){r=acc[t].recStd;nr=acc[t].nrecStd;} else if(k==2){r=acc[t].recSig;nr=acc[t].nrecSig;} else {r=acc[t].recRatio;nr=acc[t].nrecRatio;}
      for(int i=0;i<nr;i++) all[na++]=r[i]; }
    for(int i=0;i<na;i++)for(int j=i+1;j<na;j++) if(all[j].n<all[i].n){Rec x=all[i];all[i]=all[j];all[j]=x;}
    char path[64]; snprintf(path,64,"data/%s",names[k]); f=fopen(path,"w"); fprintf(f,"n,value\n");
    double best=-1; for(int i=0;i<na;i++){ double v=(k==3)?(double)all[i].v/log((double)all[i].n):all[i].v; if(v>best){best=v; fprintf(f,"%llu,%d\n",(unsigned long long)all[i].n,all[i].v);} }
    fclose(f); free(all);
  }
  // runs
  u64 br=0,bs=0;int bv=0; u64 brS=0,bsS=0;int bvS=0; u64 brG=0,bsG=0;int bvG=0;
  for(int t=0;t<NT;t++){ if(acc[t].bestrun>br){br=acc[t].bestrun;bs=acc[t].bestrunstart;bv=acc[t].bestrunval;}
    if(acc[t].bestrunStd>brS){brS=acc[t].bestrunStd;bsS=acc[t].bestrunstartStd;bvS=acc[t].bestrunvalStd;}
    if(acc[t].bestSigRun>brG){brG=acc[t].bestSigRun;bsG=acc[t].bestSigRunStart;bvG=acc[t].bestSigRunVal;} }
  f=fopen("data/scan_summary.txt","w");
  fprintf(f,"NB=%d N=%llu time=%.1fs\nlongest equal total-T-steps run (within chunks): len=%llu start=%llu value=%d\nlongest equal standard-steps run: len=%llu start=%llu value=%d\nlongest equal sigma run: len=%llu start=%llu sigma=%d\n",NB,(unsigned long long)N,omp_get_wtime()-t0,
    (unsigned long long)br,(unsigned long long)bs,bv,(unsigned long long)brS,(unsigned long long)bsS,bvS,(unsigned long long)brG,(unsigned long long)bsG,bvG);
  fclose(f);
  printf("done %.1fs\n",omp_get_wtime()-t0); return 0; }
