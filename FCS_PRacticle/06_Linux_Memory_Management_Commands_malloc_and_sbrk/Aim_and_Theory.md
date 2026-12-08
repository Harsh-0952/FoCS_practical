# 06 Linux Memory Management Commands malloc and sbrk

Experiment 6:
Title of experiment: Linux Memory Management Commands and Memory 
Allocation System Calls
1. Aim of the Experiment
To implement Linux memory management commands (free, vmstat, /proc/meminfo) and the memory  
allocation functions malloc() and sbrk(), and to analyse how memory is allocated and used by a running 
process.
2. Objectives
• To monitor total, used, free and cached memory using free and /proc/meminfo.
• To study virtual memory statistics using vmstat.
• To allocate memory dynamically with malloc() and free().
• To observe the program break with sbrk() and the growth of VmSize and VmRSS of a process.
3. Hardware and Software Requirements
Requirement Details
Operating System Ubuntu Linux 22.04 LTS (virtual machine, 4 GB 
RAM)
Compiler GCC
Tools free, vmstat, procps utilities
4. Theory
Memory management is the function of the operating system that allocates main memory to processes, 
keeps track of used and free memory and reclaims it when a process ends. Linux uses virtual memory: 
every process sees its own contiguous address space which the kernel maps to physical RAM page by  
page (normally 4 KB pages). When RAM is short, rarely used pages are moved to swap space on the disk.
The address space of a process contains the text (code), data, heap, memory-mapped regions and the  
stack. The heap grows upward; its upper end is called the program break.
Dynamic memory allocation
malloc(n) returns a pointer to n bytes of uninitialised memory and free(p) releases it. Internally, glibc  
obtains memory from the kernel using  brk/sbrk (for small requests) or  mmap (for large requests,  
normally above 128 KB). sbrk(n) moves the program break by n bytes and returns the previous break;  
sbrk(0) returns the current break.
Monitoring commands
Command / file Information given
free -h total, used, free, shared, buff/cache and available 
memory, and swap
vmstat processes (r, b), memory (swpd, free, buff, cache), 
swap (si, so), I/O (bi, bo), system (in, cs) and CPU 
(us, sy, id, wa)
/proc/meminfo detailed kernel memory counters (MemTotal, 
MemFree, MemAvailable, Cached, SwapTotal …)
/proc/<pid>/status VmSize (virtual size) and VmRSS (resident set size) 
of a process
5. Procedure
Step 1: free and /proc/meminfo
Figure 6.1: Memory usage displayed by free (kB, human readable, MB with totals) and /proc/meminfo
The system has about 3.8 GiB of RAM of which 1.1 GiB is used. The “available” column (2.4 GiB) is the 
memory that can be given to new programs without swapping, because buffers and cache can be  
reclaimed. Swap is not in use.
Step 2: vmstat
Figure 6.2: Virtual memory statistics using vmstat, vmstat with delay and count, and vmstat -s
vmstat 2 5 prints five reports at two-second intervals. The columns si and so (swap in/out) are zero,  
showing that the system does not need to swap; the id column shows that the CPU is mostly idle.
Step 3: Program using malloc() and free()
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
 
int main()
{
    setbuf(stdout, NULL);
    show("at start");
    printf("Program break (sbrk(0)) = %p\n", sbrk(0));
 
    char *small = malloc(1000);               /* served from the heap (brk) */
    printf("malloc(1000)  returned %p\n", (void *)small);
    printf("Program break after small malloc = %p\n", sbrk(0));
 
    char *big = malloc(100 * 1024 * 1024);    /* large request: mmap */
    printf("malloc(100 MB) returned %p\n", (void *)big);
    show("after malloc(100 MB) - memory reserved but not touched");
 
    memset(big, 1, 100 * 1024 * 1024);        /* touch every page */
    show("after memset - pages are really in RAM");
 
    free(big);
    show("after free(big)");
    free(small);
    return 0;
}
Figure 6.3: VmSize and VmRSS of the process before and after malloc(), memset() and free()
After  malloc(100 MB) the virtual size (VmSize) grows by about 100 MB but the resident size  
(VmRSS) hardly changes because Linux allocates physical pages lazily. Only after memset touches 
every page does VmRSS grow by about 100 MB. After  free the region is returned to the kernel  
(munmap) and both values fall again. The small request is served from the heap, so its address lies close 
to the program break, whereas the large request is mapped far from it.
Step 4: Program using sbrk()
#include <stdio.h>
#include <unistd.h>
 
int main()
{
    void *start = sbrk(0);
    printf("Initial break : %p\n", start);
    void *p = sbrk(4096);               /* grow heap by 4 KB */
    printf("sbrk(4096) returned old break %p\n", p);
    printf("New break     : %p\n", sbrk(0));
    sbrk(-4096);                        /* shrink again */
    printf("After sbrk(-4096): %p\n", sbrk(0));
    return 0;
}
Figure 6.4: Moving the program break with sbrk()
sbrk(4096) returns the old break and moves the break up by 4096 bytes (0x1000); sbrk(-4096) 
restores it. The addresses may differ in every run because Linux randomises the heap start (ASLR).
6. Observations
• free and /proc/meminfo reported the same totals in different units.
• vmstat showed no swapping (si = so = 0) on an idle system.
• malloc() reserves virtual memory; physical memory is used only when the pages are written  
(VmRSS rises after memset).
• sbrk() changed the program break by exactly 4096 bytes.
7. Result
Linux memory management commands were executed and memory allocation with malloc() and sbrk() 
was analysed.
8. Conclusion
Monitoring tools such as free and vmstat show how the system uses RAM and swap, while experiments 
with malloc() and sbrk() show how a process obtains heap memory from the kernel.
9. Precautions
• Free every block obtained with malloc() to avoid memory leaks.
• Do not use a pointer after free() (dangling pointer).
• Do not allocate memory larger than the available RAM + swap during the practical.
10. Common Errors and Troubleshooting
Error / problem Cause and remedy
Segmentation fault Pointer is NULL or invalid; check the value returned by 
malloc().
sbrk deprecated warning sbrk() is marked obsolete in newer systems but still 
works for learning purposes.
vmstat: command not found Install the procps package: sudo apt install procps.
