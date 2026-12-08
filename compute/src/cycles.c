// Cycle hunt for generalized maps  T_{q,d}(n) = n/2 (n even), (q n + d)/2 (n odd), q,d odd.
// Starts n in [-L,L]\{0}. Escape if |m|>2^100 (heuristic divergence) or cap steps.
// usage: cycles q dmin dmax L maxsteps   -> CSV lines on stdout
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
typedef __int128 i128;
static i128 qq,dd;
static inline i128 T(i128 n){ return (n&1)? (qq*n+dd)/2 : n/2; }   // n&1 works for negatives in two's complement
static i128 iabs(i128 x){return x<0?-x:x;}
typedef struct{ i128 mn; int len; int odd; i128 g; long basin; } Cyc;
static void pr(i128 x){ char b[64]; int i=63; b[i]=0; int neg=x<0; if(neg)x=-x; if(x==0)b[--i]='0'; while(x){b[--i]='0'+(int)(x%10);x/=10;} if(neg)b[--i]='-'; printf("%s",b+i); }
static i128 gcd(i128 a,i128 b){a=iabs(a);b=iabs(b);while(b){i128 t=a%b;a=b;b=t;}return a;}
int main(int argc,char**argv){
  long q=atol(argv[1]),dmin=atol(argv[2]),dmax=atol(argv[3]),L=atol(argv[4]); int maxsteps=atoi(argv[5]);
  qq=q; i128 LIM=((i128)1)<<100;
  for(long d=dmin; d<=dmax; d++){ if(!(d&1))continue; dd=d;
    Cyc cy[256]; int nc=0; long esc=0,unres=0,tot=0;
    for(long n0=-L;n0<=L;n0++){ if(n0==0)continue; tot++;
      i128 m=n0; int steps=0; int found=0;
      // Brent
      i128 tort=m, hare=T(m); long pw=1,lam=1; int ok=1;
      while(tort!=hare){ if(iabs(hare)>LIM || lam>maxsteps){ok=0;break;} if(pw==lam){tort=hare;pw*=2;lam=0;} hare=T(hare);lam++; }
      if(!ok){ if(iabs(hare)>LIM)esc++; else unres++; continue; }
      // cycle length lam; find min element
      i128 x=tort; i128 mn=x; int odd=0; i128 g=iabs(x); for(int i=0;i<lam;i++){ if(x&1)odd++; if(x<mn && 0)mn=x; if(iabs(x)<iabs(mn)||(iabs(x)==iabs(mn)&&x<mn))mn=x; g=gcd(g,x); x=T(x);} 
      for(int i=0;i<nc;i++) if(cy[i].mn==mn){cy[i].basin++;found=1;break;}
      if(!found && nc<256){cy[nc].mn=mn;cy[nc].len=lam;cy[nc].odd=odd;cy[nc].g=g;cy[nc].basin=1;nc++;}
    }
    printf("SUM,%ld,%ld,%ld,%ld,%ld,%d\n",q,d,tot,esc,unres,nc);
    for(int i=0;i<nc;i++){ printf("CYC,%ld,%ld,",q,d); pr(cy[i].mn); printf(",%d,%d,",cy[i].len,cy[i].odd); pr(cy[i].g); printf(",%ld\n",cy[i].basin); }
  }
  return 0; }
