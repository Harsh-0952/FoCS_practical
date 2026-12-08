# 02 Basic Linux Commands Navigation File Manipulation and Viewing

Experiment 2:
Title of experiment: Basic Commands of Linux OS: Navigation, File Manipulation 
and Viewing
1. Aim of the Experiment
To execute the basic Linux commands for navigation (ls, cd), file manipulation (cp, mv, rm) and file  
viewing (cat, less) and to study the whereis and whatis commands along with their options.
2. Objectives
• To list directory contents and navigate the directory tree.
• To copy, move, rename and delete files and directories safely.
• To view the contents of files using cat and less.
• To locate commands and read their one-line descriptions using whereis and whatis.
3. Hardware and Software Requirements
Requirement Details
Operating System Ubuntu Linux 22.04 LTS (virtual machine)
Tool GNOME Terminal with the bash shell
Hardware Computer with minimum 4 GB RAM
4. Theory
The shell is a command interpreter that accepts commands typed by the user and passes them to the  
kernel. The default shell of Ubuntu is bash. A command has the general form command [options] 
[arguments]. Linux is case-sensitive, so File.txt and file.txt are different files.
The Linux file system is a single tree starting at the root directory /. Every user has a home directory (~). 
A path may be absolute (starting from /) or relative (starting from the current directory). The special  
names . and .. refer to the current and the parent directory.
The commands studied are summarised below.
Command Purpose Common options
ls List files and directories -l (long), -a (hidden), -h (human 
sizes), -t (by time), -R (recursive)
cd Change directory cd .., cd ~, cd -
cp Copy files / directories -r (recursive), -i (ask before 
overwrite), -v (verbose)
mv Move or rename -i, -v, -n (no overwrite)
rm Remove files -r (directories), -i (confirm), -f 
(force)
cat Display / join file contents -n (number lines)
less View a file page by page space = next page, b = back, /text 
= search, q = quit
whereis Locate binary, source and manual 
page
-b, -m, -s
whatis One-line description of a 
command
-
5. Procedure
Step 1: Navigation using ls and cd
Figure 2.1: Using ls with options and navigating with cd
ls shows only visible names, ls -a also shows hidden files that begin with a dot and ls -l shows 
permissions, owner, size and modification time. cd .. moves to the parent directory and cd ~ returns to 
the home directory.
Step 2: File manipulation using cp, mv and rm
Figure 2.2: Copying and moving files with cp and mv
Figure 2.3: Recursive copy and removal of files and directories
cp -r is required to copy a directory. mv is used both for moving a file to another directory and for  
renaming a file. rm removes a file permanently (there is no recycle bin in the terminal), so it must be used 
carefully; deleting a missing file gives an error message.
Step 3: Viewing files using cat and less
Figure 2.4: Displaying files with cat and paging with less (press q to quit)
Step 4: whereis and whatis
Figure 2.5: Locating commands with whereis and describing them with whatis
6. Observations
• ls -a revealed the hidden file that ls did not show.
• cp left the original file unchanged whereas mv removed it from the source location.
• rm -r was needed for directories and a deleted file could not be recovered.
• cat displayed the whole file at once while less displayed it one screen at a time.
• whereis returned the path of the binary and the manual page; whatis returned a one-line summary.
7. Result
The basic Linux commands for navigation, file manipulation and file viewing were executed successfully 
and their options were studied.
8. Conclusion
These commands form the basis of working in the Linux terminal. Using the correct options (-l, -a, -r, -i) 
makes file handling faster and safer.
9. Precautions
• Use rm carefully — deleted files cannot be recovered from the terminal; prefer rm -i while  
learning.
• Check the destination before using cp or mv, because an existing file with the same name is  
overwritten.
• Press q to leave less and the manual pages.
10. Common Errors and Troubleshooting
Error / problem Cause and remedy
cp: -r not specified; omitting directory A directory was copied without -r; use cp -r.
ls: cannot access ‘x’: No such file or 
directory
Wrong name or path; check with pwd and ls.
mv: cannot stat ‘file’ The source file does not exist in the current directory.
