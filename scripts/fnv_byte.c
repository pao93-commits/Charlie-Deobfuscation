// fnv_byte.c -- find ANY byte-string preimage (len 5, then 6) for FNV-1a
// (Luraph variant) targets. Prints C-escaped strings for embedding in Luau.
#include <stdio.h>
#include <stdint.h>
#include <string.h>
#include <stdlib.h>

static uint32_t targets[64];
static int found[64];
static int ntargets = 0;

static inline uint32_t fnv_step(uint32_t h, uint8_t b) {
    return (h ^ b) * 16777619u;
}
static inline uint32_t fnv_finish(uint32_t h) {
    return h ^ 1130359231u;
}

static void print_esc(const uint8_t *s, int len) {
    printf("\"");
    for (int i = 0; i < len; i++) {
        uint8_t c = s[i];
        if (c == '"' || c == '\\') printf("\\%c", c);
        else if (c >= 32 && c < 127) printf("%c", c);
        else printf("\\%d", c);
    }
    printf("\"");
}

int main(int argc, char **argv) {
    for (int i = 1; i < argc; i++)
        targets[ntargets++] = (uint32_t)strtoul(argv[i], NULL, 10);

    uint8_t buf[8];
    // length 5 over full byte range, 4 parallel loops unrolled manually
    long long total = 1; for (int i = 0; i < 5; i++) total *= 256;
    for (long long n = 0; n < total; n++) {
        long long x = n;
        for (int i = 0; i < 5; i++) { buf[i] = (uint8_t)(x & 0xFF); x >>= 8; }
        uint32_t h = 2166136261u;
        for (int i = 0; i < 5; i++) h = fnv_step(h, buf[i]);
        h = fnv_finish(h);
        for (int t = 0; t < ntargets; t++) {
            if (!found[t] && h == targets[t]) {
                found[t] = 1;
                printf("LEN5 %u -> ", targets[t]);
                print_esc(buf, 5);
                printf("\n");
                fflush(stdout);
            }
        }
        int all = 1;
        for (int t = 0; t < ntargets; t++) if (!found[t]) all = 0;
        if (all) return 0;
    }
    fprintf(stderr, "len5 done, %d found\n", ntargets);
    // length 6
    total = 1; for (int i = 0; i < 6; i++) total *= 256;
    for (long long n = 0; n < total; n++) {
        long long x = n;
        for (int i = 0; i < 6; i++) { buf[i] = (uint8_t)(x & 0xFF); x >>= 8; }
        uint32_t h = 2166136261u;
        for (int i = 0; i < 6; i++) h = fnv_step(h, buf[i]);
        h = fnv_finish(h);
        for (int t = 0; t < ntargets; t++) {
            if (!found[t] && h == targets[t]) {
                found[t] = 1;
                printf("LEN6 %u -> ", targets[t]);
                print_esc(buf, 6);
                printf("\n");
                fflush(stdout);
            }
        }
        int all = 1;
        for (int t = 0; t < ntargets; t++) if (!found[t]) all = 0;
        if (all) return 0;
    }
    fprintf(stderr, "len6 done, %d found\n", ntargets);
    return 1;
}
