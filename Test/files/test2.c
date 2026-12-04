#include <stdio.h>
#include <stdlib.h>
#include "../../src/aheap.h"

int main(void)
{
    char text[] = "Error!";
	int *ptr;
    int reqs = sizeof(int);
    malloc_int(&ptr , reqs , text);
    *ptr = 2026;
    printf("%d\n", *ptr);
    auto_free(&ptr);
    return 0;
}