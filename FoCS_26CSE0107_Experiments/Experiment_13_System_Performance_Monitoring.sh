#!/bin/bash
# ==============================================================================
# Experiment 13: Analysing System Performance (top, htop, vmstat, iostat, free)
# Course: Fundamentals of Computer Science (26CSE0107)
# ==============================================================================

# Install required monitoring packages if missing
# sudo apt install -y htop sysstat

# --- Step 1 & 2: Process & Interactive Monitoring ---
top -b -n 1 | head -n 20
# htop    # Interactive viewer (press F10 or 'q' to quit)

# --- Step 3: Memory, Virtual Memory & Disk I/O Statistics ---
free -h
vmstat 1 4
iostat
iostat -x -d 1 2 | tail -n 5

# --- Step 4: Generating Artificial CPU Load & Observing ---
yes > /dev/null &
PID1=$!
yes > /dev/null &
PID2=$!

ps aux --sort=-%cpu | head -n 4
uptime
vmstat 1 3

# Stop background CPU load processes
kill $PID1 $PID2
uptime
