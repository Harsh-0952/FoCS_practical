# 03 Directory Commands cd pwd mkdir and rmdir

Experiment 3:
Title of experiment: Directory-Oriented Commands: cd, pwd, mkdir and rmdir
1. Aim of the Experiment
To execute the directory-oriented commands cd, pwd, mkdir and rmdir and to study their options.
2. Objectives
• To display the present working directory with pwd.
• To change directories using absolute and relative paths with cd.
• To create single and nested directories using mkdir and its options.
• To remove empty directories using rmdir and to understand why rmdir fails on non-empty  
directories.
3. Hardware and Software Requirements
Requirement Details
Operating System Ubuntu Linux 22.04 LTS (virtual machine)
Tool GNOME Terminal with the bash shell
Hardware Computer with minimum 4 GB RAM
4. Theory
Linux stores files in a hierarchical directory structure. The top directory is the root (/); important sub-
directories include /home (user files), /etc (configuration), /bin and /usr/bin (commands), /var 
(logs) and /tmp (temporary files). The directory in which the user is currently working is the present 
working directory.
A path that starts with / is absolute; any other path is relative to the current directory. The shortcuts ~ 
(home), . (current), .. (parent) and - (previous directory, with cd) reduce typing.
Command Description Options studied
pwd Print the working directory -L (logical), -P (physical)
cd Change the working directory cd, cd ~, cd .., cd -, cd /
mkdir Create directories -p (create parents), -v (verbose), -
m (set permissions)
rmdir Remove EMPTY directories -p (remove parents), -v (verbose)
5. Procedure
Step 1: pwd and cd
Figure 3.1: Using pwd and cd with absolute paths, .., - and no argument
cd / goes to the root directory. cd .. moves one level up. cd - returns to the previous directory and 
prints its path. cd without arguments always returns to the home directory.
Step 2: mkdir and its options
Figure 3.2: Creating directories with mkdir, mkdir -p, mkdir -v and mkdir -m
Creating Year1/Sem1 fails because the parent Year1 does not exist; the -p option creates the missing 
parents. With -m 700 the directory Private is created with permission rwx------ so only the owner can  
access it.
Step 3: rmdir and its options
Figure 3.3: Removing directories with rmdir, rmdir -v and rmdir -p
Figure 3.4: rmdir fails on a non-empty directory until its contents are removed
rmdir only removes  empty directories. To delete a directory that contains files, the files must be  
removed first or rm -r must be used.
6. Observations
• pwd displayed the full path of the current directory after every cd command.
• mkdir -p created the nested path Year1/Sem1/CSE in a single command.
• mkdir -m 700 created a directory accessible only by the owner.
• rmdir failed for non-empty directories and succeeded after the files were deleted.
• rmdir -p removed the empty parent directories as well.
7. Result
The directory-oriented commands cd, pwd, mkdir and rmdir were executed and their options were  
verified.
8. Conclusion
Directory commands are the foundation of organising files in Linux. The -p option of mkdir and rmdir  
saves effort when working with nested folders.
9. Precautions
• Check the present directory with pwd before creating or deleting directories.
• Never run rmdir or rm -r on system directories such as / or /home.
• Use quotes for directory names containing spaces, for example mkdir "My Folder".
10. Common Errors and Troubleshooting
Error / problem Cause and remedy
mkdir: cannot create directory: No such 
file or directory
The parent directory is missing; use mkdir -p.
rmdir: failed to remove: Directory not 
empty
Delete the contents first or use rm -r.
bash: cd: No such file or directory Wrong path or spelling (Linux is case-sensitive).
