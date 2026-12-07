#!/bin/bash
# ==============================================================================
# Experiment 2: Basic Commands of Linux OS: Navigation, File Manipulation & Viewing
# Course: Fundamentals of Computer Science (26CSE0107)
# ==============================================================================

# --- Step 1: Navigation using ls and cd ---
pwd
mkdir -p Docs Pictures
touch Docs/a.txt Docs/b.txt .hidden
ls
ls -a
ls -l
cd Docs
pwd
cd ..
cd ~

# --- Step 2: File Manipulation using cp, mv and rm ---
echo "Fundamentals of Computer Science" > notes.txt
cp notes.txt backup.txt
cp -v notes.txt Docs/
mv backup.txt old_notes.txt
mv old_notes.txt Pictures/
ls . Docs Pictures

cp -r Docs Docs_copy
ls
rm Pictures/old_notes.txt
rm -r Docs_copy
ls . Pictures

# --- Step 3: Viewing Files using cat and less ---
seq 1 60 | sed "s/^/Line number /" > long.txt
cat notes.txt
cat -n notes.txt
cat notes.txt long.txt | wc -l
# less long.txt   # Interactive pager (press 'q' to quit)

# --- Step 4: Locating and Describing Commands ---
whereis ls
whereis -b gcc
whatis ls
whatis cp mv rm
whatis cat
