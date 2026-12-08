#!/bin/bash
# Experiment 13: Analysing System Performance (CPU, Memory, Disk and Process Monitoring)

# Step 1 & 2: Interactive process monitoring
top -b -n 1 | head -n 20
# htop (interactive viewer)

# Step 3: Memory and Disk I/O monitoring
free -h
vmstat 1 4
iostat
iostat -x -d 1 2 | tail -n 5

# Step 4: Generating artificial CPU load and observing it
yes > /dev/null &
PID1=$!
yes > /dev/null &
PID2=$!

ps aux --sort=-%cpu | head -n 4
uptime
vmstat 1 3

kill $PID1 $PID2
uptime
