#!/bin/bash
# ==============================================================================
# Experiment 8: Linux Command-Line Operations: File Management, Viewing & Help
# Course: Fundamentals of Computer Science (26CSE0107)
# ==============================================================================

# --- Step 1 & 2: File & Directory Management & Navigation ---
mkdir -p College/CSE College/ECE
cd College/CSE
touch student1.txt student2.txt report.txt
ls
cp report.txt report_backup.txt
mv student1.txt ../ECE/
mv student2.txt pupil2.txt
ls . ../ECE
rm report_backup.txt
ls -l

pwd
cd ../ECE
pwd
cd ../..
ls -R College

# --- Step 3: Viewing and Sorting Files ---
printf "Name Marks\nAmit 78\nRiya 91\nKaran 65\nSimran 88\nManav 72\n" > marks.txt
cat marks.txt
head -n 3 marks.txt
tail -n 2 marks.txt
wc marks.txt
wc -l marks.txt
sort -k2 -n -r marks.txt | head -n 3
file marks.txt

# --- Step 4: Searching with find and grep ---
find . -name "*.txt"
find . -type d
grep Riya marks.txt
grep -i -n "a" marks.txt
grep -c "" marks.txt
grep -v Amit marks.txt
which gcc ls

# --- Step 5: Redirection and Pipes ---
echo "Linux is fun" > msg.txt
echo "Linux is powerful" >> msg.txt
cat msg.txt
ls | wc -l
ls -l | grep "^d"
cat marks.txt | grep -c a

# --- Step 6: Obtaining Help ---
ls --help | head -n 8
apropos copy | head -n 5
whatis grep
