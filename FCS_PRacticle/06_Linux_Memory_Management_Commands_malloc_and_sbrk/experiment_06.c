/* Experiment 6: Linux Memory Management Commands and Memory Allocation System Calls */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>

void show(const char *msg)
{
    char line[256];
    FILE *f = fopen("/proc/self/status", "r");
    printf("--- %s ---\n", msg);
    while (fgets(line, sizeof line, f))
        if (!strncmp(line, "VmSize", 6) || !strncmp(line, "VmRSS", 5))
            printf("%s", line);
    fclose(f);
}

void demo_malloc()
{
    setbuf(stdout, NULL);
    show("at start");
    printf("Program break (sbrk(0)) = %p\n", sbrk(0));

    char *small = malloc(1000);
    printf("malloc(1000) returned %p\n", (void *)small);
    printf("Program break after small malloc = %p\n", sbrk(0));

    char *big = malloc(100 * 1024 * 1024);
    printf("malloc(100 MB) returned %p\n", (void *)big);
    show("after malloc(100 MB) - memory reserved but not touched");

    memset(big, 1, 100 * 1024 * 1024);
    show("after memset - pages are really in RAM");

    free(big);
    show("after free(big)");
    free(small);
}

void demo_sbrk()
{
    void *start = sbrk(0);
    printf("Initial break : %p\n", start);
    void *p = sbrk(4096);
    printf("sbrk(4096) returned old break %p\n", p);
    printf("New break     : %p\n", sbrk(0));
    sbrk(-4096);
    printf("After sbrk(-4096): %p\n", sbrk(0));
}

int main()
{
    demo_malloc();
    demo_sbrk();
    return 0;
}
