/* Experiment 12: Virtualization - Creating and Using a Virtual Machine in VirtualBox */
#include <stdio.h>

int main()
{
    printf("Hello from a guest OS running in VirtualBox\n");
    return 0;
}

/*
--- Host VBoxManage & Guest Verification Commands ---
VBoxManage --version
VBoxManage list vms
VBoxManage showvminfo FoCS-Ubuntu | grep -E "Name:|Guest OS|Memory size|Number of CPUs|State"
VBoxManage snapshot FoCS-Ubuntu take "clean-install"
VBoxManage snapshot FoCS-Ubuntu list

# Inside Guest VM:
lscpu | grep -E "Hypervisor|Virtualization type|^CPU\(s\)"
systemd-detect-virt
sudo dmidecode -s system-product-name
lsmod | grep vbox
free -h | head -n 2
lsblk | head -n 3
echo "Inside the virtual machine" > vm.txt
gcc vm.c -o vm && ./vm
ip -br addr show enp0s3
ping -c 2 8.8.8.8
*/
