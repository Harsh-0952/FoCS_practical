# 04 Basic and User Status Commands

Experiment 4:
Title of experiment: Basic and User Status Commands of Linux
1. Aim of the Experiment
To execute the basic and user status commands su, sudo, man, help, history, who, whoami, id, uname,  
uptime, free, tty, cal, date, hostname, reboot and clear along with their options.
2. Objectives
• To obtain help using the man and help commands.
• To identify the current user and the logged-in users using whoami, id, who and tty.
• To display system information using uname, hostname, uptime, free, date and cal.
• To understand privilege escalation with su and sudo.
• To use history, clear and reboot for session management.
3. Hardware and Software Requirements
Requirement Details
Operating System Ubuntu Linux 22.04 LTS (virtual machine)
Tool GNOME Terminal with the bash shell
Hardware Computer with minimum 4 GB RAM
4. Theory
Linux is a multi-user operating system, so every user has a user name, a numeric user id (UID) and one 
or more groups. The super user root (UID 0) has unrestricted access. Ordinary users temporarily gain  
administrative rights with sudo (execute one command as root) or su (switch user).
Linux also provides built-in documentation. man command opens the manual page, command --help 
prints a short usage summary and help describes bash built-in commands such as cd.
Command Purpose Useful options
su, sudo Switch user / run a command as 
another user
su -, sudo -i, sudo -l
man, help Manual pages / built-in help man -k word, help cd
history List previously executed 
commands
history 5, !n, -c
who, whoami, id, tty User and terminal information who -a, id -u, id -g
uname System information -a, -r, -s, -m
uptime, free Run time, load and memory uptime -p, free -h, free -m
date, cal, hostname Date, calendar and host name date +%d-%m-%Y, cal 12 
2026, hostname -I
reboot, clear Restart the system / clear the 
screen
sudo reboot, Ctrl+L
5. Procedure
Step 1: User identification commands
Figure 4.1: Output of whoami, id, who, tty and hostname
The user harsh has UID 1000 and belongs to the sudo group, so it can run administrative commands. who 
shows the user logged in on display :0 and tty shows that the current terminal is the pseudo-terminal  
/dev/pts/0.
Step 2: System information commands
Figure 4.2: uname, uptime and free
Step 3: Date and calendar
Figure 4.3: date with a format string and the cal command
Step 4: Getting help — man and help
Figure 4.4: Manual page of ls and the help built-in
Step 5: su and sudo
Figure 4.5: Running commands with sudo and switching to root with su -
Step 6: history, clear and reboot
Figure 4.6: history, re-running a command with !n and restarting with reboot
Figure 4.7: Terminal screen after the clear command (only a fresh prompt remains)
6. Observations
• whoami and id confirmed that the session belongs to harsh with UID 1000 and membership of the 
sudo group.
• uname -a displayed the kernel name, release and architecture; uptime displayed the running time  
and load average.
• date printed the system date in the default and in a user-defined format and cal displayed the  
calendar.
• man and help provided documentation for commands; sudo executed a command as root after  
password entry.
• history listed earlier commands and !n repeated a command by its number.
7. Result
All the basic and user-status commands were executed successfully and their output was verified.
8. Conclusion
These commands help the user to identify who is working on the system, to monitor the system state and 
to get help without leaving the terminal.
9. Precautions
• Use sudo only when administrative rights are really needed.
• Save all work before running reboot.
• Never share the root password; prefer sudo over logging in as root.
10. Common Errors and Troubleshooting
Error / problem Cause and remedy
user is not in the sudoers file The user is not a member of the sudo group; ask the 
administrator.
No manual entry for <command> Spelling mistake or the manual page is not installed; try 
command --help.
Authentication failure (su) Wrong password or the root account has no password 
set; use sudo -i.
