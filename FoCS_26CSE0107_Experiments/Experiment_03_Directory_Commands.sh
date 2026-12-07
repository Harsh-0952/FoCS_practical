#!/bin/bash
# ==============================================================================
# Experiment 3: Directory-Oriented Commands: cd, pwd, mkdir and rmdir
# Course: Fundamentals of Computer Science (26CSE0107)
# ==============================================================================

# --- Step 1: pwd and cd ---
pwd
cd /
pwd
ls
cd -
cd

# --- Step 2: mkdir and its options ---
mkdir -p ~/LabClass_Exp3 && cd ~/LabClass_Exp3
mkdir Project
mkdir -v Dir1 Dir2 Dir3
mkdir -pv Year1/Sem1/CSE
mkdir -m 700 Private
ls -ld Private Project
ls -R Year1

# --- Step 3: rmdir and its options ---
rmdir Dir1
rmdir -v Dir2 Dir3
rmdir -pv Year1/Sem1/CSE

touch Project/file.txt
# rmdir Project          # Fails because directory is not empty
rm Project/file.txt
rmdir Project
ls
