#include <stdio.h>
#include <stdlib.h>

#ifndef NDEBUG
#define my_assert(expression) \
    do { \
        if (!(expression)) { \
            fprintf(stderr, "MY Assertion failed: %s, file %s, line %d, function: %s\n", \
                    #expression, __FILE__, __LINE__, __func__); \
            abort(); \
        } \
    } while (0)
#else
#define my_assert(expression) ((void)0)
#endif
