#include <stdio.h>
#include <stdlib.h>
int main(void) {
    long long n = 30000000;
    long long *composite = malloc((n + 1) * sizeof(long long));
    for (long long k = 0; k <= n; k++) composite[k] = 0;
    long long count = 0;
    for (long long i = 2; i <= n; i++) {
        if (composite[i] == 0) {
            count++;
            for (long long j = i * i; j <= n; j += i) composite[j] = 1;
        }
    }
    printf("%lld\n", count);
    free(composite);
    return 0;
}
