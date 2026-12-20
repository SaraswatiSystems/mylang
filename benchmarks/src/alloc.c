#include <stdio.h>
#include <stdlib.h>
int main(void) {
    long long rounds = 200, per = 1000000, total = 0;
    for (long long r = 0; r < rounds; r++) {
        long long cap = 0, len = 0;
        long long *v = NULL;
        for (long long i = 0; i < per; i++) {
            if (len == cap) {
                cap = cap == 0 ? 4 : cap * 2;
                v = realloc(v, cap * sizeof(long long));
            }
            v[len++] = i * 3 + r;
        }
        for (long long k = 0; k < per; k++) total += v[k] % 1000;
        free(v);
    }
    printf("%lld\n", total);
    return 0;
}
