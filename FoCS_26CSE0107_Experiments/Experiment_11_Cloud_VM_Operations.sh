#!/bin/bash
# ==============================================================================
# Experiment 11: Creating and Configuring a Cloud-Based Virtual Machine
# Course: Fundamentals of Computer Science (26CSE0107)
# ==============================================================================

# --- Step 2: Create & Inspect VM using Google Cloud CLI (gcloud) ---
gcloud compute instances create focs-vm \
    --zone=asia-south1-a \
    --machine-type=e2-micro \
    --image-family=ubuntu-2204-lts \
    --image-project=ubuntu-os-cloud \
    --boot-disk-size=10GB \
    --tags=http-server

gcloud compute instances list
# gcloud compute ssh focs-vm --zone=asia-south1-a

# --- Step 3: Linux Operations inside the Cloud VM ---
whoami
hostname
cat /etc/os-release | head -n 4
uname -r
nproc
free -h
df -h /

mkdir -p cloud_lab && cd cloud_lab
echo "Running on a cloud VM" > hello.txt
cp hello.txt copy.txt
ls -l
cat hello.txt

# Compile and run a C program on the Cloud VM
cat << 'EOF' > sum.c
#include <stdio.h>
int main() {
    int a = 25, b = 17;
    printf("Sum of %d and %d = %d\n", a, b, a + b);
    return 0;
}
EOF
sudo apt update && sudo apt install -y build-essential
gcc sum.c -o sum
./sum

# Install and verify Nginx web server
sudo apt install -y nginx
systemctl status nginx --no-pager | head -n 4
curl -s localhost | head -n 4
ps aux | grep -c nginx

# --- Step 4: Stop and Delete VM to Avoid Charges ---
# gcloud compute instances stop focs-vm --zone=asia-south1-a
# gcloud compute instances delete focs-vm --zone=asia-south1-a --quiet
