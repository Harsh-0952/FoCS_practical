#!/bin/bash
# ==============================================================================
# Experiment 7: Version Control Concepts and Fundamental Git Operations
# Course: Fundamentals of Computer Science (26CSE0107)
# ==============================================================================

# --- Step 1: Git Version and Global Configuration ---
git --version
git config --global user.name "Harsh Doda"
git config --global user.email "student@chitkara.edu.in"
git config --global init.defaultBranch main
git config --list

# --- Step 2: Creating a Repository and First Commit ---
mkdir -p MyProject && cd MyProject
git init
ls -a

echo "# My First Git Project" > README.md
echo "print('Hello Git')" > hello.py
git status

git add README.md hello.py
git status
git commit -m "Initial commit: add README and hello.py"

# --- Step 3: Modifying Files and Viewing History ---
echo "Course: Fundamentals of Computer Science" >> README.md
git status -s
git diff
git commit -am "Update README with course name"

echo "print('Version control is useful')" >> hello.py
git add hello.py
git commit -m "Add second print statement"

git log
git log --oneline
git show --stat HEAD

# --- Undoing Changes with git restore ---
echo "wrong change" > hello.py
git status -s
git restore hello.py
cat hello.py
git status

# --- Ignoring Files with .gitignore ---
echo "*.log" > .gitignore
touch error.log notes.txt
git status -s
