#!/bin/bash
# ==============================================================================
# Experiment 1: Installation of Linux, GCC Compiler, Time Stamping and Makefile
# Course: Fundamentals of Computer Science (26CSE0107)
# ==============================================================================

# --- Part A: System Verification & Update ---
lsb_release -a
uname -r
sudo apt update
sudo apt install -y build-essential
gcc --version

# --- Part B: C Program (File1.c) & Compilation Stages ---
cat << 'EOF' > File1.c
#include <stdio.h>

int main() {
    printf("Hello Everyone, This is Fundamentals of Computer Science Practical\n");
    return 0;
}
EOF

# Default and custom executable compilation
gcc File1.c
./a.out

gcc File1.c -o hello
./hello

# Four stages of GCC compilation
gcc -E File1.c -o File1.i    # 1. Pre-processing
gcc -S File1.i -o File1.s    # 2. Compilation to Assembly
gcc -c File1.s -o File1.o    # 3. Assembly to Object File
gcc File1.o -o File1_exe     # 4. Linking
ls -l File1*
./File1_exe

# --- Part C: File Time Stamping ---
echo "Time stamp demo" > File2.txt
stat File2.txt
touch -a -t 200010192015.16 File2.txt
touch -m -t 202210181920.10 File2.txt
stat File2.txt

# --- Part D: Makefile Automation ---
cat << 'EOF' > Makefile
hello: File1.c
	gcc File1.c -o hello

run: hello
	./hello

clean:
	rm -f hello a.out File1.i File1.s File1.o File1_exe
EOF

make
make run
touch File1.c
make
make clean
