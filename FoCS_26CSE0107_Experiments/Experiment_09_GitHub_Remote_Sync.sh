#!/bin/bash
# ==============================================================================
# Experiment 9: Creating a GitHub Repository & Synchronising Local and Remote
# Course: Fundamentals of Computer Science (26CSE0107)
# ==============================================================================

# --- Step 2: Generating SSH Key (Optional if using HTTPS + PAT) ---
# ssh-keygen -t ed25519 -C "student@chitkara.edu.in"
# cat ~/.ssh/id_ed25519.pub
# ssh -T git@github.com

# --- Step 3: Connecting Local Repository & First Push ---
mkdir -p focs-lab && cd focs-lab
git init
echo "# FoCS Lab" > README.md
echo "Practical work of 26CSE0107" >> README.md
git add README.md
git commit -m "Add README"

# Replace URL with your actual GitHub repository URL
git remote add origin https://github.com/student-focs/focs-lab.git
git remote -v
# git push -u origin main

# --- Step 4: Cloning Repository ---
# cd ~
# git clone https://github.com/student-focs/focs-lab.git focs-lab-copy

# --- Step 5 & 6: Synchronising with fetch, pull and push ---
# git fetch
# git status -sb
# git pull
echo "Lab 21 completed" > lab21.txt
git add lab21.txt
git commit -m "Add lab21 notes"
# git push
git log --oneline
