/* Brute-force M(L) for small L, pinned hidden-boundary model and unconstrained model.
   Independent of builder code. Right cone: driver a(t)=x(t,1), boundary r(t)=x(t,2).
   Pinned model: a history is the driver a(0..L-2) plus a pin value for r(t) at each t<L-1 with a(t)=0.
   Two pin readings: P0 = pin forces r(t)=0; P01 = pin forces r(t) to a chosen value 0 or 1.
   r(L-1) is always free. Unconstrained: max over drivers of number of distinct traces over all initial rows. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>

static int L;
/* simulate cone for given driver bits a[0..L-1] (a[L-1] unused) and initial row bits init[0..L-1] = x(0,2..L+1).
   returns trace r(0..L-1) as integer, bit t = r(t). */
static unsigned trace_of(const int *a, unsigned init) {
    int cur[40];
    for (int j = 0; j < L; j++) cur[j] = (init >> j) & 1; /* cur[j] = x(t, j+2) */
    unsigned r = 0;
    for (int t = 0; t < L; t++) {
        r |= (unsigned)cur[0] << t;
        int nxt[40];
        int width = L - t; /* cells j=2..L+1-t -> indices 0..L-t-1 */
        for (int j = 0; j < width - 1; j++) {
            int left = (j == 0) ? a[t] : cur[j-1];
            int right = cur[j+1];
            nxt[j] = left ^ (cur[j] | right);
        }
        for (int j = 0; j < width - 1; j++) cur[j] = nxt[j];
    }
    return r;
}

int main(int argc, char **argv) {
    int Lmax = argc > 1 ? atoi(argv[1]) : 8;
    printf("L  M_pinned_P0  M_pinned_P01  M_unconst\n");
    for (L = 1; L <= Lmax; L++) {
        int nd = L - 1; /* driver length a(0..L-2) */
        long bestP0 = 0, bestP01 = 0, bestU = 0;
        int ndrv = 1 << nd;
        int nrows = 1 << L;
        /* traces[driver][row] */
        unsigned *tr = malloc(sizeof(unsigned) * (size_t)ndrv * nrows);
        for (int d = 0; d < ndrv; d++) {
            int a[40] = {0};
            for (int t = 0; t < nd; t++) a[t] = (d >> t) & 1;
            unsigned seen[1 << 0]; (void)seen;
            for (int row = 0; row < nrows; row++) tr[(size_t)d * nrows + row] = trace_of(a, row);
        }
        /* unconstrained */
        for (int d = 0; d < ndrv; d++) {
            /* distinct traces: use bitmap over 2^L traces */
            unsigned char *bm = calloc(1 << L, 1);
            long cnt = 0;
            for (int row = 0; row < nrows; row++) {
                unsigned v = tr[(size_t)d * nrows + row];
                if (!bm[v]) { bm[v] = 1; cnt++; }
            }
            if (cnt > bestU) bestU = cnt;
            free(bm);
        }
        /* pinned: for each driver, zero positions among t<L-1 */
        for (int d = 0; d < ndrv; d++) {
            int a[40] = {0};
            int zpos[40], nz = 0;
            for (int t = 0; t < nd; t++) { a[t] = (d >> t) & 1; if (a[t] == 0) zpos[nz++] = t; }
            /* P0: pins force r=0 at zero positions. compatible traces are those produced by some row AND with r(t)=0 at those t.
               The history pins r there, so traces compatible = traces realised by rows that satisfy the pins. */
            {
                unsigned char *bm = calloc(1 << L, 1);
                long cnt = 0;
                for (int row = 0; row < nrows; row++) {
                    unsigned v = tr[(size_t)d * nrows + row];
                    int ok = 1;
                    for (int i = 0; i < nz; i++) if ((v >> zpos[i]) & 1) { ok = 0; break; }
                    if (ok && !bm[v]) { bm[v] = 1; cnt++; }
                }
                if (cnt > bestP0) bestP0 = cnt;
                free(bm);
            }
            /* P01: each zero position can be pinned to 0 or 1: 2^nz histories */
            for (int pv = 0; pv < (1 << nz); pv++) {
                unsigned char *bm = calloc(1 << L, 1);
                long cnt = 0;
                for (int row = 0; row < nrows; row++) {
                    unsigned v = tr[(size_t)d * nrows + row];
                    int ok = 1;
                    for (int i = 0; i < nz; i++) if (((v >> zpos[i]) & 1) != ((pv >> i) & 1)) { ok = 0; break; }
                    if (ok && !bm[v]) { bm[v] = 1; cnt++; }
                }
                if (cnt > bestP01) bestP01 = cnt;
                free(bm);
            }
        }
        printf("%d  %ld  %ld  %ld\n", L, bestP0, bestP01, bestU);
        free(tr);
    }
    return 0;
}
