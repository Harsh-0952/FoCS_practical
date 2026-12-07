#!/bin/bash
# ==============================================================================
# Experiment 4: Basic and User Status Commands of Linux
# Course: Fundamentals of Computer Science (26CSE0107)
# ==============================================================================

# --- Step 1: User Identification Commands ---
whoami
id
id -u
who
tty
hostname

# --- Step 2: System Information Commands ---
uname
uname -a
uptime
uptime -p
free -h

# --- Step 3: Date and Calendar ---
date
date +"%d-%m-%Y %H:%M:%S"
cal
cal 2 2027

# --- Step 4: Getting Help (man, help, --help) ---
# man ls                 # Opens full manual page
help cd | head -n 6
pwd --help | head -n 4

# --- Step 5: Privilege Escalation & Session Commands ---
# sudo whoami
# sudo -l
history 8
# clear
