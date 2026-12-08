# 09 GitHub Repository and Synchronisation

Experiment 9:
Title of experiment: Creating a GitHub Repository and Synchronising Local and 
Remote Repositories
1. Aim of the Experiment
To create and manage a GitHub repository and to synchronise local and remote repositories using the  
basic Git commands clone, remote, push, fetch and pull.
2. Objectives
• To create a repository on GitHub and understand the role of a remote repository.
• To connect a local repository to GitHub using git remote add.
• To upload local commits using git push and download changes using git fetch and git pull.
• To copy an existing repository using git clone.
• To understand authentication using a personal access token or SSH key.
3. Hardware and Software Requirements
Requirement Details
Operating System Ubuntu Linux 22.04 LTS
Software Git, web browser, GitHub account
Network Internet connection
4. Theory
GitHub is a web-based hosting service for Git repositories. It stores the remote copy of a project and adds 
collaboration features such as issues, pull requests, forks and project pages. A  remote is a named  
reference to a repository stored on another computer; the default name for the main remote is origin.
The commands used to synchronise repositories are: git remote add origin <url> (register the 
remote), git push (send local commits to the remote), git fetch (download remote changes without 
merging), git pull (fetch and merge) and git clone <url> (copy a complete remote repository to 
the local computer).
Authentication. GitHub does not accept account passwords for Git operations over HTTPS. The user  
must supply a personal access token (PAT)  or use an SSH key pair : the public key is added to the  
GitHub account, the private key stays on the computer.
5. Procedure
Step 1: Create the repository on GitHub
1. Open github.com, sign in and click New (or the + icon → New repository).
2. Enter the repository name focs-lab, add a short description, select Public and click Create 
repository.
3. Copy the repository URL shown on the page:  https://github.com/Harsh0952/focs-
lab.git.
4. Open the terminal and perform the following steps to link the local project to it.
Step 2: Authentication using an SSH key (alternative to token)
Figure 9.1: Generating an SSH key, and verifying the connection with GitHub (public key added in GitHub → Settings →  
SSH keys)
Step 3: Connecting the local repository and the first push
Figure 9.2: Linking the local repository with the GitHub remote and pushing the first commit
After the push the README file is visible in the repository page on GitHub. The option  -u (set-
upstream) links the local branch main with origin/main so later git push and git pull need no  
arguments.
Step 4: Cloning the repository to another location
Figure 9.3: Cloning the remote repository into a new folder
To show synchronisation, a new file lab20.txt was committed and pushed from the cloned copy (as a 
team member would do). The original local repository does not have this file yet.
Step 5: git fetch and git pull
Figure 9.4: git fetch downloads the new commit; git pull merges it into the local branch
git status -sb reported behind 1 after fetch, showing that the remote has one commit that the local 
branch does not.  git pull fast-forwarded the branch and the new file appeared in the working  
directory.
Step 6: Pushing a local change and the complete workflow
Figure 9.5: Pushing a new commit — the local main and origin/main are now identical
Step Command Direction
Copy remote to local git clone <url> GitHub → computer
Upload commits git push computer → GitHub
Download only git fetch GitHub → computer (no merge)
Download and merge git pull GitHub → computer (fetch + 
merge)
7. Observations
• The repository focs-lab was created on GitHub and linked as the remote origin.
• git push uploaded the local commits and git clone created a full copy with history.
• git fetch only updated origin/main whereas git pull also updated the working files.
• After the final push the local and remote branches pointed to the same commit.
8. Result
A GitHub repository was created and the local and remote repositories were synchronised using git  
remote, push, clone, fetch and pull.
9. Conclusion
GitHub acts as a central place to store and share a Git project. Push and pull keep every collaborator’s  
copy up to date, and authentication with a token or SSH key keeps the repository secure.
10. Precautions
• Never publish passwords, tokens or private keys in a repository.
• Keep the private SSH key secret; only the .pub file is shared with GitHub.
• Run git pull before git push when working in a team.
11. Common Errors and Troubleshooting
Error / problem Cause and remedy
Authentication failed GitHub does not accept account passwords; use a 
personal access token or SSH key.
rejected: non-fast-forward The remote has new commits; run git pull first and push 
again.
remote origin already exists Use git remote set-url origin <url> to change it.
