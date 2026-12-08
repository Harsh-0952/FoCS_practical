#!/bin/bash
# Experiment 3: Directory-Oriented Commands (cd, pwd, mkdir and rmdir)

# Step 1: pwd and cd
pwd
cd /
pwd
ls
cd /home/harsh/LabClass
cd ..
pwd
cd -
cd
pwd

# Step 2: mkdir and its options
cd ~/LabClass
mkdir Project
mkdir -v Dir1 Dir2 Dir3
mkdir -pv Year1/Sem1/CSE
mkdir -m 700 Private
ls -ld Private Project
ls -R Year1

# Step 3: rmdir and its options
rmdir Dir1
rmdir -v Dir2 Dir3
rmdir -pv Year1/Sem1/CSE
rm Project/file.txt
rmdir Project
