/* d033_arith.c -- exact transcription of the loader's B() decoder:
 * context-mixed range coder + LZ77, from d_1793999488.8057005-033.txt
 *
 * usage: d033_arith <input_compacted.bin> <output.bin> <output_size>
 */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <math.h>

static uint8_t *inp;
static size_t inlen;
static uint64_t Y_, W_;
static long apos_;

static inline uint8_t rd(long i) { return inp[i]; }

/* k(A): decode A raw bits */
static uint32_t kbits(int A_)
{
    uint32_t b = 0;
    for (int D = A_; D >= 1; D--) {
        double wf = (double)W_ / 2.0;
        wf -= fmod(wf, 1.0);
        W_ = (uint64_t)wf;
        b *= 2;
        if (Y_ >= W_) { Y_ -= W_; b += 1; }
        if (W_ <= 16777215ULL) {
            W_ *= 256;
            Y_ = Y_ * 256 + rd(apos_);
            apos_++;
        }
    }
    return b;
}

/* A(tbl, idx): adaptive-probability bit decode (2048 scale) */
static int Adec(uint32_t *tbl, int idx)
{
    uint32_t R = tbl[idx];
    double r = (double)W_ / 2048.0;
    double h = (r - fmod(r, 1.0)) * (double)R;
    int e;
    if ((double)Y_ < h) {
        W_ = (uint64_t)h;
        double rr = (2048.0 - (double)R) / 32.0;
        rr -= fmod(rr, 1.0);
        R = R + (uint32_t)rr;
        e = 0;
    } else {
        W_ -= (uint64_t)h;
        Y_ -= (uint64_t)h;
        double zz = (double)R / 32.0;
        zz -= fmod(zz, 1.0);
        R = R - (uint32_t)zz;
        e = 1;
    }
    tbl[idx] = R;
    if (W_ <= 16777215ULL) {
        W_ *= 256;
        Y_ = Y_ * 256 + rd(apos_);
        apos_++;
    }
    return e;
}

/* H(tree, bits, offset): bit-tree decode */
static uint32_t Hdec(uint32_t *tbl, int bits, uint32_t off)
{
    uint32_t a = 1;
    for (int W = 1; W <= bits; W++)
        a = a * 2 + (uint32_t)Adec(tbl, (int)a);
    return a - off;
}

/* zfun(model, base, bits) */
static uint32_t zfun(uint32_t *tbl, int base, int bits)
{
    uint32_t b = 1, D = 0;
    for (int R = 0; R < bits; R++) {
        uint32_t w2 = (uint32_t)Adec(tbl, base + (int)b);
        b = b * 2 + w2;
        D += w2 * (1u << R);
    }
    return D;
}

/* Ydec(model, matchbyte) */
static uint32_t Ydec(uint32_t *tbl, uint32_t matchbyte)
{
    uint32_t b = 1;
    for (int D = 7; D >= 0; D--) {
        uint32_t R = (matchbyte / (1u << D)) % 2;
        uint32_t D2 = (uint32_t)Adec(tbl, (int)(b + R * 256 + 256));
        uint32_t W2 = b * 2 + D2;
        if (R != D2) {
            b = W2;
            while (b < 256)
                b = b * 2 + (uint32_t)Adec(tbl, (int)b);
            break;
        }
        b = W2;
    }
    return b % 256;
}

#define MAXM 1024
static uint32_t Rsets[8][MAXM];
static uint32_t mb[MAXM], rb[MAXM], hb[MAXM], xb[MAXM], eb[MAXM], Qb[MAXM];
static uint32_t pb[4][MAXM];
static uint32_t gm[MAXM], Jm[MAXM];
static uint32_t Kslot[MAXM], Ks[MAXM], Ku[MAXM], KI[MAXM];
static uint32_t Islot[MAXM], Iu[MAXM], Is[MAXM], In[MAXM];

static uint8_t *out;

static void emit_copy(long o, long U, long C, int *Edef, uint8_t *Eva)
{
    if (C <= U + 1) {
        memcpy(out + o, out + o - U - 1, (size_t)C);
        *Edef = 0;
    } else {
        for (long H3 = 0; H3 < C; H3++) {
            uint8_t b = out[o - U - 1];
            out[o] = b;
            *Edef = 1; *Eva = b;
            o++;
        }
    }
}

