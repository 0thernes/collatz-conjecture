// Inverse Collatz tree from 1 (standard map). children(m)= 2m ; (m-1)/3 if m%6==4 and m>4.
// per depth d: count[d] (=A005186(d)), branch[d] (nodes m==4 mod 6 w/ extra child), odd[d] (odd nodes)
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <omp.h>
typedef unsigned __int128 u128; typedef uint64_t u64;
#define MAXD 130
static int D;
typedef struct{ u64 cnt[MAXD],br[MAXD],od[MAXD],m3[MAXD][3]; } St;
static void dfs(u128 m,int d,St*s){
  s->cnt[d]++; if(m&1)s->od[d]++; s->m3[d][(int)(m%3)]++;
  if(d==D) return;
  if(m%6==4 && m>4){ s->br[d]++; dfs((m-1)/3,d+1,s); }
  dfs(m*2,d+1,s);
}
typedef struct{u128 m;int d;} Node;
int main(int argc,char**argv){
  D=argc>1?atoi(argv[1]):80; int split=28; if(split>D)split=D;
  // expand to depth split sequentially, collecting frontier
  Node*fr=malloc(sizeof(Node)*20000000); long nf=0; Node*cur=malloc(sizeof(Node)*20000000); long nc=1; cur[0].m=1;cur[0].d=0;
  St base={0};
  for(int d=0;d<split;d++){ // process level d nodes -> record stats, create level d+1
    nf=0; for(long i=0;i<nc;i++){ u128 m=cur[i].m; base.cnt[d]++; if(m&1)base.od[d]++; base.m3[d][(int)(m%3)]++;
      if(m%6==4&&m>4){base.br[d]++; fr[nf].m=(m-1)/3;fr[nf].d=d+1;nf++;} fr[nf].m=m*2;fr[nf].d=d+1;nf++; }
    Node*t=cur;cur=fr;fr=t;nc=nf; }
  // cur holds level `split` nodes
  int NT=omp_get_max_threads(); St*st=calloc(NT,sizeof(St)); double t0=omp_get_wtime();
  #pragma omp parallel for schedule(dynamic,64)
  for(long i=0;i<nc;i++) dfs(cur[i].m,split,&st[omp_get_thread_num()]);
  FILE*f=fopen("data/invtree.csv","w"); fprintf(f,"depth,count,branch_nodes,odd_nodes,mod3_0,mod3_1,mod3_2\n");
  for(int d=0;d<=D;d++){ u64 c=base.cnt[d],b=base.br[d],o=base.od[d],a0=base.m3[d][0],a1=base.m3[d][1],a2=base.m3[d][2]; for(int t=0;t<NT;t++){c+=st[t].cnt[d];b+=st[t].br[d];o+=st[t].od[d];a0+=st[t].m3[d][0];a1+=st[t].m3[d][1];a2+=st[t].m3[d][2];}
    fprintf(f,"%d,%llu,%llu,%llu,%llu,%llu,%llu\n",d,(unsigned long long)c,(unsigned long long)b,(unsigned long long)o,(unsigned long long)a0,(unsigned long long)a1,(unsigned long long)a2); }
  fclose(f); printf("done %.1fs\n",omp_get_wtime()-t0); return 0; }
