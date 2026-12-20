#include <stdio.h>
int main(void) {
    long long limit = 4000000, total = 0, best = 0, best_n = 0;
    for (long long n = 1; n < limit; n++) {
        long long m = n, steps = 0;
        while (m != 1) {
            if (m % 2 == 0) m = m / 2; else m = 3 * m + 1;
            steps++;
        }
        total += steps;
        if (steps > best) { best = steps; best_n = n; }
    }
    printf("%lld\n%lld\n%lld\n", total, best_n, best);
    return 0;
}
