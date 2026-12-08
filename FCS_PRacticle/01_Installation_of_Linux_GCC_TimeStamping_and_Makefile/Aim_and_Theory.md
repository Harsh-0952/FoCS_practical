# 01 Installation of Linux GCC TimeStamping and Makefile

Experiment 1:
Title of experiment: Installation of Linux, Introduction to GCC, Time Stamping and 
Makefile
1. Aim of the Experiment
To install and configure the Ubuntu Linux operating system, to study the GCC compiler (compilation and 
execution of a C program), to understand file time stamps in Linux and to automate program execution  
using a Makefile.
2. Objectives
• To install Ubuntu Linux on a virtual machine and configure basic customisations.
• To verify and install the GCC compiler using the package manager.
• To compile and execute a C program and study the stages of compilation.
• To view and modify the access, modify and change time stamps of a file.
• To automate compilation using a Makefile with the make utility.
3. Hardware and Software Requirements
Requirement Details
Operating System Ubuntu Linux 22.04 LTS (or later), installed in 
Oracle VirtualBox
Compiler / Tools GCC (GNU Compiler Collection), GNU Make, nano 
text editor
Hardware Computer with minimum 4 GB RAM, 25 GB free 
disk space, internet connection
4. Theory
Linux is a free and open-source, multi-user and multitasking operating system kernel created by Linus  
Torvalds in 1991. Distributions such as Ubuntu, Fedora and Debian package the kernel with system  
utilities, a package manager and a desktop environment. Ubuntu is widely used in education and cloud  
servers because of its long-term support (LTS) releases.
GCC (GNU Compiler Collection) translates C source code into an executable program. Compilation  
happens in four stages: (1) pre-processing (gcc -E) expands header files and macros, (2) compilation (gcc 
-S) converts the code into assembly, (3) assembly (gcc -c) produces an object file and (4) linking joins 
object files and libraries into the final executable. By default gcc names the executable a.out; the -o 
option gives it a custom name.
Time  stamps. Linux  records  three  time  stamps  for  every  file:  atime (last  access),  mtime (last  
modification of the contents) and  ctime (last change of metadata such as permissions). They are  
displayed with the stat command and can be changed with touch -a, touch -m and touch -t.
Makefile. The make utility reads a file called Makefile that lists targets, their dependencies and the  
commands used to build them. Make rebuilds a target only when one of its dependencies is newer than  
the target, which saves time on large projects.
5. Procedure
Part A: Installation and configuration of Linux
1. Download the Ubuntu ISO image from ubuntu.com and install Oracle VirtualBox.
2. Create a new virtual machine (Type: Linux, Version: Ubuntu 64-bit), allocate 4 GB RAM and a 25 
GB virtual disk.
3. Attach the ISO file as the optical drive, start the virtual machine and select Install Ubuntu.
4. Choose the keyboard layout, select Normal installation, erase disk and install, set the time zone  
and create the user (here: harsh).
5. After the restart, open Settings and customise the appearance, display resolution and power  
options; update the system with sudo apt update and sudo apt upgrade.
Figure 1.1: Ubuntu version, kernel version and package list update
The first command shows that Ubuntu 22.04 LTS is installed; uname -r shows the kernel in use and sudo 
apt update refreshes the list of available packages.
Part B: Introduction to GCC
The compiler is normally pre-installed. It is verified with gcc --version. If it is missing, install it  
using sudo apt install build-essential, which also installs g++ and make.
Figure 1.2: Verifying the GCC installation
Create a C program using the nano editor (nano File1.c) with the following code:
#include <stdio.h>
 
int main()
{
    printf("Hello Everyone, This is Fundamentals of Computer Science Practical\n");
    return 0;
}
Figure 1.3: Compiling and executing the C program (default a.out and custom output name)
gcc File1.c produces the default executable a.out, which is run using ./a.out. The -o option 
creates an executable with a user-chosen name (hello).
Stages of compilation. The four stages are performed separately to observe the intermediate files:
Figure 1.4: Pre-processing (.i), assembly code (.s), object file (.o) and the final executable
Part C: Time stamping
Figure 1.5: Viewing and changing access and modify time stamps using stat and touch
Initially all three time stamps show the creation time. After touch -a -t 200010192015.16 the 
Access time changed to 2000-10-19 20:15:16 and after touch -m -t 202210181920.10 the Modify 
time changed to 2022-10-18 19:20:10. The  Change time is updated to the current time because the  
metadata of the file changed.
Part D: Automating execution using a Makefile
hello: File1.c
gcc File1.c -o hello
 
run: hello
./hello
 
clean:
rm -f hello a.out File1.i File1.s File1.o File1_exe
Figure 1.6: Building and running the program using make
The second make reports that hello is up to date because File1.c has not changed. After touch File1.c 
the source is newer than the executable, so make recompiles it. make clean removes the generated files.
6. Observations
• Ubuntu 22.04 LTS was installed successfully and the system was updated.
• GCC was verified and a C program was compiled to a.out and to a named executable.
• The intermediate files .i, .s and .o were generated by running the compilation stages separately.
• The access and modify time stamps of File2.txt were changed manually and verified with stat.
• make rebuilt the program only when the source file was newer than the executable.
7. Result
Linux was installed and configured, a C program was compiled and executed with GCC, file time stamps 
were viewed and modified and the build process was automated with a Makefile.
8. Conclusion
Ubuntu together with GCC and make provides a complete environment for developing C programs.  
Understanding compilation stages, time stamps and Makefiles helps in managing larger software projects 
efficiently.
9. Precautions
• Do not interrupt the installation or power off the virtual machine while the disk is being formatted.
• Commands in Linux are case-sensitive; type file names exactly (File1.c is not file1.c).
• In a Makefile the command line must begin with a TAB character, not spaces.
10. Common Errors and Troubleshooting
Error / problem Cause and remedy
Makefile:2: *** missing separator. Stop. Spaces were used instead of a TAB before the 
command.
gcc: command not found Compiler not installed; run sudo apt install build-
essential.
Permission denied while running a.out Use ./a.out and make sure the file has execute 
permission (chmod +x).
