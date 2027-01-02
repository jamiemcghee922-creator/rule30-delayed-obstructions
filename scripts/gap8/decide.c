/* Decision: from a start state follow B; stop at the seed-edge state ffffffff (COMPATIBLE),
   at a repeated state (RULED OUT: the backward path repeats a state before reaching ffffffff;
   a repeated state fixes the whole future orbit, so the path never reaches ffffffff;
   reaching the seed edge is necessary for occurring in the seed),
   or at the step limit (UNDECIDED).
   Visited states of the current walk are kept in a 2^32-bit bitmap (512 MB), cleared by list of visited states.
   Each of the 16 time rotations of the start state is tested. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#define MASK 0xFFFF
static inline uint16_t rotl16(uint16_t x,int k){k&=15;return (uint16_t)(((x<<k)|(x>>(16-k)))&MASK);}
static inline uint32_t bwd(uint32_t s){uint16_t a=s&MASK,b=s>>16;uint16_t c=rotl16(b,15)^(a|b);return (uint32_t)c|((uint32_t)a<<16);}
static inline uint32_t rotstate(uint32_t s,int k){return (uint32_t)rotl16(s&MASK,k)|((uint32_t)rotl16(s>>16,k)<<16);}
static inline int get(uint8_t*b,uint32_t s){return (b[s>>3]>>(s&7))&1;}
static inline void set(uint8_t*b,uint32_t s){b[s>>3]|=(uint8_t)(1u<<(s&7));}

int main(int argc,char**argv){
  uint64_t limit = argc>2 ? strtoull(argv[2],NULL,10) : 5000000000ULL;
  uint8_t *vis=calloc(1ULL<<29,1);
  if(!vis){fprintf(stderr,"alloc failed\n");return 2;}
  FILE *in=fopen(argv[1],"r");
  char name[128]; unsigned st;
  printf("[\n"); int first=1;
  while(fscanf(in,"%127s %x",name,&st)==2){
    for(int k=0;k<16;k++){
      uint32_t s=rotstate(st,k);
      uint64_t n=0; const char*res="UNDECIDED"; uint64_t at=0; uint32_t rep=0;
      /* step 0 state is the profile itself */
      uint64_t steps=0;
      if(s==0xFFFFFFFFu){res="COMPATIBLE"; at=0;}
      else{
        set(vis,s); n++;
        while(1){
          s=bwd(s); steps++;
          if(s==0xFFFFFFFFu){res="COMPATIBLE"; at=steps; break;}
          if(get(vis,s)){res="RULED OUT"; at=steps; rep=s; break;}
          if(steps>=limit){res="UNDECIDED"; at=steps; break;}
          set(vis,s); n++;
        }
      }
      { uint32_t q=rotstate(st,k); uint64_t m=0; while(get(vis,q)){ vis[q>>3] &= (uint8_t)~(1u<<(q&7)); q=bwd(q); if(++m>steps+2) break; } }
      printf("%s {\"name\": \"%s\", \"rotation\": %d, \"start\": \"%08x\", \"result\": \"%s\", \"steps\": %llu, \"repeat_state\": \"%08x\"}", first?"":",\n", name,k,rotstate(st,k),res,(unsigned long long)at,rep);
      first=0;
      if(k==0 && !strcmp(name,"onlyrot0")) break;
    }
  }
  printf("\n]\n");
  return 0;
}
