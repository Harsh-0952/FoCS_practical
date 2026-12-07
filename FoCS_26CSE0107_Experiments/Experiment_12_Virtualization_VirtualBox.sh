#!/bin/bash
# ==============================================================================
# Experiment 12: Virtualization: Creating and Using a Virtual Machine
# Course: Fundamentals of Computer Science (26CSE0107)
# ==============================================================================

# --- Step 2: Managing VMs from the Host Command Line (VBoxManage) ---
# VBoxManage --version
# VBoxManage list vms
# VBoxManage showvminfo FoCS-Ubuntu | grep -E "Name:|Guest OS|Memory size|Number of CPUs|State"
# VBoxManage snapshot FoCS-Ubuntu take "clean-install"
# VBoxManage snapshot FoCS-Ubuntu list

# --- Step 3: Verifying Virtualization Inside the Guest OS ---
lscpu | grep -E "Hypervisor|Virtualization type|^CPU\(s\)"
systemd-detect-virt
# sudo dmidecode -s system-product-name
lsmod | grep vbox
free -h | head -n 2
lsblk | head -n 3

# --- Step 4: Running C Program & Network Check Inside Guest VM ---
echo "Inside the virtual machine" > vm.txt
cat vm.txt

cat << 'EOF' > vm.c
#include <stdio.h>
int main() {
    printf("Hello from a guest OS running in VirtualBox\n");
    return 0;
}
EOF

gcc vm.c -o vm
./vm
ls

ip -br addr show enp0s3
ping -c 2 8.8.8.8
