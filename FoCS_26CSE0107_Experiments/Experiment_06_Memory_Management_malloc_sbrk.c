/* ============================================================================
 * Experiment 6: Linux Memory Management Commands, malloc() and sbrk()
 * Course: Fundamentals of Computer Science (26CSE0107)
 * Shell Commands: free -h, free -m -t, head -n 6 /proc/meminfo, vmstat 2 5
 * Compile: gcc Experiment_06_Memory_Management_malloc_sbrk.c -o exp6
 * Run:     ./exp6
 * ============================================================================ */

#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>

void show_memory_status(const char *msg) {
    char line[256];
    FILE *f = fopen("/proc/self/status", "r");
    if (!f) return;
    printf("--- %s ---\n", msg);
    while (fgets(line, sizeof(line), f)) {
        if (!strncmp(line, "VmSize", 6) || !strncmp(line, "VmRSS", 5)) {
            printf("%s", line);
        }
    }
    fclose(f);
}

// Step 3: Dynamic Allocation using malloc() and free()
void demo_malloc() {
    printf("=== Part A: malloc() and Virtual vs Resident Memory ===\n");
    setbuf(stdout, NULL);
    show_memory_status("at start");
    printf("Program break (sbrk(0)) = %p\n", sbrk(0));

    char *small = (char *)malloc(1000); // Served from heap (brk)
    printf("malloc(1000) returned %p\n", (void *)small);
    printf("Program break after small malloc = %p\n", sbrk(0));

    size_t size_100mb = 100 * 1024 * 1024;
    char *big = (char *)malloc(size_100mb); // Large request: mmap
    printf("malloc(100 MB) returned %p\n", (void *)big);
    show_memory_status("after malloc(100 MB) - reserved but not touched");

    if (big) {
        memset(big, 1, size_100mb); // Touch every page to map to physical RAM
        show_memory_status("after memset - pages are really in RAM");
        free(big);
        show_memory_status("after free(big)");
    }
    free(small);
}

// Step 4: Moving Program Break with sbrk()
void demo_sbrk() {
    printf("\n=== Part B: Program Break with sbrk() ===\n");
    void *start = sbrk(0);
    printf("Initial break      : %p\n", start);

    void *old_brk = sbrk(4096); // Grow heap by 4 KB
    printf("sbrk(4096) returned: %p\n", old_brk);
    printf("New break          : %p\n", sbrk(0));

    sbrk(-4096); // Shrink heap back
    printf("After sbrk(-4096)  : %p\n", sbrk(0));
}

int main() {
    demo_malloc();
    demo_sbrk();
    return 0;
}
