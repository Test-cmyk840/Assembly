#include <stdio.h>

int my_function(int a, int b, int c, int d, int e, int f, int g, int h, int i) {
    return a + b + c + d + e + f + g + h + i;
}

int main() {
    int result = my_function(1.1, 2, 3, 4, 5, 6, 7, 8, 9);
    printf("Result: %d\n", result);
    return 0;
}