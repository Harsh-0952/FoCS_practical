/* ============================================================================
 * Experiment 5: Process Creation and Management using fork(), exec() and wait()
 * Course: Fundamentals of Computer Science (26CSE0107)
 * Compile: gcc Experiment_05_Process_Creation_fork_exec_wait.c -o exp5
 * Run:     ./exp5
 * ============================================================================ */

#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/wait.h>

// Program 5.1: fork() - Parent and Child
void demo_fork() {
    printf("\n--- 5.1: fork() Demo ---\n");
    setbuf(stdout, NULL);
    printf("Before fork: PID = %d\n", getpid());

    pid_t pid = fork();
    if (pid < 0) {
        perror("fork failed");
        return;
    }
    if (pid == 0) {
        printf("CHILD:  PID = %d, Parent PID = %d\n", getpid(), getppid());
        exit(0);
    } else {
        printf("PARENT: PID = %d, Child PID = %d\n", getpid(), pid);
        wait(NULL);
    }
}

// Program 5.2: wait() - Parent waits for Child exit status
void demo_wait() {
    printf("\n--- 5.2: wait() Demo ---\n");
    setbuf(stdout, NULL);
    pid_t pid = fork();

    if (pid == 0) {
        printf("Child (PID %d): working for 2 seconds...\n", getpid());
        sleep(2);
        printf("Child (PID %d): exiting with status 5\n", getpid());
        exit(5);
    } else {
        int status;
        printf("Parent (PID %d): waiting for child %d\n", getpid(), pid);
        wait(&status);
        if (WIFEXITED(status)) {
            printf("Parent: child ended normally, exit status = %d\n", WEXITSTATUS(status));
        }
    }
}

// Program 5.3: exec() - Running another program in the Child
void demo_exec() {
    printf("\n--- 5.3: exec() Demo ---\n");
    setbuf(stdout, NULL);
    pid_t pid = fork();

    if (pid == 0) {
        printf("Child (PID %d): replacing myself with ls -l\n", getpid());
        execlp("ls", "ls", "-l", NULL);
        perror("exec failed");
        exit(1);
    } else {
        wait(NULL);
        printf("Parent (PID %d): child finished\n", getpid());
    }
}

// Program 5.4: Zombie Process Demonstration
void demo_zombie() {
    printf("\n--- 5.4: Zombie Process Demo ---\n");
    setbuf(stdout, NULL);
    pid_t pid = fork();

    if (pid == 0) {
        printf("Child (PID %d) exits immediately (becomes zombie until parent finishes)\n", getpid());
        exit(0);
    } else {
        printf("Parent (PID %d) sleeps for 3s without calling wait()...\n", getpid());
        sleep(3);
        wait(NULL); // Reap child after demo
        printf("Parent: reaped child process.\n");
    }
}

int main() {
    demo_fork();
    demo_wait();
    demo_exec();
    demo_zombie();
    return 0;
}
