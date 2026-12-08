// Max-excursion records for standard Collatz map (odd: 3n+1). Odd n in [1,2^NB).
// build: gcc -O3 -march=native -fopenmp -o peak peak.c -lm
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <math.h>
#include <omp.h>
typedef unsigned __int128 u128; typedef uint64_t u64;
#define TB 24
#define TN (1u<<TB)
static u64 *pt;
typedef struct{u64 n; u128 pk;} R;
typedef struct{ R pk[2048]; int npk; u128 bestpk; R rat[2048]; int nrat; double bestrat; R lg[2048]; int nlg; double bestlg; R sq[2048]; int nsq; double bestsq;} Acc;
static double ld(u128 x){ return (double)x; }
int main(int argc,char**argv){
  int NB=argc>1?atoi(argv[1]):28; u64 N=1ull<<NB;
  pt=malloc(8ull*TN); pt[1]=4; pt[0]=0; // standard: 1->4->2->1, peak 4
  for(u64 n=2;n<TN;n++){ u64 m=n,pk=n; while(m>=n){ if(m&1){m=3*m+1; if(m>pk)pk=m;} else m>>=1; } pt[n]=pk>pt[m]?pk:pt[m]; }
  int NT=omp_get_max_threads(); Acc*acc=calloc(NT,sizeof(Acc)); u64 CH=1ull<<18; u64 nch=N/CH;
  double t0=omp_get_wtime();
  #pragma omp parallel for schedule(dynamic,1)
  for(u64 c=0;c<nch;c++){ Acc*A=&acc[omp_get_thread_num()]; u64 lo=c*CH,hi=lo+CH;
    for(u64 n=lo|1;n<hi;n+=2){ if(n==1)continue;
      u128 pk; if(n<TN) pk=pt[n]; else { u128 m=n; pk=n; while(m>=TN){ if(m&1){m=3*m+1; if(m>pk)pk=m;} else m>>=1;} if(pt[m]>pk)pk=pt[m]; }
      if(pk>A->bestpk){A->bestpk=pk; if(A->npk<2048){A->pk[A->npk].n=n;A->pk[A->npk].pk=pk;A->npk++;}}
      double r=ld(pk)/n; if(r>A->bestrat){A->bestrat=r; if(A->nrat<2048){A->rat[A->nrat].n=n;A->rat[A->nrat].pk=pk;A->nrat++;}}
      if(n>=3){ double l=log(ld(pk))/log((double)n); if(l>A->bestlg){A->bestlg=l; if(A->nlg<2048){A->lg[A->nlg].n=n;A->lg[A->nlg].pk=pk;A->nlg++;}} }
      double q=ld(pk)/((double)n*(double)n); if(q>A->bestsq){A->bestsq=q; if(A->nsq<2048){A->sq[A->nsq].n=n;A->sq[A->nsq].pk=pk;A->nsq++;}}
    } }
  const char*nm[]={"peak_records.csv","peak_ratio_records.csv","peak_logratio_records.csv","peak_over_n2_records.csv"};
  for(int k=0;k<4;k++){ R*all=malloc(sizeof(R)*2048*NT); int na=0;
    for(int t=0;t<NT;t++){ R*r=k==0?acc[t].pk:k==1?acc[t].rat:k==2?acc[t].lg:acc[t].sq; int nr=k==0?acc[t].npk:k==1?acc[t].nrat:k==2?acc[t].nlg:acc[t].nsq; for(int i=0;i<nr;i++)all[na++]=r[i]; }
    for(int i=0;i<na;i++)for(int j=i+1;j<na;j++)if(all[j].n<all[i].n){R x=all[i];all[i]=all[j];all[j]=x;}
    char p[96]; snprintf(p,96,"data/%s",nm[k]); FILE*f=fopen(p,"w"); fprintf(f,"n,peak\n"); double best=-1;
    for(int i=0;i<na;i++){ double v= k==0?ld(all[i].pk): k==1?ld(all[i].pk)/all[i].n : k==2?log(ld(all[i].pk))/log((double)all[i].n) : ld(all[i].pk)/((double)all[i].n*all[i].n);
      if(v>best){best=v; fprintf(f,"%llu,%llu\n",(unsigned long long)all[i].n,(unsigned long long)all[i].pk);} }
    fclose(f); }
  printf("done %.1fs\n",omp_get_wtime()-t0); return 0; }
