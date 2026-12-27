#include <stdio.h>

int count_words(const char *text);

int main(void) {
    printf("%d\n", count_words("one more time"));
    printf("%d\n", count_words(NULL));
    return 0;
}
