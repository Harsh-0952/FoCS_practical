# 13 System Performance Monitoring top htop vmstat iostat free

Experiment 13:
Title of experiment: Analysing System Performance: CPU, Memory, Disk and 
Process Monitoring
1. Aim of the Experiment
To analyse computer system performance by monitoring CPU utilisation, memory usage, disk activity  
and running processes using the Linux commands top, htop, vmstat, iostat and free.
2. Objectives
• To observe running processes and their CPU and memory use with top and ps.
• To use htop for an interactive view of the system.
• To measure memory, swap, CPU and I/O statistics with free, vmstat and iostat.
• To generate CPU load and observe its effect on the monitoring tools.
3. Hardware and Software Requirements
Requirement Details
Operating System Ubuntu Linux 22.04 LTS (virtual machine, 2 CPUs, 4 
GB RAM)
Packages procps (top, free, vmstat – pre-installed), htop and 
sysstat (iostat): sudo apt install htop 
sysstat
Hardware Computer with minimum 4 GB RAM
4. Theory
Performance analysis answers the question “Which resource is the bottleneck?”. The four main resources 
are the CPU, memory, disk (I/O) and network. Linux exposes the data through the /proc file system 
and through tools that read it.
Important metrics: load average (average number of runnable processes over 1, 5 and 15 minutes; a  
value above the number of CPUs means overload), %us / %sy / %id / %wa (CPU time in user mode, 
kernel mode, idle and waiting for I/O), RES / %MEM  (resident memory of a process), si / so  (swap 
in/out) and %util / await (disk utilisation and average wait time).
Tool Shows Key options
top Live list of processes, CPU, 
memory, load
P (sort by CPU), M (by memory), 
k (kill), q (quit), -b -n 1 (batch 
mode)
htop Colour interactive viewer with 
per-CPU bars
F6 sort, F9 kill, F10 quit
vmstat Processes, memory, swap, I/O, 
CPU
vmstat 2 5, -s, -d
iostat CPU and disk statistics -c, -d, -x, interval and count
free RAM and swap usage -h, -m, -s
ps Snapshot of processes ps aux --sort=-%cpu
5. Procedure
Step 1: top
Figure 13.1: The top command — summary area (load, tasks, CPU, memory) and the process list (illustrative session)
The load average is 0.12 on a 2-CPU system, i.e. almost idle; 96.2 % of the CPU time is idle. gnome-shell 
uses the most memory (RES 312 MB = 7.8 %). The summary lines correspond to: Tasks – number of  
processes by state, %Cpu – split of CPU time, MiB Mem/Swap – memory counters.
Step 2: htop
Figure 13.2: htop shows one coloured bar for each CPU, the memory and swap bars and the process list with function-key  
menu (illustrative session)
Step 3: free, vmstat and iostat
Figure 13.3: free, vmstat 1 4 and iostat (illustrative session)
Step 4: Generating CPU load and observing it
Figure 13.4: Two yes processes each use about 100 % of one CPU — the load average rises to 1.6 and the CPU idle time 
falls to 0 (illustrative session)
While the two CPU-bound processes run, ps shows both near 100 % CPU, the r column of vmstat is 2, us 
rises to 99 % and  id falls to 0. The 1-minute load average climbs towards 2 (the number of CPUs). After  kill 
the load decays slowly because the load average is an exponentially smoothed value.
6. Observations
• At idle the system showed a load average of about 0.1 and a CPU idle time above 95 %.
• Memory: about 1.1 GiB used and 2.4 GiB available; swap was not used (si = so = 0).
• iostat showed very low disk utilisation (%util about 0.2).
• Two CPU-bound processes raised us to 99 %, r to 2 and the load average to about 1.7; top/ps  
identified the responsible processes.
7. Result
System performance (CPU, memory, disk and processes) was monitored using top, htop, vmstat, iostat  
and free, and the effect of an artificial CPU load was analysed.
8. Conclusion
Monitoring tools help to identify bottlenecks. Load average and CPU idle time indicate CPU pressure,  
available memory and swap activity indicate memory pressure and iostat indicates disk pressure.
9. Precautions
• Run CPU-load tests such as yes > /dev/null only for a short time and always kill them afterwards.
• Do not kill processes that you do not recognise, especially system processes.
• Take readings several times; a single reading may not represent the normal load.
10. Common Errors and Troubleshooting
Error / problem Cause and remedy
htop: command not found Install it with sudo apt install htop.
iostat: command not found Install the sysstat package: sudo apt install sysstat.
top shows 100 % CPU for one process It uses one full core; on multi-core systems %CPU can 
exceed 100 in total.