int main(int argc, char **argv)
{
    if (argc != 4) { fprintf(stderr, "usage: %s in.bin out.bin outsize\n", argv[0]); return 2; }
    FILE *f = fopen(argv[1], "rb");
    if (!f) { perror("open in"); return 1; }
    fseek(f, 0, SEEK_END); inlen = (size_t)ftell(f); fseek(f, 0, SEEK_SET);
    inp = malloc(inlen + 64);
    memset(inp + inlen, 0, 64);
    if (fread(inp, 1, inlen, f) != inlen) { perror("read"); return 1; }
    fclose(f);

    long q = atol(argv[3]);
    out = calloc((size_t)q + 16, 1);

    Y_ = ((uint64_t)inp[0] * 256 + inp[1]);
    Y_ = Y_ * 256 + inp[2];
    Y_ = Y_ * 256 + inp[3];
    Y_ = Y_ * 256 + inp[4];
    apos_ = 5;
    W_ = 4294967295ULL;

    enum { j_=4, S_=6, v_=64, m_=4, c_=14, t_=4, l_=16, X_=3, w_=3, P_=8,
           T_=8, d_=8, L_=256, US_=2, z_=2048, F_=1024 };
    (void)z_; (void)L_; (void)d_;

    for (int i = 0; i < MAXM; i++) {
        for (int r = 0; r < 8; r++) Rsets[r][i] = F_;
        mb[i] = rb[i] = hb[i] = xb[i] = eb[i] = Qb[i] = F_;
        for (int p = 0; p < 4; p++) pb[p][i] = F_;
        gm[i] = Jm[i] = Kslot[i] = Ks[i] = Ku[i] = KI[i] = F_;
        Islot[i] = Iu[i] = Is[i] = In[i] = F_;
    }

    static const int Wtab[12] = {0, 0, 0, 0, 1, 2, 3, 4, 5, 6, 4, 5};

    long U = 0, y_ = 0, N = 0, V = 0;
    int Edef = 1; uint8_t Eva = 0;      /* E starts 0 (truthy in Lua) */
    long o = 0;
    int M = 0, O = 0;

    while (o < q) {
        if (Adec(mb, M) == 0) {
            /* ---- literal ---- */
            uint32_t D;
            if (Edef) D = Eva;
            else D = (o == 0) ? 0 : out[o - 1];
            uint32_t *set = Rsets[D / 32];
            uint32_t n;
            if (M < 7) {
                n = Hdec(set, 8, 256);
            } else {
                long C2 = o - U;
                n = Ydec(set, (C2 == 0) ? 0 : out[C2 - 1]);
            }
            out[o] = (uint8_t)n;
            Edef = 1; Eva = (uint8_t)n;
            o++;
            M = Wtab[M];
        } else {
            /* ---- match ---- */
            long C = -1;
            if (Adec(rb, M) != 0) {
                /* rep-match family */
                if (Adec(hb, M) == 0) {
                    if (Adec(xb, M) == 0) {
                        /* short rep: length 1, distance U unchanged */
                        C = 1;
                        M = (M < 7) ? 9 : 11;
                    }
                    /* else: C stays -1 -> rep length decode below */
                } else {
                    /* rotate distance stack */
                    long q2;
                    if (Adec(eb, M) == 0) {
                        q2 = y_;
                    } else {
                        if (Adec(Qb, M) == 0) {
                            q2 = N;
                        } else {
                            q2 = V; V = N;
                        }
                        N = y_;
                    }
                    long oldU = U;
                    U = q2; y_ = oldU;
                }
                if (C < 0) {
                    M = (M < 7) ? 8 : 11;
                    long q2;
                    if (Adec(Islot, 1) == 0) {
                        q2 = Hdec(Iu, X_, T_);
                    } else if (Adec(Islot, 2) == 0) {
                        q2 = T_ + Hdec(Is, w_, d_);
                    } else {
                        q2 = 16 + Hdec(In, P_, L_);
                    }
                    C = US_ + q2;
                }
            } else {
                /* new distance */
                long q2;
                if (Adec(Kslot, 1) == 0) {
                    q2 = Hdec(Ks, X_, T_);
                } else if (Adec(Kslot, 2) == 0) {
                    q2 = T_ + Hdec(Ku, w_, d_);
                } else {
                    q2 = 16 + Hdec(KI, P_, L_);
                }
                C = US_ + q2;
                long q3 = C - US_;
                uint32_t X2 = Hdec(pb[(j_ <= q3) ? 3 : (int)q3], S_, v_);
                if (X2 >= (uint32_t)m_) {
                    long qq = (long)(X2 / 2) - 1;
                    uint32_t H2 = X2;
                    X2 = (uint32_t)((2 + X2 % 2) * (1ULL << qq));
                    if (H2 < (uint32_t)c_) {
                        X2 += zfun(gm, (int)(X2 - H2), (int)qq);
                    } else {
                        X2 += kbits((int)(qq - t_)) * (uint32_t)l_ + zfun(Jm, 0, t_);
                    }
                }
                M = (M < 7) ? 7 : 10;
                if (X2 >= (uint32_t)o) { O = 1; break; }
                long oldU = U, oldy = y_, oldN = N;
                U = (long)X2; y_ = oldU; N = oldy; V = oldN;
            }
            /* copy C bytes from distance U */
            if (C <= U + 1) {
                memcpy(out + o, out + o - U - 1, (size_t)C);
                Edef = 0;
                o += C;
            } else {
                for (long H3 = 0; H3 < C; H3++) {
                    uint8_t b = out[o - U - 1];
                    out[o] = b;
                    Edef = 1; Eva = b;
                    o++;
                }
            }
        }
    }

    FILE *g = fopen(argv[2], "wb");
    fwrite(out, 1, (size_t)q, g);
    fclose(g);
    fprintf(stderr, "done: wrote %ld bytes, error_flag=%d, apos=%ld/%zu\n",
            q, O, apos_, inlen);
    return O ? 3 : 0;
}
