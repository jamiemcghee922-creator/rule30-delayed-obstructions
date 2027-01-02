/* Compute the kit's frontBound recursion exactly from simulated left diagonals.
   Check onset(j) <= frontBound(j) and frontBound(k) <= 1 + sum_{j<k} (g(j)+1),
   where g(j) is the longest cyclic white run of the eventual period.
   For eventually white diagonals, g(j) is set to 0 (the run length of white tails does not enter
   the hypothesis); the subset choice is reported separately as well.
   usage: ./front JMAX T OUTPREFIX */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <time.h>

static long T, W;
static inline int getb(const uint64_t *a, long t){ return (a[t>>6] >> (t&63)) & 1; }

static uint64_t at(const uint64_t *a, long t) {
  long w = t >> 6; int s = t & 63;
  if (!s) return a[w];
  return (a[w] >> s) | (a[w+1] << (64-s));
}

static void next_diag(const uint64_t *a, const uint64_t *b, uint64_t *c){
  memset(c, 0, W * 8);
  int x = 0;
  for (long t = 0; t < T; t++) {
    x = getb(a,t) ^ (getb(b,t) | x);
    if (x) c[(t+1)>>6] |= 1ULL << ((t+1)&63);
  }
}

/* last t < T-p with d[t] != d[t+p], plus 1 */
static long onset_of(const uint64_t *d, long p){
  long last = T - p - 1;
  if (last < 0) return 0;
  for (long w = last >> 6; w >= 0; w--) {
    long t0 = w << 6;
    uint64_t x = at(d, t0) ^ at(d, t0+p);
    if (w == (last >> 6) && (last & 63) != 63) x &= (1ULL << ((last & 63)+1)) - 1;
    if (x) return t0 + 64 - __builtin_clzll(x);
  }
  return 0;
}

int main(int argc, char **argv){
  if (argc < 4) { fprintf(stderr,"usage: front JMAX T OUTPREFIX\n"); return 1; }
  int J = atoi(argv[1]); T = atol(argv[2]); W = (T+130)/64 + 3;
  uint64_t *d[3];
  for (int i=0;i<3;i++){ d[i]=calloc(W,8); if(!d[i]) return 2; }
  for (long t=0;t<=T;t++) d[0][t>>6] |= 1ULL<<(t&63);
  for (long t=1;t<=T;t++) d[1][t>>6] |= 1ULL<<(t&63);
  char fn[512];
  snprintf(fn,sizeof fn,"%s_front.csv",argv[3]);
  FILE *out=fopen(fn,"w");
  fprintf(out,"j,period,onset,ev_white,cyclic,linear,frontBound,bound,sum_front_lower\n");

  long fb[3]={0,1,0};
  long bound[3]; (void)bound;
  /* fb stored by index mod 3; but fb[j+2] computed when diagonal j+1 is available */
  long sum = 1;       /* 1 + sum_{i<k} (g(i)+1), here updated before printing each k after computing g */
  long sum_white0 = 1;
  long onset_fail=0, bound_fail=0, white_fail=0, overflow=0, wrap_better=0;
  double maxratio=0; int maxratio_k=0;
  long max_fb=0;
  time_t t0=time(NULL);
  /* We process diagonals in order. For diagonal j, fb(j) must already be known. */
  for (int j=0;j<=J;j++){
    uint64_t *cur=d[j%3];
    if (j>=2) next_diag(d[(j-2)%3], d[(j-1)%3], cur);
    long f=fb[j%3];
    if (f>T){ overflow++; break; }

    long p=-1;
    for (long q=1;q<=4096;q*=2){
      int ok=1;
      for (long t=T-4096;t<T;t++) if(getb(cur,t)!=getb(cur,t-q)){ok=0;break;}
      if(ok){p=q;break;}
    }
    if(p<0){ fprintf(stderr,"no period at %d\n",j); return 3; }
    long s=onset_of(cur,p);
    int ew=1;
    int g=0, lin=0, c=0;
    for(long i=0;i<p;i++){
      if(getb(cur,s+i)){ew=0;c=0;} else {c++; if(c>lin)lin=c;}
    }
    if(ew){
      g=0; lin=0;
      for(long t=f;t<=f+p;t++) if(getb(cur,t)){white_fail++;break;}
    } else {
      /* cyclic: locate a black cell, then scan one full period starting after it */
      long b=0; while(!getb(cur,s+b)) b++;
      c=0;
      for(long i=1;i<=p;i++){
        long t=s+(b+i)%p;
        if(!getb(cur,t)){c++; if(c>g)g=c;} else c=0;
      }
      if(g>lin) wrap_better++;
    }
    if(s>f){ onset_fail++; fprintf(stderr,"onset failure j=%d onset=%ld fb=%ld\n",j,s,f); }

    /* sum is the bound for this k = j */
    if(f>sum){ bound_fail++; fprintf(stderr,"bound failure k=%d fb=%ld bound=%ld\n",j,f,sum); }
    if(j>0 && (double)f/j>maxratio){maxratio=(double)f/j; maxratio_k=j;}
    if(f>max_fb)max_fb=f;

    fprintf(out,"%d,%ld,%ld,%d,%d,%d,%ld,%ld,%ld\n",j,p,s,ew,g,lin,f,sum,sum_white0);
    sum += g+1;
    sum_white0 += ew ? 0 : g+1;

    if(j>=1 && j+1<=J){
      /* compute fb(j+1) from D_j, i.e. fb((j-1)+2) */
      long m=fb[(j-1)%3]; if(f>m)m=f;
      long u=m;
      while(u<=T && !getb(cur,u)) u++;
      long nf;
      if(u<=T) nf=u+1;
      else if(ew) nf=m;
      else { overflow++; break; }
      fb[(j+1)%3]=nf;
    }
  }
  fclose(out);
  snprintf(fn,sizeof fn,"%s_front.json",argv[3]);
  FILE *js=fopen(fn,"w");
  fprintf(js,"{\"JMAX\": %d, \"T\": %ld, \"onset_gt_frontBound\": %ld, \"frontBound_gt_sum\": %ld, \"white_gate_black_after_front\": %ld, \"overflow\": %ld, \"diagonals_where_cyclic_gt_linear\": %ld, \"max_frontBound_over_k\": %.6f, \"max_ratio_k\": %d, \"max_frontBound\": %ld, \"elapsed_s\": %ld}\n",
    J,T,onset_fail,bound_fail,white_fail,overflow,wrap_better,maxratio,maxratio_k,max_fb,(long)(time(NULL)-t0));
  fclose(js);
  return (overflow||onset_fail||bound_fail||white_fail)?4:0;
}
