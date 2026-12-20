#include <stdio.h>
#include <stdlib.h>
int main(void) {
    long long n = 80000, x = 12345;
    long long *v = malloc(n * sizeof(long long));
    for (long long i = 0; i < n; i++) {
        x = (x * 1103515245 + 12345) % 2147483648LL;
        v[i] = x % 1000;
    }
    for (long long a = 1; a < n; a++) {
        long long key = v[a], b = a - 1;
        while (b >= 0 && v[b] > key) { v[b + 1] = v[b]; b--; }
        v[b + 1] = key;
    }
    long long check = 0;
    for (long long c = 0; c < n; c++) check += v[c] * (c % 10 + 1);
    printf("%lld\n%lld\n%lld\n", check, v[0], v[n - 1]);
    free(v);
    return 0;
}
