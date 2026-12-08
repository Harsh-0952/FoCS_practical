#!/bin/bash
# Experiment 9: Creating a GitHub Repository and Synchronising Local and Remote Repositories

# Step 2: SSH Key Generation
ssh-keygen -t ed25519 -C "student@chitkara.edu.in"
cat ~/.ssh/id_ed25519.pub
ssh -T git@github.com

# Step 3: Connecting local repository and first push
mkdir focs-lab && cd focs-lab
git init
echo "# FoCS Lab" > README.md
echo "Practical work of 26CSE0107" >> README.md
git add README.md
git commit -m "Add README"
git remote add origin https://github.com/Harsh0952/focs-lab.git
git remote -v
git push -u origin main

# Step 4: Cloning the repository
cd ~
git clone https://github.com/Harsh0952/focs-lab.git focs-lab-copy
ls focs-lab-copy

# Step 5 & 6: git fetch, git pull and git push
cd ~/LabClass/focs-lab
git fetch
git status -sb
git pull
git log --oneline

echo "Lab 21 completed" > lab21.txt
git add lab21.txt
git commit -m "Add lab21 notes"
git push
git status -sb
git log --oneline
