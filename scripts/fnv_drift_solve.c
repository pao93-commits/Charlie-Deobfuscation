// fnv_drift_solve.c -- CONSTRUCTIVE preimages for the double-drifted FNV-1a.
//
// drift(h,b) = fmod((double)(uint32)(h^b) * 16777619.0, 2^32). For a state X
// the product X*P is an integer rounded to the nearest double multiple of
// 2^s (s>=0); the low ~3 bits may shift, so drift(h,b)==t implies
// (h^b) == (t-delta)*Pinv mod 2^32 for some small delta.
//
// Names built as 3 lowercase letters + 2 raw bytes: chain(prefix)=h4; for
// every b1, h1=drift(h4,b1); match h1's high 24 bits against the per-target
// candidate X2 set; verify by direct computation; emit name.
#include <stdio.h>
#include <stdint.h>
#include <math.h>
#include <string.h>
#include <stdlib.h>

#define P 16777619u
#define OFF 2166136261u
#define FIN 1130359231u

static inline uint32_t drift(uint32_t h, uint8_t b) {
    double hd = (double)(uint32_t)(h ^ b);
    double prod = hd * (double)P;
    return (uint32_t)fmod(prod, 4294967296.0);
}

static inline uint32_t chain(const uint8_t *s, int len) {
    uint32_t h = OFF;
    for (int i = 0; i < len; i++) h = drift(h, s[i]);
    return h;
}

// modular inverse of P mod 2^32 (P odd)
static uint32_t invP(void) {
    uint32_t inv = 1;
    for (int i = 0; i < 32; i++) inv *= 2 - P * inv; // Newton, mod 2^32
    return inv;
}

int main(int argc, char **argv) {
    int T = argc - 1;
    uint32_t *targets = malloc(T * sizeof(uint32_t));
    for (int i = 0; i < T; i++) targets[i] = (uint32_t)strtoul(argv[i + 1], NULL, 10);

    uint32_t ip = invP();
    // per-target candidate low-byte patterns: X2 = ((t-delta)*invP) mod 2^32
    static uint32_t X2[64][64];
    static int NX[64];
    for (int t = 0; t < T; t++) {
        uint32_t pre = targets[t] ^ FIN;
        int n = 0;
        for (int d = -24; d <= 24; d++) {
            uint32_t v = (uint32_t)((int64_t)pre - d) * ip;
            // dedupe by high bits
            int dup = 0;
            for (int i = 0; i < n; i++) if ((X2[t][i] >> 8) == (v >> 8)) dup = 1;
            if (!dup) X2[t][n++] = v;
        }
        NX[t] = n;
    }

    uint8_t name[8];
    int foundAll = 1;
    for (int t = 0; t < T; t++) {
        int ok = 0;
        for (int r1 = 0; r1 < 256 && !ok; r1++)
        for (int r2 = 0; r2 < 256 && !ok; r2++)
        for (int lt = 0; lt < 26 && !ok; lt++) {
            name[0] = (uint8_t)r1; name[1] = (uint8_t)r2; name[2] = (uint8_t)('a' + lt);
            uint32_t h4 = chain(name, 3);
            for (int b1 = 0; b1 < 256 && !ok; b1++) {
                uint32_t h1 = drift(h4, b1);
                uint32_t h1hi = h1 >> 8;
                for (int i = 0; i < NX[t] && !ok; i++) {
                    if ((X2[t][i] >> 8) == h1hi) {
                        uint8_t b2 = (uint8_t)((h1 & 0xFF) ^ (X2[t][i] & 0xFF));
                        uint32_t got = drift(h1, b2) ^ FIN;
                        if (got == targets[t]) {
                            name[3] = (uint8_t)b1; name[4] = b2;
                            printf("HIT %u -> \"", targets[t]);
                            for (int k = 0; k < 6; k++) {
                                uint8_t ch = name[k];
                                if (ch == '"' || ch == '\\') printf("\\%c", ch);
                                else if (ch >= 32 && ch < 127) printf("%c", ch);
                                else printf("\\%d", ch);
                            }
                            printf("\"\n");
                            fflush(stdout);
                            ok = 1;
                        }
                    }
                }
            }
        }
        if (!ok) { printf("MISS %u\n", targets[t]); foundAll = 0; }
    }
    return foundAll ? 0 : 1;
}
