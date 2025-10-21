#include <stdio.h>
#include "calc.h"

int main() {
    int x = 10;
    int y = 5;
    
    printf("%d + %d = %d\n", x, y, add(x, y));
    printf("%d - %d = %d\n", x, y, subtract(x, y));
    printf("%d * %d = %d\n", x, y, multiply(x, y));
    printf("%d / %d = %f\n", x, y, divide(x, y));

    printf("%d / %d = %f\n", x, 0, divide(x, 0));

    return 0;
}
