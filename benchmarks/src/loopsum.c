#include <stdio.h>
int main(void) {
    long long n = 40000, total = 0;
    for (long long i = 0; i < n; i++)
        for (long long j = 0; j < n; j++)
            total += (i * j) % 7;
    printf("%lld\n", total);
    return 0;
}
