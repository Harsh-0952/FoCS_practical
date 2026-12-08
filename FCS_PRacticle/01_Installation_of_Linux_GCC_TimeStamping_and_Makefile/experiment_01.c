/* Experiment 1: C Program & Makefile Automation */
#include <stdio.h>

int main()
{
    printf("Hello Everyone, This is Fundamentals of Computer Science Practical\n");
    return 0;
}

/*
--- Makefile ---
hello: File1.c
	gcc File1.c -o hello

run: hello
	./hello

clean:
	rm -f hello a.out File1.i File1.s File1.o File1_exe

--- Shell Commands Used ---
lsb_release -a
uname -r
sudo apt update && sudo apt install build-essential
gcc File1.c -o hello && ./hello
gcc -E File1.c -o File1.i
gcc -S File1.i -o File1.s
gcc -c File1.s -o File1.o
gcc File1.o -o File1_exe
stat File2.txt
touch -a -t 200010192015.16 File2.txt
touch -m -t 202210181920.10 File2.txt
make && make run && make clean
*/
