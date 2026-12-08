#!/bin/bash
# Experiment 2: Basic Commands of Linux OS (Navigation, File Manipulation and Viewing)

# Step 1: Navigation using ls and cd
pwd
mkdir Docs Pictures
touch Docs/a.txt Docs/b.txt .hidden
ls
ls -a
ls -l
cd Docs && pwd
cd ..
cd ~ && pwd

# Step 2: File manipulation using cp, mv and rm
cd ~/LabClass
echo "Fundamentals of Computer Science" > notes.txt
cp notes.txt backup.txt
cp -v notes.txt Docs/
mv backup.txt old_notes.txt
mv old_notes.txt Pictures/
ls . Docs Pictures
cp -r Docs Docs_copy
rm Pictures/old_notes.txt
rm -r Docs_copy

# Step 3: Viewing files using cat and less
seq 1 60 | sed "s/^/Line number /" > long.txt
cat notes.txt
cat -n notes.txt
cat notes.txt long.txt | wc -l
less long.txt

# Step 4: whereis and whatis
whereis ls
whereis -b gcc
whatis ls
whatis cp mv rm
whatis cat
