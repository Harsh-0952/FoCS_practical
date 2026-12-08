# 11 Creating and Using a Cloud Based Virtual Machine

Experiment 11:
Title of experiment: Creating and Configuring a Cloud-Based Virtual Machine and 
Performing Linux Operations on it
1. Aim of the Experiment
To create and configure a cloud-based virtual machine (VM) and to perform basic Linux operations on  
the virtual machine.
2. Objectives
• To create a Linux VM instance on a cloud platform (Google Compute Engine) using the console 
and the command line.
• To connect to the VM securely using SSH.
• To perform basic Linux operations (file handling, package installation, compiling a C program) on 
the VM.
• To stop and delete the VM so that no charges are incurred.
3. Hardware and Software Requirements
Requirement Details
Cloud platform Google Cloud Platform (free tier / student credits); 
AWS EC2 or Azure may also be used
VM configuration Name: focs-vm, region asia-south1 (Mumbai), 
machine type e2-micro (2 vCPU shared, 1 GB), boot 
disk Ubuntu 22.04 LTS, 10 GB
Local tools Web browser, terminal with ssh / gcloud CLI
4. Theory
A virtual machine instance in the cloud is an IaaS resource: a software-defined computer running on the 
physical servers of the provider. The user selects the region and zone , the machine type (number of  
vCPUs and amount of memory), the boot image (operating system) and the disk size. After creation the 
instance receives an internal and an external IP address and can be accessed through SSH (Secure Shell), 
an encrypted remote-login protocol that uses a key pair for authentication.
Resources are billed while the instance exists (or runs), so unused instances must be stopped or deleted.
5. Procedure
Step 1: Create the VM using the console
1. Sign in to console.cloud.google.com, create / select a project and enable the Compute Engine API.
2. Open Compute Engine → VM instances → Create instance.
3. Give the name focs-vm, choose the region asia-south1 and the machine type e2-micro.
4. In Boot disk click Change, select Ubuntu 22.04 LTS and 10 GB standard disk.
5. Under Firewall tick Allow HTTP traffic  and click Create. After about a minute the instance  
shows a green tick (running).
Step 2: Create and inspect the VM using the gcloud command line
Figure 11.1: Creating the VM with gcloud, listing it and connecting with SSH (illustrative session)
The VM shows status RUNNING with an internal IP (10.160.0.2) used inside the cloud network and an 
external IP used to reach it from the internet.
Step 3: Linux operations on the cloud VM
Figure 11.2: System information of the cloud VM (about 1 GB RAM, 2 vCPUs, 10 GB disk) (illustrative session)
Figure 11.3: File operations, installing the compiler with apt and running a C program on the VM
The compiler is not pre-installed on the cloud image, so it is installed with apt. This shows the IaaS  
responsibility: the customer prepares the software environment of the VM.
Figure 11.4: Installing and running a web server on the VM (illustrative session)
Opening http://<external-IP> in a browser now shows the “Welcome to nginx!” page because the 
firewall rule allows HTTP traffic (port 80).
Step 4: Stopping and deleting the VM
Figure 11.5: Stopping and deleting the instance to avoid charges (illustrative session)
6. Observations
• The VM was created in about one minute and received internal and external IP addresses.
• SSH gave a normal Linux shell; the VM had about 1 GB RAM, 2 vCPUs and a 10 GB disk.
• Files, directories, packages and C programs could be handled exactly as on a local Linux machine.
• After deletion the instance list was empty, so no further charges are incurred.
7. Result
A cloud-based virtual machine was created, accessed through SSH, used for basic Linux operations and 
finally deleted.
8. Conclusion
Cloud VMs can be created within minutes and used from anywhere. Because billing depends on the  
resources used, the instance must be stopped or deleted when it is no longer needed.
9. Precautions
• Select the smallest machine type (e2-micro) and the nearest region to keep the cost low.
• Stop or delete the VM at the end of the practical.
• Open only the required firewall ports (22 and 80).
10. Common Errors and Troubleshooting
Error / problem Cause and remedy
Permission denied (publickey) The SSH key is missing or not added to the VM 
metadata; reconnect with gcloud compute ssh.
Quota exceeded Choose another zone or request a quota increase.
Connection timed out The firewall rule does not allow the port or the VM is 
stopped.
