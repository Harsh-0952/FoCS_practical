# 07 Version Control Concepts and Fundamental Git Operations

Experiment 7:
Title of experiment: Version Control Concepts and Fundamental Git Operations
1. Aim of the Experiment
To understand the basic concepts of version control and to perform fundamental Git operations such as  
repository creation, staging, committing and viewing the commit history.
2. Objectives
• To understand why version control systems are used and the difference between centralised and  
distributed systems.
• To install and configure Git and to create a repository (git init).
• To track changes using git status, git add and git commit.
• To inspect history and differences using git log, git show and git diff.
• To undo changes using git restore and to ignore files with .gitignore.
3. Hardware and Software Requirements
Requirement Details
Operating System Ubuntu Linux 22.04 LTS
Software Git (sudo apt install git), nano editor
Hardware Computer with internet connection
4. Theory
Version control is a system that records changes to files over time so that earlier versions can be recalled, 
compared and restored. It supports teamwork, backup, change tracking and experimentation without fear 
of losing work. Version control systems are of three kinds: local (RCS), centralised (CVS, Subversion)  
and distributed (Git, Mercurial). In a distributed system every user has a complete copy of the repository 
with its full history.
Git was created by Linus Torvalds in 2005 for the Linux kernel. A Git project has three main areas: the 
working directory (files being edited), the staging area / index (changes selected for the next commit) 
and the repository (.git directory holding the committed history). Each commit is identified by a 40-
character SHA-1 hash.
Files can be in four states: untracked, modified, staged and committed. The flow is: edit → git add 
(stage) → git commit (save a snapshot).
Command Purpose
git config Set user name, e-mail and defaults
git init Create a new, empty repository
git status Show tracked/untracked/modified files
git add <file> Move changes to the staging area
git commit -m "msg" Record the staged snapshot with a message
git log, git log --oneline Show commit history
git diff, git show Show differences / details of a commit
git restore Discard changes in the working directory or unstage 
files
5. Procedure
Step 1: Installing and configuring Git
Figure 7.1: Git version and global configuration
Step 2: Creating a repository and the first commit
Figure 7.2: git init creates the hidden .git directory; new files are shown as untracked
Figure 7.3: Staging files with git add and recording them with git commit
Step 3: Modifying files and viewing the history
Figure 7.4: git diff shows the exact changes before they are committed
Figure 7.5: Commit history using git log and git log --oneline
Figure 7.6: Inspecting the last commit with git show and undoing an unwanted change with git restore
Figure 7.7: Files matching .gitignore (error.log) are not reported as untracked
6. Observations
• git init created the .git directory; git status listed the new files as untracked until they were added.
• Each commit received a unique 40-character hash and recorded author, date and message.
• git diff showed added lines with a + sign, and git restore brought back the last committed version 
of a file.
• Files listed in .gitignore were excluded from tracking.
7. Result
A Git repository was created and files were staged, committed, compared and restored; the commit  
history was viewed.
8. Conclusion
Git keeps a complete history of a project on the local computer. The add–commit cycle, together with log 
and diff, allows safe experimentation and easy recovery of earlier versions.
9. Precautions
• Set user.name and user.email before the first commit.
• Write meaningful commit messages that describe the change.
• Do not add large binary files or passwords to a repository.
10. Common Errors and Troubleshooting
Error / problem Cause and remedy
Please tell me who you are user.name and user.email are not configured; use git 
config --global.
nothing to commit, working tree clean No changes exist or the changes were not saved.
fatal: not a git repository The command was run outside the repository; cd into 
the project or run git init.
