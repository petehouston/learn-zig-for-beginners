typedef struct {
    double average;
    int largest;
} Stats;

int stats_calculate(const int *values, int count, Stats *result);
