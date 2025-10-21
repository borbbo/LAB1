#include <stdio.h>
#include <stdlib.h>
#include <dlfcn.h>
#include "calc.h"

int main() {
    void *handle;
    int (*add_func)(int, int);
    int (*subtract_func)(int, int);
    int (*multiply_func)(int, int);
    double (*divide_func)(int, int);
    char *error;

    int x = 10;
    int y = 5;

    handle = dlopen("./libcalc.so", RTLD_LAZY);
    if (!handle) {
        fprintf(stderr, "%s\n", dlerror());
        exit(EXIT_FAILURE);
    }
    dlerror();

    add_func = dlsym(handle, "add");
    error = dlerror();
    if (error != NULL) { fprintf(stderr, "%s\n", error); dlclose(handle); exit(EXIT_FAILURE); }

    subtract_func = dlsym(handle, "subtract");
    error = dlerror();
    if (error != NULL) { fprintf(stderr, "%s\n", error); dlclose(handle); exit(EXIT_FAILURE); }

    multiply_func = dlsym(handle, "multiply");
    error = dlerror();
    if (error != NULL) { fprintf(stderr, "%s\n", error); dlclose(handle); exit(EXIT_FAILURE); }

    divide_func = dlsym(handle, "divide");
    error = dlerror();
    if (error != NULL) { fprintf(stderr, "%s\n", error); dlclose(handle); exit(EXIT_FAILURE); }

    printf("%d + %d = %d\n", x, y, add_func(x, y));
    printf("%d - %d = %d\n", x, y, subtract_func(x, y));
    printf("%d * %d = %d\n", x, y, multiply_func(x, y));
    printf("%d / %d = %f\n", x, y, divide_func(x, y));
    printf("%d / %d = %f\n", x, 0, divide_func(x, 0));

    dlclose(handle);
    return 0;
}
