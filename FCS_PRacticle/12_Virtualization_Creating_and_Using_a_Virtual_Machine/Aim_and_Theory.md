# 12 Virtualization Creating and Using a Virtual Machine

Experiment 12:
Title of experiment: Virtualization: Creating and Using a Virtual Machine in a 
Virtualization Environment
1. Aim of the Experiment
To understand the concept of virtualization by creating and using a virtual machine in a virtualization  
environment (Oracle VirtualBox).
2. Objectives
• To understand virtualization, hypervisors and their types.
• To create a virtual machine, allocate its resources and install a guest operating system.
• To verify from inside the guest that it is running on virtual hardware.
• To manage virtual machines using the VBoxManage command line and snapshots.
3. Hardware and Software Requirements
Requirement Details
Host machine Computer with CPU virtualization (Intel VT-x / 
AMD-V) enabled in BIOS, minimum 8 GB RAM
Software Oracle VirtualBox 7.x, Ubuntu 22.04 LTS ISO image
VM resources 2 CPUs, 4 GB RAM, 25 GB virtual disk (VDI, 
dynamically allocated)
4. Theory
Virtualization is the technique of creating a virtual (software-based) version of computing resources  
such as servers, operating systems, storage and networks. A layer of software called the hypervisor 
(virtual machine monitor) divides the physical resources of the host among several isolated  virtual 
machines (VMs). Each VM has its own virtual CPU, memory, disk and network adapter and runs its own 
guest operating system.
Benefits: better hardware utilisation, isolation of applications, quick creation and cloning of machines,  
snapshots  for  safe  testing  and  the  base  technology  of  cloud  computing.  Hardware  support  for 
virtualization is provided by Intel VT-x and AMD-V.
Figure 12.1: Type 1 (bare-metal) and Type 2 (hosted) hypervisors
Feature Virtual Machine Container
Isolation Complete OS per VM (strong) Shares the host kernel (lighter)
Start-up time Minutes Seconds
Size Gigabytes Megabytes
Example tool VirtualBox, VMware, KVM Docker, Podman
5. Procedure
Step 1: Create the virtual machine in VirtualBox
1. Install VirtualBox, start it and click New.
2. Name: FoCS-Ubuntu, Type: Linux, Version: Ubuntu (64-bit), and select the ISO image.
3. Set the base memory to 4096 MB and processors to 2.
4. Create a virtual hard disk of 25 GB (VDI, dynamically allocated).
5. Under Settings → Network keep NAT; under Settings → System tick Enable I/O APIC.
6. Click Start, install Ubuntu in the VM and, after installation, remove the ISO and restart.
7. Install Guest Additions for shared clipboard and better screen resolution.
Step 2: Managing VMs from the command line (on the host)
Figure 12.2: Listing the VM, reading its configuration and taking a snapshot with VBoxManage (illustrative session)
Step 3: Verifying virtualization inside the guest OS
Figure 12.3: Inside the guest — the system reports a hypervisor, “VirtualBox” hardware, 4 GB RAM and a 25 GB virtual  
disk (illustrative session)
systemd-detect-virt prints  oracle,  which  confirms  that  the  operating  system  runs  on  the 
VirtualBox hypervisor and not on physical hardware. The memory and disk seen by the guest are exactly 
the virtual resources assigned in Step 1.
Step 4: Using the virtual machine
Figure 12.4: Running programs and testing the virtual network (NAT address 10.0.2.15) in the guest
The default NAT adapter gives the guest the private address 10.0.2.15 and allows internet access through 
the host. Because the guest is isolated, any change made inside it (for example deleting a file) does not  
affect the host and can be undone by restoring the snapshot.
6. Observations
• The VM started like a physical computer and the guest operating system installed normally.
• The guest reported “oracle” as the virtualization platform and the resources set in VirtualBox.
• A snapshot preserved the clean state and allows safe experimentation.
• The guest could reach the internet through the NAT network but was isolated from the host file  
system.
7. Result
A virtual machine was created in a virtualization environment, a guest operating system was installed and 
used, and the virtual nature of the system was verified.
8. Conclusion
Virtualization lets many operating systems share one physical computer safely. It is the foundation of  
cloud computing, where providers run thousands of VMs on shared hardware.
9. Precautions
• Enable VT-x / AMD-V in the BIOS/UEFI before starting a 64-bit VM.
• Do not allocate more than half of the host RAM to a virtual machine.
• Take a snapshot before testing risky commands.
10. Common Errors and Troubleshooting
Error / problem Cause and remedy
VT-x is not available (VERR_VMX_NO_VMX) Virtualization is disabled in BIOS or another hypervisor 
(Hyper-V) is using it.
No bootable medium found The ISO is not attached to the optical drive of the VM.
Low screen resolution in guest Install VirtualBox Guest Additions.
