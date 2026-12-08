#!/bin/bash
# Experiment 4: Basic and User Status Commands of Linux

# Step 1: User identification commands
whoami
id
id -u
who
tty
hostname

# Step 2: System information commands
uname
uname -a
uptime
uptime -p
free -h

# Step 3: Date and calendar
date
date +"%d-%m-%Y %H:%M:%S"
cal
cal 2 2027

# Step 4: Getting help
man ls
help cd | head -n 6
pwd --help | head -n 4

# Step 5 & 6: Privilege escalation & session management
sudo whoami
sudo -l
history 8
clear
