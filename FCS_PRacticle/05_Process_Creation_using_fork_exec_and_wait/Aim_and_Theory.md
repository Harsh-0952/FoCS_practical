# 05 Process Creation using fork exec and wait

Experiment 5:
Title of experiment: Process Creation and Management using fork(), exec() and 
wait()
1. Aim of the Experiment
To write C programs that create and manage processes using the system calls fork(), exec() and wait()  
and to study the parent–child relationship and the life cycle of a process in Linux.
2. Objectives
• To create a child process with fork() and distinguish parent and child by the return value.
• To synchronise the parent with the child using wait().
• To load a new program into a process using the exec() family.
• To observe a zombie process and understand the process life cycle.
3. Hardware and Software Requirements
Requirement Details
Operating System Ubuntu Linux 22.04 LTS
Compiler GCC (build-essential)
Editor nano / vi / VS Code
4. Theory
A process is a program in execution. Every process has a unique process id (PID) and a parent process 
id (PPID). The first process started by the kernel is init/systemd with PID 1; all other processes are 
created by existing processes.
System calls
fork() creates a new process (the child) which is a copy of the calling process (the parent). The call  
returns twice: it returns 0 in the child, the child’s PID in the parent and -1 if the creation failed.
exec() family (execl, execlp, execv, execvp …) replaces the memory image of the calling process  
with a new program. The PID remains the same; if exec succeeds it never returns.
wait() suspends the parent until one of its children terminates and collects its exit status. A child that has 
terminated but whose status has not yet been collected is called a zombie; a child whose parent has  
terminated is an orphan and is adopted by init.
Process life cycle
New → Ready → Running → Waiting (blocked) → Terminated. After termination the entry stays in 
the process table as a zombie until the parent calls wait().
5. Procedure
Program 5.1: fork() — parent and child
#include <stdio.h>
#include <unistd.h>
#include <sys/wait.h>
 
int main()
{
    setbuf(stdout, NULL);
    printf("Before fork: PID = %d\n", getpid());
    pid_t pid = fork();
    if (pid < 0) { perror("fork failed"); return 1; }
    if (pid == 0)
        printf("CHILD : PID = %d, Parent PID = %d\n", getpid(), getppid());
    else {
        printf("PARENT: PID = %d, Child PID = %d\n", getpid(), pid);
        wait(NULL);
    }
    return 0;
}
Figure 5.1: Output of fork1.c — the child has a different PID and its parent PID equals the PID of the parent
The line “Before fork” is printed once because it runs before the process is duplicated. After fork() both 
processes continue from the same point; the if condition on the return value lets each of them print  
different lines. The PPID printed by the child equals the PID printed by the parent.
Program 5.2: wait() — parent waits for the child
#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/wait.h>
 
int main()
{
    setbuf(stdout, NULL);
    pid_t pid = fork();
    if (pid == 0) {
        printf("Child  (PID %d): working for 2 seconds...\n", getpid());
        sleep(2);
        printf("Child  (PID %d): exiting with status 5\n", getpid());
        exit(5);
    } else {
        int status;
        printf("Parent (PID %d): waiting for child %d\n", getpid(), pid);
        wait(&status);
        if (WIFEXITED(status))
            printf("Parent: child ended normally, exit status = %d\n", 
WEXITSTATUS(status));
    }
    return 0;
}
Figure 5.2: The parent blocks in wait() until the child terminates and then prints the exit status (5)
Program 5.3: exec() — running another program in the child
#include <stdio.h>
#include <unistd.h>
#include <sys/wait.h>
 
int main()
{
    setbuf(stdout, NULL);
    pid_t pid = fork();
    if (pid == 0) {
        printf("Child  (PID %d): replacing myself with ls -l\n", getpid());
        execlp("ls", "ls", "-l", "fork1.c", "wait1.c", NULL);
        perror("exec failed");
    } else {
        wait(NULL);
        printf("Parent (PID %d): child finished\n", getpid());
    }
    return 0;
}
Figure 5.3: The child process image is replaced by ls -l using execlp()
The text “replacing myself with ls -l” is printed by the child before exec. After execlp() succeeds the child 
no longer executes the C program; it runs ls. Control returns to the parent only after the child ends.
Program 5.4: Zombie process
#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
 
int main()
{
    setbuf(stdout, NULL);
    pid_t pid = fork();
    if (pid == 0) {
        printf("Child  (PID %d) exits immediately\n", getpid());
        exit(0);
    }
    printf("Parent (PID %d) sleeps for 5 s without calling wait()\n", getpid());
    sleep(5);
    return 0;
}
Figure 5.4: The child with state Z (defunct) is a zombie because the parent has not called wait()
The process state Z in the STAT column shows a zombie. It disappears when the parent terminates (after 
5 seconds) and init removes the entry.
6. Observations
• fork() returned 0 in the child and a positive PID in the parent.
• The order of parent and child output may vary because the scheduler decides which runs first;  
wait() fixes the order of termination.
• After exec() the child executed a different program but kept the same PID.
• A terminated child stayed in the process table as a zombie until its parent finished.
7. Result
Programs  using  fork(),  wait()  and  exec()  were  written,  compiled  and  executed,  and  the  process 
relationships and life cycle were observed.
8. Conclusion
fork() and exec() are the basis of how a shell launches programs, and wait() prevents zombie processes by 
collecting the exit status of children.
9. Precautions
• Always check the return value of fork() for errors (-1).
• Call wait() for every child to avoid zombie processes.
• Do not create fork() inside an endless loop — it can exhaust the process table (fork bomb).
10. Common Errors and Troubleshooting
Error / problem Cause and remedy
implicit declaration of function ‘fork’ Header <unistd.h> is missing.
Output order differs from run to run The scheduler decides whether the parent or child runs 
first; use wait() to synchronise.
Output printed twice Buffered output is duplicated by fork(); print with a 
newline or call fflush(stdout) before fork().
