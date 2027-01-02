/* settled white runs on left diagonals past the D_53207 period doubling.
   Diagonals computed directly by the diagonal recurrence, bit-packed (64 times per word):
     D_{m+2}(t+1) = D_m(t) XOR (D_{m+1}(t) OR D_{m+2}(t))
   with D_m(0) = 0 for m >= 1 (single seed), D_0(0) = 1.
   Only three diagonals are kept in memory (rolling).
   usage: ./diag JMAX T OUTPREFIX
   Writes OUTPREFIX_rows.jsonl (one line per diagonal) and OUTPREFIX_ckpt.json (progress).
*/
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <time.h>

static int JMAX; static long T; static long W; /* words */

static inline int getb(const uint64_t *a, long t){ return (a[t>>6] >> (t&63)) & 1; }

/* c = D_{m+2} from a = D_m, b = D_{m+1}; c[0] = 0 */
static void next_diag(const uint64_t *a, const uint64_t *b, uint64_t *c){
  memset(c, 0, W * 8);
  for (long t = 0; t < T; t++){
    int v = getb(a,t) ^ (getb(b,t) | getb(c,t));
    long u = t + 1;
    if (u <= T && v) c[u>>6] |= 1ULL << (u&63);
  }
}

static long least_period(const uint64_t *d, long lo, long hi, long maxp){
  for (long p = 1; p <= maxp; p++){
    int ok = 1;
    for (long t = lo; t + p <= hi; t++){
      if (getb(d,t) != getb(d,t+p)) { ok = 0; break; }
    }
    if (ok) return p;
  }
  return -1;
}

static long onset_of(const uint64_t *d, long p){
  for (long t = T - p - 1; t >= 0; t--)
    if (getb(d,t) != getb(d,t+p)) return t + 1;
  return 0;
}

int main(int argc, char **argv){
  if (argc < 4) { fprintf(stderr, "usage: diag JMAX T OUTPREFIX\n"); return 1; }
  JMAX = atoi(argv[1]); T = atol(argv[2]);
  W = (T + 66) / 64 + 1;
  char fn[512];
  snprintf(fn, sizeof fn, "%s_rows.jsonl", argv[3]);
  FILE *out = fopen(fn, "w");
  uint64_t *a = calloc(W, 8), *b = calloc(W, 8), *c = calloc(W, 8);
  if (!a || !b || !c || !out) { fprintf(stderr, "alloc\n"); return 2; }
  for (long t = 0; t <= T; t++) a[t>>6] |= 1ULL << (t&63);
  for (long t = 1; t <= T; t++) b[t>>6] |= 1ULL << (t&63);
  time_t t0 = time(NULL), last = t0;
  for (int j = 0; j <= JMAX; j++){
    const uint64_t *d;
    if (j >= 2) { next_diag(a, b, c); }
    d = (j == 0) ? a : (j == 1) ? b : c;
    long lo = T / 2;
    long p = least_period(d, lo, T, T / 8);
    long s = p > 0 ? onset_of(d, p) : -1;
    int ev_white = 1;
    long settled = -1;
    char word[80]; word[0] = 0;
    if (p > 0) {
      for (long i = 0; i < p && i < 79; i++) word[i] = getb(d, s + i) ? '1' : '0';
      word[p < 79 ? p : 79] = 0;
      for (long i = 0; i < p; i++) if (getb(d, s + i)) { ev_white = 0; break; }
      if (!ev_white) {
        long best = 0, cur = 0;
        for (long i = 0; i < 2 * p; i++) {
          if (!getb(d, s + (i % p))) { cur++; if (cur > best) best = cur; } else cur = 0;
        }
        settled = best > p ? p : best;
      }
    }
    long lead = 0; while (lead <= T && !getb(d, lead)) lead++;
    long best_tr = 0, cur = 0;
    for (long t = 0; t <= T; t++) {
      if (!getb(d, t)) { cur++; if (t - cur + 1 < s && cur > best_tr) best_tr = cur; }
      else cur = 0;
    }
    double periods_after = p > 0 ? (double)(T - s + 1) / p : 0;
    fprintf(out, "{\"j\": %d, \"period\": %ld, \"onset\": %ld, \"ev_white\": %s, \"settled_cyclic\": %ld, \"leading_white\": %ld, \"transient\": %ld, \"periods_after_onset\": %.1f, \"word\": \"%s\"}\n",
            j, p, s, ev_white ? "true" : "false", settled, lead, best_tr, periods_after, word);
    if (j >= 2) { uint64_t *tmp = a; a = b; b = c; c = tmp; }
    time_t now = time(NULL);
    if (now - last >= 60 || j == JMAX) {
      fflush(out);
      snprintf(fn, sizeof fn, "%s_ckpt.json", argv[3]);
      FILE *ck = fopen(fn, "w");
      fprintf(ck, "{\"last_j\": %d, \"JMAX\": %d, \"T\": %ld, \"elapsed_s\": %ld}\n", j, JMAX, T, (long)(now - t0));
      fclose(ck);
      last = now;
    }
  }
  fclose(out);
  return 0;
}
