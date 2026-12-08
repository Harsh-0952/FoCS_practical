/* Experiment 5: Process Creation and Management using fork(), exec() and wait() */

/* --- Program 5.1: fork() - parent and child --- */
#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/wait.h>

void demo_fork()
{
    setbuf(stdout, NULL);
    printf("Before fork: PID = %d\n", getpid());
    pid_t pid = fork();
    if (pid < 0) { perror("fork failed"); exit(1); }
    if (pid == 0)
        printf("CHILD : PID = %d, Parent PID = %d\n", getpid(), getppid());
    else {
        printf("PARENT: PID = %d, Child PID = %d\n", getpid(), pid);
        wait(NULL);
    }
}

/* --- Program 5.2: wait() - parent waits for the child --- */
void demo_wait()
{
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
        if (WIFEXITED(status))
            printf("Parent: child ended normally, exit status = %d\n", WEXITSTATUS(status));
    }
}

/* --- Program 5.3: exec() - running another program in the child --- */
void demo_exec()
{
    setbuf(stdout, NULL);
    pid_t pid = fork();
    if (pid == 0) {
        printf("Child (PID %d): replacing myself with ls -l\n", getpid());
        execlp("ls", "ls", "-l", "fork1.c", "wait1.c", NULL);
        perror("exec failed");
    } else {
        wait(NULL);
        printf("Parent (PID %d): child finished\n", getpid());
    }
}

/* --- Program 5.4: Zombie process --- */
void demo_zombie()
{
    setbuf(stdout, NULL);
    pid_t pid = fork();
    if (pid == 0) {
        printf("Child (PID %d) exits immediately\n", getpid());
        exit(0);
    }
    printf("Parent (PID %d) sleeps for 5 s without calling wait()\n", getpid());
    sleep(5);
}

int main()
{
    demo_fork();
    demo_wait();
    demo_exec();
    return 0;
}
