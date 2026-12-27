#include "stats.h"
#include <stddef.h>

int stats_calculate(const int *values, int count, Stats *result) {
    if (values == NULL || count <= 0) return -1;

    long sum = 0;
    int largest = values[0];
    for (int i = 0; i < count; i++) {
        sum += values[i];
        if (values[i] > largest) largest = values[i];
    }
    result->average = (double)sum / count;
    result->largest = largest;
    return 0;
}
