
#include <stdio.h>
#include <stdlib.h>
#include <omp.h>
/* Large-array copy b[i] = a[i]; bandwidth counts bytes read + bytes written. */
int main(int argc, char **argv) {
    size_t bytes = argc > 1 ? strtoull(argv[1], 0, 10) : (1ULL << 30);
    int reps = argc > 2 ? atoi(argv[2]) : 10;
    size_t n = bytes / sizeof(double);
    double *a = aligned_alloc(64, n * sizeof(double)), *b = aligned_alloc(64, n * sizeof(double));
    #pragma omp parallel for schedule(static)
    for (size_t i = 0; i < n; i++) { a[i] = (double)(i & 1023); b[i] = 0.0; }
    double best = 1e30, sum = 0.0;
    for (int r = 0; r < reps; r++) {
        double t0 = omp_get_wtime();
        #pragma omp parallel for schedule(static)
        for (size_t i = 0; i < n; i++) b[i] = a[i];
        double t = omp_get_wtime() - t0;
        if (t < best) best = t;
        sum += b[(r * 7919) % n];
    }
    printf("threads=%d array_bytes=%zu best_s=%.6f GBps=%.3f check=%.1f\n",
           omp_get_max_threads(), n * sizeof(double), best, 2.0 * n * sizeof(double) / best / 1e9, sum);
    return 0;
}
