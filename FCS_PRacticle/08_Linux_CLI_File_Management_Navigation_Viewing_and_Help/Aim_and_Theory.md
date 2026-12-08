# 08 Linux CLI File Management Navigation Viewing and Help

Experiment 8:
Title of experiment: Linux Command-Line Operations: File Management, 
Navigation, Viewing and Help
1. Aim of the Experiment
To learn and execute basic Linux command-line operations for file management, directory navigation,  
file viewing and obtaining command help through the terminal.
2. Objectives
• To create, copy, rename, move and delete files and directories from the terminal.
• To view files and parts of files using cat, head, tail, wc and less.
• To search for files and text using find and grep, and to sort output.
• To obtain help using --help, man, whatis and apropos.
3. Hardware and Software Requirements
Requirement Details
Operating System Ubuntu Linux 22.04 LTS
Tool GNOME Terminal (bash)
Hardware Computer with minimum 4 GB RAM
4. Theory
The command-line interface (CLI)  allows a user to control the computer by typing commands. It is  
faster and more precise than a graphical interface for repetitive tasks and is the only interface available on 
most servers and cloud machines.
Every Linux command follows the pattern command [options] [arguments]. Commands can be 
combined using redirection (> writes output to a file, >> appends, < reads input from a file) and pipes (| 
sends the output of one command as the input of the next). Wild-card characters such as  * (any  
characters) and ? (one character) select several files at once.
Help is always available inside the system: command --help gives a short summary, man command 
opens the full manual, whatis command gives a one-line description and apropos keyword searches 
the manual descriptions for a word.
Group Commands
File and directory management touch, mkdir, cp, mv, rm, ls, file
Navigation pwd, cd, ls -R
Viewing cat, head, tail, wc, less, sort
Searching find, grep, which, locate
Help --help, man, whatis, apropos
5. Procedure
Step 1: File and directory management
Figure 8.1: Creating, copying, moving, renaming and deleting files and directories
Step 2: Directory navigation
Figure 8.2: Navigating with relative paths and listing recursively with ls -R
Step 3: Viewing files
Figure 8.3: Viewing a file with cat, head, tail, wc and sort
head -n 3 prints the first three lines and tail -n 2 the last two. wc prints the number of lines, words 
and bytes. The pipe in the last sort command sorts the students on the second column numerically in  
descending order and shows the top three.
Step 4: Searching with find and grep
Figure 8.4: Locating files with find and searching inside files with grep
Step 5: Redirection and pipes
Figure 8.5: Output redirection (>, >>) and pipes (|)
Step 6: Obtaining help
Figure 8.6: Getting help with --help, apropos, whatis and man
6. Observations
• Files and directories were created, renamed, moved and deleted correctly from the terminal.
• head, tail and wc provided quick information about a file without opening it fully.
• find located files by name and type, and grep located lines containing a pattern.
• Pipes combined small commands to build more powerful commands.
• Help was obtained in four ways: --help, man, whatis and apropos.
7. Result
The basic Linux command-line operations for file management, navigation, file viewing and help were  
executed successfully.
8. Conclusion
The command line offers a fast and powerful way to manage files. Redirection, pipes and the built-in help 
system make it possible to perform complex tasks with short commands.
9. Precautions
• Check the current directory with pwd before using wild cards with rm.
• Use quotes around patterns passed to find, for example "*.txt".
• Do not redirect output to an existing important file with > because it will be overwritten.
10. Common Errors and Troubleshooting
Error / problem Cause and remedy
grep: file: No such file or directory File name or path is wrong.
find: paths must precede expression The pattern contained an unquoted wild card expanded 
by the shell; quote it.
bash: syntax error near unexpected token |
``
Command missing before or after the pipe symbol.
