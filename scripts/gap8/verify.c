/* Independent re-implementation (different code path from decide.c): Floyd tortoise-and-hare cycle detection,
   no bitmap. Reports tail length (mu) and cycle length (lambda), and separately walks the orbit once,
   checking whether the seed-edge state ffffffff occurs before the orbit repeats. */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#define MASK 0xFFFF
static uint16_t rol(uint16_t x,int k){k&=15; if(!k) return x; return (uint16_t)(((x<<k)|(x>>(16-k)))&MASK);}
static uint32_t B(uint32_t s){uint16_t a=s&MASK,b=s>>16; uint16_t c=0; for(int t=0;t<16;t++){int bt=(b>>((t+1)&15))&1; int o=((a>>t)&1)|((b>>t)&1); c|=(uint16_t)((bt^o)<<t);} return (uint32_t)c|((uint32_t)a<<16);}
static uint32_t RS(uint32_t s,int k){return rol(s&MASK,k)|((uint32_t)rol(s>>16,k)<<16);}
int main(int argc,char**argv){
  FILE*in=fopen(argv[1],"r"); char name[128]; unsigned st; int first=1; printf("[\n");
  while(fscanf(in,"%127s %x",name,&st)==2){
    for(int k=0;k<16;k++){
      uint32_t s0=RS(st,k);
      /* Floyd */
      uint32_t tor=B(s0), har=B(B(s0));
      while(tor!=har){tor=B(tor); har=B(B(har));}
      uint64_t mu=0; tor=s0; while(tor!=har){tor=B(tor); har=B(har); mu++;}
      uint64_t lam=1; har=B(tor); while(tor!=har){har=B(har); lam++;}
      /* edge check along the first mu+lam states (indices 0..mu+lam-1 cover tail and one full cycle) */
      int edge=-1; uint32_t s=s0;
      for(uint64_t i=0;i<mu+lam;i++){ if(s==0xFFFFFFFFu){edge=(int)i;break;} s=B(s); }
      uint64_t steps = edge>=0 ? (uint64_t)edge : mu+lam;
      printf("%s {\"name\": \"%s\", \"rotation\": %d, \"start\": \"%08x\", \"result\": \"%s\", \"steps\": %llu, \"tail_length\": %llu, \"cycle_length\": %llu}",
        first?"":",\n", name,k,s0, edge>=0?"COMPATIBLE":"RULED OUT", (unsigned long long)steps,
        (unsigned long long)mu,(unsigned long long)lam);
      first=0;
    }
  }
  printf("\n]\n"); return 0;}
