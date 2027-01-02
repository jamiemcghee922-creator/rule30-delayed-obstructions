#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#define MASK 0xFFFF
static inline uint16_t rotl16(uint16_t x,int k){k&=15;return (uint16_t)(((x<<k)|(x>>(16-k)))&MASK);}
static inline uint32_t bwd(uint32_t s){uint16_t a=s&MASK,b=s>>16;uint16_t c=rotl16(b,15)^(a|b);return (uint32_t)c|((uint32_t)a<<16);}
int main(){
  uint8_t *img=calloc(1ULL<<29,1);
  for(uint64_t s=0;s<(1ULL<<32);s++){uint32_t t=bwd((uint32_t)s); img[t>>3]|=1u<<(t&7);}
  uint64_t cnt=0; for(uint64_t i=0;i<(1ULL<<29);i++) cnt+=__builtin_popcount(img[i]);
  printf("image_size %llu\n",(unsigned long long)cnt);
  /* seed edge orbit under backward: does it return? count steps until repeat using bitmap of orbit */
  uint8_t *vis=calloc(1ULL<<29,1);
  uint32_t seed=0xFFFFFFFFu, s=seed; uint64_t k=0;
  while(!((vis[s>>3]>>(s&7))&1)){vis[s>>3]|=1u<<(s&7); s=bwd(s); k++;}
  printf("seed orbit steps until first revisit %llu, revisit state %08x, is seed %d\n",(unsigned long long)k,s,s==seed);
  return 0;}
